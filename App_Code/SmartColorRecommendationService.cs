using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Drawing;
using System.IO;
using System.Net;
using System.Text;
using System.Threading;
using System.Web;
using System.Web.Script.Serialization;

public class SmartColorRecommendationResult
{
    public string PrimaryColor { get; set; }
    public string SecondaryColor { get; set; }
    public string AccentColor { get; set; }
    public string FourthColor { get; set; }
    public string Reason { get; set; }
    public string PrimaryHex { get; set; }
    public string SecondaryHex { get; set; }
    public string AccentHex { get; set; }
    public string FourthHex { get; set; }
    public bool UsedFallback { get; set; }
    public bool MissingApiKey { get; set; }
    public string FailureReason { get; set; }
    public string ProviderUsed { get; set; }
}

public class SmartColorRecommendationService
{
    private const int GeminiMaxAttemptsPerModel = 2;
    private static readonly string[] GeminiModelCandidates = new string[]
    {
        "gemini-flash-latest",
        "gemini-2.5-flash",
        "gemma-3-4b-it",
        "gemini-2.0-flash"
    };
    private const string GeminiEndpointFormat = "https://generativelanguage.googleapis.com/v1beta/models/{0}:generateContent?key={1}";

    public SmartColorRecommendationResult GetRecommendation(string baseColor, int colorCount, string imageName, string imageToneHex, int variationIndex)
    {
        if (string.IsNullOrWhiteSpace(baseColor))
        {
            baseColor = "Warm White";
        }

        string geminiKey = GetGeminiApiKey();

        if (string.IsNullOrWhiteSpace(geminiKey))
        {
            SmartColorRecommendationResult missingKeyResult = BuildFallback(baseColor, variationIndex);
            missingKeyResult.MissingApiKey = true;
            missingKeyResult.FailureReason = "No API key found. Configure GEMINI_API_KEY.";
            return missingKeyResult;
        }

        try
        {
            string prompt = BuildPrompt(baseColor, colorCount, imageName, imageToneHex, variationIndex);
            string modelUsed;
            string aiResponse = RequestGemini(geminiKey, prompt, out modelUsed);
            string provider = string.IsNullOrWhiteSpace(modelUsed) ? "Gemini" : "Gemini (" + modelUsed + ")";

            if (string.IsNullOrWhiteSpace(aiResponse))
            {
                SmartColorRecommendationResult emptyResult = BuildFallback(baseColor, variationIndex);
                emptyResult.FailureReason = provider + " returned an empty response.";
                return emptyResult;
            }

            SmartColorRecommendationResult parsed = ParseRecommendation(aiResponse, baseColor, variationIndex);
            parsed.ProviderUsed = provider;
            parsed.UsedFallback = false;
            return parsed;
        }
        catch (WebException ex)
        {
            SmartColorRecommendationResult webErrorResult = BuildFallback(baseColor, variationIndex);
            webErrorResult.FailureReason = ExtractWebFailureReason(ex);
            return webErrorResult;
        }
        catch (Exception ex)
        {
            SmartColorRecommendationResult genericErrorResult = BuildFallback(baseColor, variationIndex);
            genericErrorResult.FailureReason = ex.Message;
            return genericErrorResult;
        }
    }

    private string GetGeminiApiKey()
    {
        string envKey = Environment.GetEnvironmentVariable("GEMINI_API_KEY");
        if (!string.IsNullOrWhiteSpace(envKey))
        {
            return envKey.Trim();
        }

        string appSettingKey = ConfigurationManager.AppSettings["GEMINI_API_KEY"];
        if (!string.IsNullOrWhiteSpace(appSettingKey))
        {
            return appSettingKey.Trim();
        }

        string fileKey = ReadKeyFromAppData("gemini_api_key.txt");
        if (!string.IsNullOrWhiteSpace(fileKey))
        {
            return fileKey.Trim();
        }

        return string.Empty;
    }

    private string ReadKeyFromAppData(string fileName)
    {
        try
        {
            if (HttpContext.Current != null)
            {
                string mapped = HttpContext.Current.Server.MapPath("~/App_Data/" + fileName);
                if (!string.IsNullOrWhiteSpace(mapped) && File.Exists(mapped))
                {
                    return File.ReadAllText(mapped).Trim();
                }
            }

            string fromBaseDirectory = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data", fileName);
            if (File.Exists(fromBaseDirectory))
            {
                return File.ReadAllText(fromBaseDirectory).Trim();
            }
        }
        catch
        {
        }

        return string.Empty;
    }

    private string BuildPrompt(string baseColor, int colorCount, string imageName, string imageToneHex, int variationIndex)
    {
        StringBuilder sb = new StringBuilder();
        sb.Append("You are a paint color design expert. ");
        sb.Append("Generate one matching house exterior palette using base color and optional image context. ");
        sb.Append("Return only these 9 lines exactly in this format:\n");
        sb.Append("PRIMARY_NAME: <name>\n");
        sb.Append("PRIMARY_HEX: <hex like #AABBCC>\n");
        sb.Append("SECONDARY_NAME: <name>\n");
        sb.Append("SECONDARY_HEX: <hex like #AABBCC>\n");
        sb.Append("ACCENT_NAME: <name>\n");
        sb.Append("ACCENT_HEX: <hex like #AABBCC>\n");
        sb.Append("FOURTH_NAME: <name>\n");
        sb.Append("FOURTH_HEX: <hex like #AABBCC>\n");
        sb.Append("REASON: <1 short sentence>\n");
        sb.Append("Always provide all keys and keep the palette visually coherent.\n");
        sb.Append("Base color: ").Append(baseColor).Append(".\n");
        sb.Append("Requested color count: ").Append(colorCount).Append(".\n");
        sb.Append("Palette variation index: ").Append(variationIndex).Append(".\n");

        if (!string.IsNullOrWhiteSpace(imageName))
        {
            sb.Append("Uploaded image file name: ").Append(imageName).Append(".\n");
            sb.Append("Use this only as weak context and still prioritize color harmony.\n");
        }

        if (!string.IsNullOrWhiteSpace(imageToneHex))
        {
            sb.Append("Approx image dominant tone: ").Append(imageToneHex).Append(".\n");
            sb.Append("Blend the palette to align with this dominant tone.\n");
        }

        return sb.ToString();
    }

    public string TryGetImageToneHex(string imagePhysicalPath)
    {
        try
        {
            if (string.IsNullOrWhiteSpace(imagePhysicalPath) || !File.Exists(imagePhysicalPath))
            {
                return string.Empty;
            }

            using (Bitmap bmp = new Bitmap(imagePhysicalPath))
            {
                long red = 0;
                long green = 0;
                long blue = 0;
                long count = 0;

                int stepX = Math.Max(1, bmp.Width / 40);
                int stepY = Math.Max(1, bmp.Height / 40);

                for (int y = 0; y < bmp.Height; y += stepY)
                {
                    for (int x = 0; x < bmp.Width; x += stepX)
                    {
                        Color p = bmp.GetPixel(x, y);
                        red += p.R;
                        green += p.G;
                        blue += p.B;
                        count++;
                    }
                }

                if (count == 0)
                {
                    return string.Empty;
                }

                int avgR = (int)(red / count);
                int avgG = (int)(green / count);
                int avgB = (int)(blue / count);

                return string.Format("#{0:X2}{1:X2}{2:X2}", avgR, avgG, avgB);
            }
        }
        catch
        {
            return string.Empty;
        }
    }

    private string RequestGemini(string apiKey, string prompt, out string modelUsed)
    {
        const SecurityProtocolType Tls12 = (SecurityProtocolType)3072;
        ServicePointManager.SecurityProtocol = ServicePointManager.SecurityProtocol | Tls12;
        modelUsed = string.Empty;

        JavaScriptSerializer serializer = new JavaScriptSerializer();

        Dictionary<string, object> body = new Dictionary<string, object>();
        ArrayList contents = new ArrayList();
        Dictionary<string, object> contentItem = new Dictionary<string, object>();
        ArrayList parts = new ArrayList();
        Dictionary<string, string> part = new Dictionary<string, string>();
        part["text"] = prompt;
        parts.Add(part);
        contentItem["parts"] = parts;
        contents.Add(contentItem);
        body["contents"] = contents;

        Dictionary<string, object> generationConfig = new Dictionary<string, object>();
        generationConfig["temperature"] = 0.4;
        generationConfig["maxOutputTokens"] = 220;
        body["generationConfig"] = generationConfig;

        string payload = serializer.Serialize(body);
        byte[] payloadBytes = Encoding.UTF8.GetBytes(payload);

        string lastFailureReason = string.Empty;
        for (int i = 0; i < GeminiModelCandidates.Length; i++)
        {
            string currentModel = GeminiModelCandidates[i];
            string endpoint = string.Format(
                GeminiEndpointFormat,
                currentModel,
                HttpUtility.UrlEncode(apiKey));

            for (int attempt = 1; attempt <= GeminiMaxAttemptsPerModel; attempt++)
            {
                try
                {
                    HttpWebRequest request = (HttpWebRequest)WebRequest.Create(endpoint);
                    request.Method = "POST";
                    request.ContentType = "application/json";
                    request.Timeout = 15000;

                    using (Stream stream = request.GetRequestStream())
                    {
                        stream.Write(payloadBytes, 0, payloadBytes.Length);
                    }

                    using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                    using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                    {
                        string json = reader.ReadToEnd();
                        modelUsed = currentModel;
                        return ExtractGeminiContent(json);
                    }
                }
                catch (WebException ex)
                {
                    lastFailureReason = ExtractWebFailureReason(ex);

                    bool isModelNotFound = lastFailureReason.IndexOf("not found", StringComparison.OrdinalIgnoreCase) >= 0
                        || lastFailureReason.IndexOf("not supported", StringComparison.OrdinalIgnoreCase) >= 0;
                    bool isRateLimited = lastFailureReason.IndexOf("429", StringComparison.OrdinalIgnoreCase) >= 0
                        || lastFailureReason.IndexOf("too many requests", StringComparison.OrdinalIgnoreCase) >= 0
                        || lastFailureReason.IndexOf("quota exceeded", StringComparison.OrdinalIgnoreCase) >= 0
                        || lastFailureReason.IndexOf("resource_exhausted", StringComparison.OrdinalIgnoreCase) >= 0;

                    if (isRateLimited && attempt < GeminiMaxAttemptsPerModel)
                    {
                        int delayMs = attempt * 1200;
                        Thread.Sleep(delayMs);
                        continue;
                    }

                    if ((isRateLimited || isModelNotFound) && i < GeminiModelCandidates.Length - 1)
                    {
                        break;
                    }

                    throw;
                }
            }
        }

        throw new Exception("Gemini request failed. " + lastFailureReason);
    }

    private string ExtractGeminiContent(string json)
    {
        JavaScriptSerializer serializer = new JavaScriptSerializer();
        Dictionary<string, object> root = serializer.Deserialize<Dictionary<string, object>>(json);
        if (root == null || !root.ContainsKey("candidates"))
        {
            return string.Empty;
        }

        ArrayList candidates = root["candidates"] as ArrayList;
        if (candidates == null || candidates.Count == 0)
        {
            return string.Empty;
        }

        Dictionary<string, object> candidate = candidates[0] as Dictionary<string, object>;
        if (candidate == null || !candidate.ContainsKey("content"))
        {
            return string.Empty;
        }

        Dictionary<string, object> content = candidate["content"] as Dictionary<string, object>;
        if (content == null || !content.ContainsKey("parts"))
        {
            return string.Empty;
        }

        ArrayList parts = content["parts"] as ArrayList;
        if (parts == null || parts.Count == 0)
        {
            return string.Empty;
        }

        Dictionary<string, object> contentPart = parts[0] as Dictionary<string, object>;
        if (contentPart == null || !contentPart.ContainsKey("text"))
        {
            return string.Empty;
        }

        object textObj = contentPart["text"];
        return textObj == null ? string.Empty : textObj.ToString();
    }

    private SmartColorRecommendationResult ParseRecommendation(string content, string baseColor, int variationIndex)
    {
        SmartColorRecommendationResult fallback = BuildFallback(baseColor, variationIndex);
        if (string.IsNullOrWhiteSpace(content))
        {
            return fallback;
        }

        Dictionary<string, string> lines = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        string[] parts = content.Replace("\r", "").Split('\n');
        for (int i = 0; i < parts.Length; i++)
        {
            string line = parts[i];
            int idx = line.IndexOf(':');
            if (idx <= 0)
            {
                continue;
            }

            string key = line.Substring(0, idx).Trim();
            string value = line.Substring(idx + 1).Trim();
            if (!lines.ContainsKey(key))
            {
                lines.Add(key, value);
            }
        }

        SmartColorRecommendationResult result = new SmartColorRecommendationResult();
        result.PrimaryColor = GetOrDefault(lines, "PRIMARY_NAME", fallback.PrimaryColor);
        result.SecondaryColor = GetOrDefault(lines, "SECONDARY_NAME", fallback.SecondaryColor);
        result.AccentColor = GetOrDefault(lines, "ACCENT_NAME", fallback.AccentColor);
        result.FourthColor = GetOrDefault(lines, "FOURTH_NAME", fallback.FourthColor);
        result.PrimaryHex = NormalizeHex(GetOrDefault(lines, "PRIMARY_HEX", fallback.PrimaryHex));
        result.SecondaryHex = NormalizeHex(GetOrDefault(lines, "SECONDARY_HEX", fallback.SecondaryHex));
        result.AccentHex = NormalizeHex(GetOrDefault(lines, "ACCENT_HEX", fallback.AccentHex));
        result.FourthHex = NormalizeHex(GetOrDefault(lines, "FOURTH_HEX", fallback.FourthHex));
        result.Reason = GetOrDefault(lines, "REASON", fallback.Reason);

        if (string.IsNullOrWhiteSpace(result.PrimaryHex))
        {
            result.PrimaryHex = fallback.PrimaryHex;
        }
        if (string.IsNullOrWhiteSpace(result.SecondaryHex))
        {
            result.SecondaryHex = fallback.SecondaryHex;
        }
        if (string.IsNullOrWhiteSpace(result.AccentHex))
        {
            result.AccentHex = fallback.AccentHex;
        }
        if (string.IsNullOrWhiteSpace(result.FourthHex))
        {
            result.FourthHex = fallback.FourthHex;
        }

        return result;
    }

    private string GetOrDefault(Dictionary<string, string> map, string key, string defaultValue)
    {
        if (map.ContainsKey(key) && !string.IsNullOrWhiteSpace(map[key]))
        {
            return map[key].Trim();
        }

        return defaultValue;
    }

    private string NormalizeHex(string hex)
    {
        if (string.IsNullOrWhiteSpace(hex))
        {
            return string.Empty;
        }

        string value = hex.Trim();
        if (!value.StartsWith("#"))
        {
            value = "#" + value;
        }

        if (value.Length != 7)
        {
            return string.Empty;
        }

        for (int i = 1; i < value.Length; i++)
        {
            if (!Uri.IsHexDigit(value[i]))
            {
                return string.Empty;
            }
        }

        return value;
    }

    private string ExtractWebFailureReason(WebException ex)
    {
        if (ex == null)
        {
            return string.Empty;
        }

        string statusPart = ex.Status.ToString();
        string messagePart = string.IsNullOrWhiteSpace(ex.Message) ? string.Empty : ex.Message;

        try
        {
            HttpWebResponse response = ex.Response as HttpWebResponse;
            if (response != null && response.GetResponseStream() != null)
            {
                using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                {
                    string body = reader.ReadToEnd();
                    if (!string.IsNullOrWhiteSpace(body))
                    {
                        string compact = body.Replace("\r", " ").Replace("\n", " ").Trim();
                        if (compact.Length > 220)
                        {
                            compact = compact.Substring(0, 220);
                        }

                        return statusPart + ": " + compact;
                    }
                }
            }
        }
        catch
        {
        }

        if (!string.IsNullOrWhiteSpace(messagePart))
        {
            return statusPart + ": " + messagePart;
        }

        return statusPart;
    }

    private SmartColorRecommendationResult BuildFallback(string baseColor, int variationIndex)
    {
        string normalized = string.IsNullOrWhiteSpace(baseColor) ? string.Empty : baseColor.ToLowerInvariant();
        int variant = Math.Abs(variationIndex) % 4;
        SmartColorRecommendationResult result = new SmartColorRecommendationResult();
        result.UsedFallback = true;

        if (normalized.Contains("blue"))
        {
            return VariantSet(variant,
                "Soft Navy", "#4F6A8A", "Cloud Gray", "#DCE2E8", "Warm Sand", "#C8B79D", "Slate Charcoal", "#5A626D",
                "Dusty Blue", "#6C88A5", "Pearl White", "#F3F4F6", "Muted Taupe", "#A28F7F", "Deep Graphite", "#454C55",
                "Steel Blue", "#5C738C", "Mist Gray", "#D1D8DF", "Wood Brown", "#8A6F5A", "Ink Navy", "#37485E",
                "Ocean Slate", "#567089", "Linen White", "#EFECE4", "Copper Sand", "#B58F6A", "Night Blue", "#2F3F58",
                "Blue tones with calm neutrals create a clean and balanced exterior look.",
                "This variation keeps a cool modern base with brighter contrast and elegant depth.",
                "Balanced cool shades with wood-inspired warmth create a premium exterior composition.",
                "This set blends coastal calm tones with richer highlights for a striking facade.");
        }

        if (normalized.Contains("white") || normalized.Contains("cream") || normalized.Contains("beige"))
        {
            return VariantSet(variant,
                "Light Beige", "#E8D8C3", "Olive Green", "#7C8B5A", "Dark Brown", "#5B4638", "Ivory White", "#F6F1E8",
                "Cream White", "#F2EBDD", "Sage Green", "#95A37F", "Walnut Brown", "#6A4E3D", "Clay Beige", "#D9C2A6",
                "Sand Beige", "#DFC9AD", "Moss Green", "#7A8A62", "Espresso", "#4C3B2E", "Warm White", "#F4EEE3",
                "Ivory Mist", "#F5F1E6", "Muted Olive", "#88936D", "Teak Brown", "#735640", "Stone Beige", "#CDBCA6",
                "Warm neutral shades with earthy contrast provide a modern and welcoming facade.",
                "Soft natural tones deliver a calm and stylish look with earthy depth.",
                "This variation adds richer contrast while preserving a cozy premium exterior feel.",
                "A layered neutral palette gives a refined and timeless house frontage.");
        }

        return VariantSet(variant,
            "Terracotta Beige", "#CDAA88", "Stone Gray", "#B6B0A8", "Deep Teak", "#6A4B3A", "Soft Ivory", "#F2E9DC",
            "Warm Clay", "#C58F6D", "Greige", "#B8B1A6", "Walnut", "#654A39", "Pearl", "#ECE4D8",
            "Canyon Beige", "#D0A47D", "Ash Gray", "#AFAAA3", "Chocolate Brown", "#5A4030", "Vanilla Cream", "#F2E7D6",
            "Sunbaked Tan", "#C99A72", "Pebble Gray", "#B3ADA5", "Burnt Umber", "#6B4B35", "Eggshell", "#F3ECDD",
            "This palette blends warm and neutral tones for a timeless and elegant house exterior.",
            "Warm earth shades with calm gray balance give a rich contemporary appearance.",
            "This variation strengthens depth and contrast while keeping an inviting exterior tone.",
            "A warm natural palette with structured accents keeps the house look refined and lively.");
    }

    private SmartColorRecommendationResult VariantSet(
        int variant,
        string p0n, string p0h, string s0n, string s0h, string a0n, string a0h, string f0n, string f0h,
        string p1n, string p1h, string s1n, string s1h, string a1n, string a1h, string f1n, string f1h,
        string p2n, string p2h, string s2n, string s2h, string a2n, string a2h, string f2n, string f2h,
        string p3n, string p3h, string s3n, string s3h, string a3n, string a3h, string f3n, string f3h,
        string r0, string r1, string r2, string r3)
    {
        SmartColorRecommendationResult r = new SmartColorRecommendationResult();
        r.UsedFallback = true;

        if (variant == 0)
        {
            r.PrimaryColor = p0n; r.PrimaryHex = p0h;
            r.SecondaryColor = s0n; r.SecondaryHex = s0h;
            r.AccentColor = a0n; r.AccentHex = a0h;
            r.FourthColor = f0n; r.FourthHex = f0h;
            r.Reason = r0;
            return r;
        }

        if (variant == 1)
        {
            r.PrimaryColor = p1n; r.PrimaryHex = p1h;
            r.SecondaryColor = s1n; r.SecondaryHex = s1h;
            r.AccentColor = a1n; r.AccentHex = a1h;
            r.FourthColor = f1n; r.FourthHex = f1h;
            r.Reason = r1;
            return r;
        }

        if (variant == 2)
        {
            r.PrimaryColor = p2n; r.PrimaryHex = p2h;
            r.SecondaryColor = s2n; r.SecondaryHex = s2h;
            r.AccentColor = a2n; r.AccentHex = a2h;
            r.FourthColor = f2n; r.FourthHex = f2h;
            r.Reason = r2;
            return r;
        }

        r.PrimaryColor = p3n; r.PrimaryHex = p3h;
        r.SecondaryColor = s3n; r.SecondaryHex = s3h;
        r.AccentColor = a3n; r.AccentHex = a3h;
        r.FourthColor = f3n; r.FourthHex = f3h;
        r.Reason = r3;
        return r;
    }
}
