using System;
using System.Collections.Generic;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using rumor;

public partial class report : System.Web.UI.Page
{
    private static readonly string[] DashboardModelCandidates = new string[]
    {
        "gemini-2.5-flash",
        "gemini-2.0-flash",
        "gemini-1.5-flash-latest"
    };
    private const string GeminiEndpointFormat = "https://generativelanguage.googleapis.com/v1beta/models/{0}:generateContent?key={1}";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            DropDownReportMode.SelectedValue = "2";
            RefreshReport();
        }
    }

    protected void DropDownReportMode_SelectedIndexChanged(object sender, EventArgs e)
    {
        RefreshReport();
    }

    private DataTable GetOrdersData()
    {
        Class1 getcon = new Class1();
        SqlConnection con = getcon.connect();
        SqlDataAdapter da = new SqlDataAdapter("select * from mrm_Purchasedetails2", con);
        DataTable dt = new DataTable();
        da.Fill(dt);
        return dt;
    }

    private void RefreshReport()
    {
        DataTable allOrders = GetOrdersData();
        DataTable filtered = FilterByDateRange(allOrders);
        BindGrid(filtered);
        BindSmartDashboard(filtered);
    }

    private void BindGrid(DataTable dt)
    {
        GridView1.DataSource = dt;
        GridView1.DataBind();
        ViewState["ReportData"] = dt;
    }

    private void BindSmartDashboard(DataTable dt)
    {
        bool showSmartDashboard = string.Equals(DropDownReportMode.SelectedValue, "2", StringComparison.OrdinalIgnoreCase);
        PanelSmartDashboard.Visible = showSmartDashboard;

        int totalOrders;
        int completedOrders;
        int pendingOrders;
        CalculateStatusCounts(dt, out totalOrders, out completedOrders, out pendingOrders);

        HiddenStatusLabels.Value = "Delivered Orders|Pending Orders";
        HiddenStatusValues.Value = completedOrders.ToString() + "|" + pendingOrders.ToString();

        if (!showSmartDashboard)
        {
            ClearSmartDashboard();
            return;
        }

        DashboardMetrics metrics = BuildDashboardMetrics(dt, completedOrders, pendingOrders);
        string localSummary = metrics.AiSummary;
        string aiSource = string.Empty;
        string aiSummary = TryGenerateGeminiDashboardSummary(metrics, totalOrders, completedOrders, pendingOrders, localSummary, out aiSource);
        if (!string.IsNullOrWhiteSpace(aiSummary))
        {
            metrics.AiSummary = aiSummary;
        }

        LabelTotalSales.Text = "Rs. " + metrics.TotalSales.ToString("N0", CultureInfo.InvariantCulture);
        LabelMonthlyRevenue.Text = "Rs. " + metrics.CurrentMonthRevenue.ToString("N0", CultureInfo.InvariantCulture);
        LabelTopCustomer.Text = metrics.TopCustomerName;
        LabelPendingOrders.Text = pendingOrders.ToString(CultureInfo.InvariantCulture);
        LabelTotalOrders.Text = metrics.TotalOrders.ToString(CultureInfo.InvariantCulture);
        LabelDeliveryRate.Text = metrics.DeliveryRateText;
        LabelTotalUsers.Text = metrics.TotalUsers.ToString(CultureInfo.InvariantCulture);
        LabelCustomRequests.Text = metrics.CustomRequestTotal.ToString(CultureInfo.InvariantCulture);
        LabelAISummary.Text = metrics.AiSummary;
        LabelAISource.Text = "Source: " + (string.IsNullOrWhiteSpace(aiSource) ? "Fallback (Local Summary)" : aiSource);

        HiddenRevenueLabels.Value = string.Join("|", metrics.MonthLabels.ToArray());
        HiddenRevenueValues.Value = string.Join("|", metrics.MonthValues.Select(v => v.ToString("0.##", CultureInfo.InvariantCulture)).ToArray());
        HiddenDayRevenueLabels.Value = string.Join("|", metrics.DayLabels.ToArray());
        HiddenDayRevenueValues.Value = string.Join("|", metrics.DayValues.Select(v => v.ToString("0.##", CultureInfo.InvariantCulture)).ToArray());

        LiteralTopCustomers.Text = BuildListHtml(metrics.TopCustomerLines, "No customer purchase data available.", false);
        LiteralTopProducts.Text = BuildListHtml(metrics.TopProductLines, "No top product data available for selected range.", false);
        LiteralRequestFunnel.Text = BuildListHtml(metrics.RequestFunnelLines, "No custom request data available.", false);
        LiteralPendingActions.Text = BuildListHtml(metrics.PendingActionLines, "No pending actions right now.", false);
    }

    private void CalculateStatusCounts(DataTable dt, out int totalOrders, out int completedOrders, out int pendingOrders)
    {
        totalOrders = dt.Rows.Count;
        completedOrders = 0;

        if (!dt.Columns.Contains("status"))
        {
            pendingOrders = totalOrders;
            return;
        }

        foreach (DataRow row in dt.Rows)
        {
            string status = Convert.ToString(row["status"]).Trim();
            if (status.Equals("Delivered", StringComparison.OrdinalIgnoreCase) ||
                status.Equals("Completed", StringComparison.OrdinalIgnoreCase) ||
                status.Equals("Done", StringComparison.OrdinalIgnoreCase))
            {
                completedOrders++;
            }
        }

        pendingOrders = Math.Max(0, totalOrders - completedOrders);
    }

    private DashboardMetrics BuildDashboardMetrics(DataTable dt, int deliveredOrders, int pendingOrders)
    {
        DashboardMetrics metrics = new DashboardMetrics();
        metrics.TopCustomerName = "N/A";
        metrics.AiSummary = "No insights available for selected filters.";
        metrics.TotalOrders = dt.Rows.Count;

        Dictionary<string, decimal> customerTotals = new Dictionary<string, decimal>(StringComparer.OrdinalIgnoreCase);
        Dictionary<string, int> productDemand = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
        Dictionary<DateTime, decimal> dayRevenueMap = new Dictionary<DateTime, decimal>();

        decimal totalSales = 0m;
        DateTime now = DateTime.Now;
        decimal currentMonthRevenue = 0m;

        DateTime startMonth = new DateTime(now.Year, now.Month, 1).AddMonths(-5);
        List<DateTime> monthKeys = new List<DateTime>();
        Dictionary<string, decimal> monthRevenueMap = new Dictionary<string, decimal>(StringComparer.OrdinalIgnoreCase);

        for (int i = 0; i < 6; i++)
        {
            DateTime m = startMonth.AddMonths(i);
            monthKeys.Add(m);
            monthRevenueMap[m.ToString("MMM yyyy", CultureInfo.InvariantCulture)] = 0m;
        }

        foreach (DataRow row in dt.Rows)
        {
            decimal amount = GetAmountFromRow(row);
            decimal quantity = GetQuantityFromRow(row);
            decimal orderRevenue = quantity > 0m ? amount * quantity : amount;

            if (orderRevenue < 0m)
            {
                orderRevenue = 0m;
            }

            totalSales += orderRevenue;

            DateTime purchaseDate;
            bool hasDate = TryReadDate(row, "Purchasedate", out purchaseDate);
            if (hasDate)
            {
                if (purchaseDate.Month == now.Month && purchaseDate.Year == now.Year)
                {
                    currentMonthRevenue += orderRevenue;
                }

                string monthKey = purchaseDate.ToString("MMM yyyy", CultureInfo.InvariantCulture);
                if (monthRevenueMap.ContainsKey(monthKey))
                {
                    monthRevenueMap[monthKey] += orderRevenue;
                }

                DateTime dayKey = purchaseDate.Date;
                if (!dayRevenueMap.ContainsKey(dayKey))
                {
                    dayRevenueMap[dayKey] = 0m;
                }
                dayRevenueMap[dayKey] += orderRevenue;
            }

            string customerName = TryReadText(row, new string[] { "username", "customername", "name" });
            if (string.IsNullOrWhiteSpace(customerName))
            {
                customerName = "Unknown";
            }

            if (!customerTotals.ContainsKey(customerName))
            {
                customerTotals[customerName] = 0m;
            }
            customerTotals[customerName] += orderRevenue;

            string productName = TryReadText(row, new string[] { "design", "subcategory", "categoryname", "productname", "product" });
            if (string.IsNullOrWhiteSpace(productName))
            {
                productName = "General Product";
            }

            if (!productDemand.ContainsKey(productName))
            {
                productDemand[productName] = 0;
            }
            productDemand[productName]++;
        }

        metrics.TotalSales = totalSales;
        metrics.CurrentMonthRevenue = currentMonthRevenue;

        foreach (DateTime m in monthKeys)
        {
            string key = m.ToString("MMM yyyy", CultureInfo.InvariantCulture);
            metrics.MonthLabels.Add(key);
            metrics.MonthValues.Add(monthRevenueMap[key]);
        }

        List<DateTime> dayKeys = dayRevenueMap.Keys.OrderBy(x => x).ToList();
        int start = dayKeys.Count > 14 ? dayKeys.Count - 14 : 0;
        for (int i = start; i < dayKeys.Count; i++)
        {
            DateTime key = dayKeys[i];
            metrics.DayLabels.Add(key.ToString("dd MMM", CultureInfo.InvariantCulture));
            metrics.DayValues.Add(dayRevenueMap[key]);
        }

        List<KeyValuePair<string, decimal>> topCustomers = customerTotals
            .OrderByDescending(x => x.Value)
            .Take(5)
            .ToList();

        if (topCustomers.Count > 0)
        {
            metrics.TopCustomerName = topCustomers[0].Key;
            foreach (KeyValuePair<string, decimal> item in topCustomers)
            {
                metrics.TopCustomerLines.Add(item.Key + " - Rs. " + item.Value.ToString("N0", CultureInfo.InvariantCulture));
            }
        }

        List<KeyValuePair<string, int>> demandLeaders = productDemand
            .OrderByDescending(x => x.Value)
            .Take(5)
            .ToList();

        foreach (KeyValuePair<string, int> item in demandLeaders)
        {
            string severity = item.Value >= 4 ? "alert-high" : "alert-medium";
            string safeProduct = HttpUtility.HtmlEncode(item.Key);
            string message = safeProduct + ": " + item.Value.ToString() + " orders received.";
            metrics.StockAlertLines.Add("<span class='" + severity + "'>" + message + "</span>");
            metrics.TopProductLines.Add(item.Key + " - " + item.Value.ToString(CultureInfo.InvariantCulture) + " orders");
        }

        metrics.StockAlertCount = metrics.StockAlertLines.Count;

        int orderCount = dt.Rows.Count;
        decimal avgOrder = orderCount > 0 ? totalSales / orderCount : 0m;
        string growthSignal = GetGrowthSignal(metrics.MonthValues);
        string forecast = GetForecastLine(growthSignal, currentMonthRevenue, totalSales, orderCount);
        metrics.AiSummary = "Sales Rs. " + totalSales.ToString("N0", CultureInfo.InvariantCulture)
            + " from " + orderCount.ToString(CultureInfo.InvariantCulture) + " orders. "
            + "Delivered " + deliveredOrders.ToString(CultureInfo.InvariantCulture)
            + ", Pending " + pendingOrders.ToString(CultureInfo.InvariantCulture)
            + ". Trend: " + growthSignal + ". "
            + "Next period near Rs. " + GetProjectedRevenue(growthSignal, currentMonthRevenue, totalSales)
            + ".";

        LoadExternalDashboardStats(metrics);
        BuildPendingActionLines(dt, metrics);
        decimal deliveryRate = metrics.TotalOrders > 0
            ? (deliveredOrders * 100m / metrics.TotalOrders)
            : 0m;
        metrics.DeliveryRateText = deliveryRate.ToString("0.0", CultureInfo.InvariantCulture) + "%";

        return metrics;
    }

    private void LoadExternalDashboardStats(DashboardMetrics metrics)
    {
        using (SqlConnection con = new Class1().connect())
        {
            metrics.TotalUsers = ExecuteCount(con, "select count(1) from mrm_userreg");
            metrics.CustomRequestTotal = ExecuteCount(con, "select count(1) from mrm_customcolorrequest");
            metrics.CustomPendingCount = ExecuteCount(con, "select count(1) from mrm_customcolorrequest where Status='Pending Review'");
            metrics.CustomApprovedCount = ExecuteCount(con, "select count(1) from mrm_customcolorrequest where Status='Approved - Awaiting Payment'");
            metrics.CustomPaidHoldCount = ExecuteCount(con, "select count(1) from mrm_customcolorrequest where Status='Paid - Hold'");
            metrics.CustomNotAvailableCount = ExecuteCount(con, "select count(1) from mrm_customcolorrequest where Status='Not Available'");
        }

        metrics.RequestFunnelLines.Add("Total Requests - " + metrics.CustomRequestTotal.ToString(CultureInfo.InvariantCulture));
        metrics.RequestFunnelLines.Add("Pending Review - " + metrics.CustomPendingCount.ToString(CultureInfo.InvariantCulture));
        metrics.RequestFunnelLines.Add("Approved - Awaiting Payment - " + metrics.CustomApprovedCount.ToString(CultureInfo.InvariantCulture));
        metrics.RequestFunnelLines.Add("Paid - Hold - " + metrics.CustomPaidHoldCount.ToString(CultureInfo.InvariantCulture));
        metrics.RequestFunnelLines.Add("Not Available - " + metrics.CustomNotAvailableCount.ToString(CultureInfo.InvariantCulture));
    }

    private int ExecuteCount(SqlConnection con, string sql)
    {
        try
        {
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                object obj = cmd.ExecuteScalar();
                int value;
                return obj != null && int.TryParse(Convert.ToString(obj), out value) ? value : 0;
            }
        }
        catch
        {
            return 0;
        }
    }

    private void BuildPendingActionLines(DataTable dt, DashboardMetrics metrics)
    {
        int pendingOrders = 0;
        foreach (DataRow row in dt.Rows)
        {
            string status = TryReadText(row, new string[] { "status" });
            if (!string.Equals(status, "Delivered", StringComparison.OrdinalIgnoreCase)
                && !string.Equals(status, "Completed", StringComparison.OrdinalIgnoreCase)
                && !string.Equals(status, "Done", StringComparison.OrdinalIgnoreCase))
            {
                pendingOrders++;
            }
        }

        metrics.PendingActionLines.Add("Pending Orders - " + pendingOrders.ToString(CultureInfo.InvariantCulture));
        metrics.PendingActionLines.Add("Custom Pending Review - " + metrics.CustomPendingCount.ToString(CultureInfo.InvariantCulture));
        metrics.PendingActionLines.Add("Custom Awaiting Payment - " + metrics.CustomApprovedCount.ToString(CultureInfo.InvariantCulture));

        if (pendingOrders > 0)
        {
            metrics.PendingActionLines.Add("Action Needed - Prioritize delivery updates for open orders.");
        }
        if (metrics.CustomPendingCount > 0)
        {
            metrics.PendingActionLines.Add("Action Needed - Review custom color requests.");
        }
    }

    private void ClearSmartDashboard()
    {
        LabelTotalSales.Text = "Rs. 0";
        LabelMonthlyRevenue.Text = "Rs. 0";
        LabelTopCustomer.Text = "N/A";
        LabelPendingOrders.Text = "0";
        LabelTotalOrders.Text = "0";
        LabelDeliveryRate.Text = "0%";
        LabelTotalUsers.Text = "0";
        LabelCustomRequests.Text = "0";
        LabelAISummary.Text = "Switch to Option 2 to view smart dashboard insights.";
        LabelAISource.Text = "Source: -";
        HiddenRevenueLabels.Value = string.Empty;
        HiddenRevenueValues.Value = string.Empty;
        HiddenDayRevenueLabels.Value = string.Empty;
        HiddenDayRevenueValues.Value = string.Empty;
        LiteralTopCustomers.Text = BuildListHtml(new List<string>(), "Switch to Option 2 to view top customers.", false);
        LiteralTopProducts.Text = BuildListHtml(new List<string>(), "Switch to Option 2 to view top products.", false);
        LiteralRequestFunnel.Text = BuildListHtml(new List<string>(), "Switch to Option 2 to view custom request funnel.", false);
        LiteralPendingActions.Text = BuildListHtml(new List<string>(), "Switch to Option 2 to view pending actions.", false);
    }

    private string BuildListHtml(List<string> lines, string emptyText, bool allowHtml)
    {
        StringBuilder sb = new StringBuilder();
        sb.Append("<ul class='info-list'>");

        if (lines == null || lines.Count == 0)
        {
            sb.Append("<li>").Append(HttpUtility.HtmlEncode(emptyText)).Append("</li>");
        }
        else
        {
            foreach (string line in lines)
            {
                sb.Append("<li>");
                sb.Append(allowHtml ? line : HttpUtility.HtmlEncode(line));
                sb.Append("</li>");
            }
        }

        sb.Append("</ul>");
        return sb.ToString();
    }

    private decimal GetAmountFromRow(DataRow row)
    {
        string[] amountColumns = new string[] { "totalamount", "amount", "price", "rate", "paintingrate", "cost" };
        string raw = TryReadText(row, amountColumns);
        return ParseDecimalSafe(raw);
    }

    private decimal GetQuantityFromRow(DataRow row)
    {
        string[] quantityColumns = new string[] { "quantity", "qty", "count", "nos", "units", "sqft", "area" };
        string raw = TryReadText(row, quantityColumns);
        decimal value = ParseDecimalSafe(raw);

        if (value > 1000m)
        {
            return 1m;
        }

        return value;
    }

    private string TryReadText(DataRow row, IEnumerable<string> preferredNames)
    {
        foreach (string preferred in preferredNames)
        {
            string resolved = ResolveColumnName(row.Table, preferred);
            if (!string.IsNullOrWhiteSpace(resolved))
            {
                string value = Convert.ToString(row[resolved]);
                if (!string.IsNullOrWhiteSpace(value))
                {
                    return value.Trim();
                }
            }
        }

        return string.Empty;
    }

    private bool TryReadDate(DataRow row, string preferredColumnName, out DateTime value)
    {
        value = DateTime.MinValue;
        string resolved = ResolveColumnName(row.Table, preferredColumnName);
        if (string.IsNullOrWhiteSpace(resolved))
        {
            return false;
        }

        string text = Convert.ToString(row[resolved]);
        return TryParseReportDate(text, out value);
    }

    private bool TryParseReportDate(string text, out DateTime value)
    {
        value = DateTime.MinValue;
        if (string.IsNullOrWhiteSpace(text))
        {
            return false;
        }

        string[] formats = new string[]
        {
            "dd/MM/yyyy",
            "d/M/yyyy",
            "MM/dd/yyyy",
            "M/d/yyyy",
            "dd-MM-yyyy",
            "MM-dd-yyyy",
            "yyyy-MM-dd",
            "yyyy/MM/dd"
        };

        if (DateTime.TryParseExact(text.Trim(), formats, CultureInfo.InvariantCulture, DateTimeStyles.None, out value))
        {
            return true;
        }

        return DateTime.TryParse(text, CultureInfo.CurrentCulture, DateTimeStyles.None, out value)
            || DateTime.TryParse(text, CultureInfo.InvariantCulture, DateTimeStyles.None, out value);
    }

    private string ResolveColumnName(DataTable table, string preferredColumnName)
    {
        if (table == null || string.IsNullOrWhiteSpace(preferredColumnName))
        {
            return string.Empty;
        }

        string preferredNormalized = NormalizeColumnToken(preferredColumnName);

        foreach (DataColumn col in table.Columns)
        {
            if (string.Equals(col.ColumnName, preferredColumnName, StringComparison.OrdinalIgnoreCase))
            {
                return col.ColumnName;
            }

            string currentNormalized = NormalizeColumnToken(col.ColumnName);
            if (!string.IsNullOrWhiteSpace(preferredNormalized)
                && string.Equals(currentNormalized, preferredNormalized, StringComparison.OrdinalIgnoreCase))
            {
                return col.ColumnName;
            }
        }

        foreach (DataColumn col in table.Columns)
        {
            string currentNormalized = NormalizeColumnToken(col.ColumnName);
            if (!string.IsNullOrWhiteSpace(currentNormalized)
                && !string.IsNullOrWhiteSpace(preferredNormalized)
                && (currentNormalized.Contains(preferredNormalized) || preferredNormalized.Contains(currentNormalized)))
            {
                return col.ColumnName;
            }
        }

        return string.Empty;
    }

    private string NormalizeColumnToken(string value)
    {
        if (string.IsNullOrWhiteSpace(value))
        {
            return string.Empty;
        }

        StringBuilder sb = new StringBuilder(value.Length);
        for (int i = 0; i < value.Length; i++)
        {
            char ch = value[i];
            if (char.IsLetterOrDigit(ch))
            {
                sb.Append(char.ToLowerInvariant(ch));
            }
        }

        return sb.ToString();
    }

    private decimal ParseDecimalSafe(string input)
    {
        if (string.IsNullOrWhiteSpace(input))
        {
            return 0m;
        }

        string cleaned = Regex.Replace(input, "[^0-9.]", string.Empty);
        decimal value;
        if (decimal.TryParse(cleaned, NumberStyles.AllowDecimalPoint, CultureInfo.InvariantCulture, out value))
        {
            return value;
        }

        if (decimal.TryParse(input, NumberStyles.Any, CultureInfo.CurrentCulture, out value))
        {
            return value;
        }

        return 0m;
    }

    private string GetGrowthSignal(List<decimal> monthValues)
    {
        if (monthValues == null || monthValues.Count < 2)
        {
            return "stable";
        }

        decimal firstHalf = 0m;
        decimal secondHalf = 0m;
        int half = monthValues.Count / 2;

        for (int i = 0; i < monthValues.Count; i++)
        {
            if (i < half)
            {
                firstHalf += monthValues[i];
            }
            else
            {
                secondHalf += monthValues[i];
            }
        }

        if (secondHalf > firstHalf * 1.1m)
        {
            return "upward";
        }

        if (secondHalf < firstHalf * 0.9m)
        {
            return "downward";
        }

        return "stable";
    }

    private string TryGenerateGeminiDashboardSummary(
        DashboardMetrics metrics,
        int totalOrders,
        int deliveredOrders,
        int pendingOrders,
        string fallbackSummary,
        out string sourceUsed)
    {
        sourceUsed = "Fallback (Local Summary)";
        try
        {
            string apiKey = GetGeminiApiKey();
            if (string.IsNullOrWhiteSpace(apiKey))
            {
                sourceUsed = "Fallback (Missing API Key)";
                return fallbackSummary;
            }

            string prompt = BuildDashboardPrompt(metrics, totalOrders, deliveredOrders, pendingOrders);
            string provider = string.Empty;
            string content = RequestGeminiSummary(apiKey, prompt, out provider);
            if (string.IsNullOrWhiteSpace(content))
            {
                sourceUsed = "Fallback (Gemini Unavailable)";
                return fallbackSummary;
            }

            string compact = content.Replace("\r", " ").Replace("\n", " ").Trim();
            if (compact.Length > 180)
            {
                compact = compact.Substring(0, 180).Trim();
            }

            sourceUsed = string.IsNullOrWhiteSpace(provider) ? "Gemini" : "Gemini (" + provider + ")";
            return compact;
        }
        catch
        {
            sourceUsed = "Fallback (Gemini Error)";
            return fallbackSummary;
        }
    }

    private string BuildDashboardPrompt(DashboardMetrics metrics, int totalOrders, int deliveredOrders, int pendingOrders)
    {
        string topCustomer = string.IsNullOrWhiteSpace(metrics.TopCustomerName) ? "N/A" : metrics.TopCustomerName;
        string trend = GetGrowthSignal(metrics.MonthValues);
        string monthSeries = string.Join(", ", metrics.MonthValues.Select(v => v.ToString("0.##", CultureInfo.InvariantCulture)).ToArray());

        StringBuilder sb = new StringBuilder();
        sb.Append("You are an analytics assistant for a paint retail admin dashboard. ");
        sb.Append("Write exactly 2 short sentences in simple business English. ");
        sb.Append("Sentence 1: current sales and fulfillment health. ");
        sb.Append("Sentence 2: short forecast and one action. ");
        sb.Append("Do not use bullets, markdown, or headings.\n");
        sb.Append("Data:\n");
        sb.Append("Total sales INR: ").Append(metrics.TotalSales.ToString("0.##", CultureInfo.InvariantCulture)).Append("\n");
        sb.Append("Current month revenue INR: ").Append(metrics.CurrentMonthRevenue.ToString("0.##", CultureInfo.InvariantCulture)).Append("\n");
        sb.Append("Total orders: ").Append(totalOrders).Append("\n");
        sb.Append("Delivered orders: ").Append(deliveredOrders).Append("\n");
        sb.Append("Pending orders: ").Append(pendingOrders).Append("\n");
        sb.Append("Top customer: ").Append(topCustomer).Append("\n");
        sb.Append("Stock alerts count: ").Append(metrics.StockAlertCount).Append("\n");
        sb.Append("Revenue trend: ").Append(trend).Append("\n");
        sb.Append("Last 6 month revenue series: ").Append(monthSeries).Append("\n");
        sb.Append("Keep it under 35 words total.");
        return sb.ToString();
    }

    private string GetProjectedRevenue(string growthSignal, decimal currentMonthRevenue, decimal totalSales)
    {
        decimal avgMonthly = totalSales > 0m ? totalSales / 6m : 0m;
        decimal projected;

        if (string.Equals(growthSignal, "upward", StringComparison.OrdinalIgnoreCase))
        {
            projected = Math.Max(currentMonthRevenue, avgMonthly) * 1.08m;
        }
        else if (string.Equals(growthSignal, "downward", StringComparison.OrdinalIgnoreCase))
        {
            projected = Math.Max(0m, Math.Max(currentMonthRevenue, avgMonthly) * 0.94m);
        }
        else
        {
            projected = Math.Max(currentMonthRevenue, avgMonthly);
        }

        return projected.ToString("N0", CultureInfo.InvariantCulture);
    }

    private string GetForecastLine(string growthSignal, decimal currentMonthRevenue, decimal totalSales, int orderCount)
    {
        decimal avgMonthly = totalSales > 0m ? totalSales / 6m : 0m;
        decimal projected;

        if (string.Equals(growthSignal, "upward", StringComparison.OrdinalIgnoreCase))
        {
            projected = Math.Max(currentMonthRevenue, avgMonthly) * 1.08m;
            return "Forecast suggests next period revenue may improve to around Rs. " + projected.ToString("N0", CultureInfo.InvariantCulture) + " if current momentum continues.";
        }

        if (string.Equals(growthSignal, "downward", StringComparison.OrdinalIgnoreCase))
        {
            projected = Math.Max(0m, Math.Max(currentMonthRevenue, avgMonthly) * 0.94m);
            return "Forecast suggests next period revenue may soften to around Rs. " + projected.ToString("N0", CultureInfo.InvariantCulture) + " unless corrective action is taken.";
        }

        projected = Math.Max(currentMonthRevenue, avgMonthly);
        if (orderCount == 0)
        {
            return "Forecast is limited due to low data volume for the selected period.";
        }

        return "Forecast suggests next period revenue may remain near Rs. " + projected.ToString("N0", CultureInfo.InvariantCulture) + " with stable demand.";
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

        string filePath = Server.MapPath("~/App_Data/gemini_api_key.txt");
        if (!string.IsNullOrWhiteSpace(filePath) && File.Exists(filePath))
        {
            return File.ReadAllText(filePath).Trim();
        }

        return string.Empty;
    }

    private string RequestGeminiSummary(string apiKey, string prompt, out string provider)
    {
        provider = string.Empty;
        const SecurityProtocolType Tls12 = (SecurityProtocolType)3072;
        ServicePointManager.SecurityProtocol = ServicePointManager.SecurityProtocol | Tls12;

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
        generationConfig["temperature"] = 0.5;
        generationConfig["maxOutputTokens"] = 160;
        body["generationConfig"] = generationConfig;

        string payload = serializer.Serialize(body);
        byte[] payloadBytes = Encoding.UTF8.GetBytes(payload);

        for (int i = 0; i < DashboardModelCandidates.Length; i++)
        {
            string model = DashboardModelCandidates[i];
            string endpoint = string.Format(
                GeminiEndpointFormat,
                model,
                HttpUtility.UrlEncode(apiKey));

            try
            {
                HttpWebRequest request = (HttpWebRequest)WebRequest.Create(endpoint);
                request.Method = "POST";
                request.ContentType = "application/json";
                request.Timeout = 12000;

                using (Stream stream = request.GetRequestStream())
                {
                    stream.Write(payloadBytes, 0, payloadBytes.Length);
                }

                using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                using (StreamReader reader = new StreamReader(response.GetResponseStream()))
                {
                    string json = reader.ReadToEnd();
                    provider = model;
                    string content = ExtractGeminiText(json);
                    if (!string.IsNullOrWhiteSpace(content))
                    {
                        return content;
                    }
                }
            }
            catch
            {
            }
        }

        return string.Empty;
    }

    private string ExtractGeminiText(string json)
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

    private DataTable FilterByDateRange(DataTable source)
    {
        if (!source.Columns.Contains("Purchasedate"))
        {
            return source;
        }

        DateTime fromDate;
        DateTime toDate;

        bool hasFrom = TryParseReportDate(TextBox1.Text.Trim(), out fromDate);
        bool hasTo = TryParseReportDate(TextBox2.Text.Trim(), out toDate);

        if (!hasFrom && !hasTo)
        {
            return source;
        }

        DataTable filtered = source.Clone();

        foreach (DataRow row in source.Rows)
        {
            DateTime purchaseDate;
            bool hasRowDate = TryParseReportDate(Convert.ToString(row["Purchasedate"]), out purchaseDate);
            if (!hasRowDate)
            {
                continue;
            }

            bool include = true;
            if (hasFrom)
            {
                include = include && purchaseDate.Date >= fromDate.Date;
            }
            if (hasTo)
            {
                include = include && purchaseDate.Date <= toDate.Date;
            }

            if (include)
            {
                filtered.ImportRow(row);
            }
        }

        return filtered;
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        RefreshReport();
    }

    protected void ButtonDownloadPdf_Click(object sender, EventArgs e)
    {
        DataTable allOrders = GetOrdersData();
        DataTable filtered = FilterByDateRange(allOrders);

        int totalOrders;
        int completedOrders;
        int pendingOrders;
        CalculateStatusCounts(filtered, out totalOrders, out completedOrders, out pendingOrders);

        DashboardMetrics metrics = BuildDashboardMetrics(filtered, completedOrders, pendingOrders);
        if (string.Equals(DropDownReportMode.SelectedValue, "2", StringComparison.OrdinalIgnoreCase))
        {
            string localSummary = metrics.AiSummary;
            string sourceUsed;
            string aiSummary = TryGenerateGeminiDashboardSummary(metrics, totalOrders, completedOrders, pendingOrders, localSummary, out sourceUsed);
            if (!string.IsNullOrWhiteSpace(aiSummary))
            {
                metrics.AiSummary = aiSummary;
            }
        }

        byte[] pdfBytes = BuildStyledReportPdf(filtered, metrics, totalOrders, completedOrders, pendingOrders);

        string fileName = "MRM_Report_" + DateTime.Now.ToString("yyyyMMdd_HHmmss", CultureInfo.InvariantCulture) + ".pdf";
        Response.Clear();
        Response.ContentType = "application/pdf";
        Response.AddHeader("Content-Disposition", "attachment; filename=" + fileName);
        Response.BinaryWrite(pdfBytes);
        Response.Flush();
        Response.End();
    }

    private byte[] BuildStyledReportPdf(DataTable filtered, DashboardMetrics metrics, int totalOrders, int completedOrders, int pendingOrders)
    {
        List<StringBuilder> pageStreams = new List<StringBuilder>();
        StringBuilder content = new StringBuilder();
        pageStreams.Add(content);

        decimal left = 36m;
        decimal right = 576m;
        decimal top = 770m;
        decimal bottom = 40m;
        decimal y = top;

        Action newPage = () =>
        {
            content = new StringBuilder();
            pageStreams.Add(content);
            y = top;
        };

        Action<decimal> ensureSpace = (needed) =>
        {
            if (y - needed < bottom)
            {
                newPage();
            }
        };

        Action<string, decimal, decimal, decimal, bool> drawText = (text, x, yy, size, bold) =>
        {
            string font = bold ? "/F2" : "/F1";
            string escaped = EscapePdfText(SafeAscii(text));
            content.Append("BT ")
                .Append(font)
                .Append(" ")
                .Append(size.ToString("0.##", CultureInfo.InvariantCulture))
                .Append(" Tf 1 0 0 1 ")
                .Append(x.ToString("0.##", CultureInfo.InvariantCulture))
                .Append(" ")
                .Append(yy.ToString("0.##", CultureInfo.InvariantCulture))
                .Append(" Tm (")
                .Append(escaped)
                .Append(") Tj ET\n");
        };

        Action<decimal, decimal, decimal, decimal> drawLine = (x1, y1, x2, y2) =>
        {
            content.Append(x1.ToString("0.##", CultureInfo.InvariantCulture)).Append(" ")
                .Append(y1.ToString("0.##", CultureInfo.InvariantCulture)).Append(" m ")
                .Append(x2.ToString("0.##", CultureInfo.InvariantCulture)).Append(" ")
                .Append(y2.ToString("0.##", CultureInfo.InvariantCulture)).Append(" l S\n");
        };

        Action<decimal, decimal, decimal, decimal> drawRect = (x, yy, w, h) =>
        {
            drawLine(x, yy, x + w, yy);
            drawLine(x, yy - h, x + w, yy - h);
            drawLine(x, yy, x, yy - h);
            drawLine(x + w, yy, x + w, yy - h);
        };

        Action<string, decimal, bool, int> drawWrapped = (text, fontSize, bold, maxChars) =>
        {
            foreach (string line in WrapTextByChars(text, maxChars))
            {
                ensureSpace(16m);
                drawText(line, left, y, fontSize, bold);
                y -= 14m;
            }
        };

        string fromDate = string.IsNullOrWhiteSpace(TextBox1.Text) ? "All" : TextBox1.Text.Trim();
        string toDate = string.IsNullOrWhiteSpace(TextBox2.Text) ? "All" : TextBox2.Text.Trim();
        string mode = string.Equals(DropDownReportMode.SelectedValue, "2", StringComparison.OrdinalIgnoreCase)
            ? "Option 2 - Smart Dashboard"
            : "Option 1 - Standard Report";

        drawText("MRM Paint App - Orders Report", left, y, 16m, true);
        y -= 20m;
        drawText("Generated: " + DateTime.Now.ToString("dd/MM/yyyy HH:mm", CultureInfo.InvariantCulture), left, y, 10m, false);
        y -= 14m;
        drawText("Report Mode: " + mode, left, y, 10m, false);
        y -= 14m;
        drawText("Date Filter: " + fromDate + " to " + toDate, left, y, 10m, false);
        y -= 10m;
        drawLine(left, y, right, y);
        y -= 18m;

        drawText("Summary", left, y, 12m, true);
        y -= 16m;
        drawText("Total Orders: " + totalOrders.ToString(CultureInfo.InvariantCulture), left, y, 10m, false);
        y -= 14m;
        drawText("Delivered: " + completedOrders.ToString(CultureInfo.InvariantCulture) + "   Pending: " + pendingOrders.ToString(CultureInfo.InvariantCulture), left, y, 10m, false);
        y -= 14m;
        drawText("Total Sales: Rs. " + metrics.TotalSales.ToString("N0", CultureInfo.InvariantCulture) + "   Monthly Revenue: Rs. " + metrics.CurrentMonthRevenue.ToString("N0", CultureInfo.InvariantCulture), left, y, 10m, false);
        y -= 14m;
        drawText("Top Customer: " + SafeAscii(metrics.TopCustomerName) + "   Stock Alerts: " + metrics.StockAlertCount.ToString(CultureInfo.InvariantCulture), left, y, 10m, false);
        y -= 20m;

        drawText("Insights Analysis", left, y, 12m, true);
        y -= 16m;
        drawWrapped(metrics.AiSummary, 10m, false, 95);
        y -= 6m;
        drawLine(left, y, right, y);
        y -= 18m;

        drawText("Orders Table", left, y, 12m, true);
        y -= 12m;

        string dateCol = ResolveFirstExistingColumn(filtered, new string[] { "Purchasedate" });
        string customerCol = ResolveFirstExistingColumn(filtered, new string[] { "username", "customername", "name" });
        string productCol = ResolveFirstExistingColumn(filtered, new string[] { "design", "designname", "subcategory", "categoryname", "productname", "product", "paintname", "itemname" });
        string statusCol = ResolveFirstExistingColumn(filtered, new string[] { "status" });
        string amountCol = ResolveFirstExistingColumn(filtered, new string[] { "totalamount", "amount", "price", "rate", "paintingrate", "cost" });

        decimal[] widths = new decimal[] { 40m, 78m, 110m, 160m, 72m, 80m };
        string[] headers = new string[] { "No", "Date", "Customer", "Product", "Status", "Amount" };

        Action drawTableHeader = () =>
        {
            ensureSpace(24m);
            decimal x = left;
            decimal rowTop = y;
            decimal rowHeight = 16m;
            drawRect(left, rowTop, right - left, rowHeight);
            for (int i = 0; i < headers.Length; i++)
            {
                drawText(headers[i], x + 3m, rowTop - 11m, 9m, true);
                x += widths[i];
                if (i < headers.Length - 1)
                {
                    drawLine(x, rowTop, x, rowTop - rowHeight);
                }
            }
            y -= rowHeight;
        };

        drawTableHeader();

        if (filtered == null || filtered.Rows.Count == 0)
        {
            ensureSpace(18m);
            drawText("No records found for selected date range.", left + 3m, y - 12m, 10m, false);
            y -= 18m;
        }
        else
        {
            for (int r = 0; r < filtered.Rows.Count; r++)
            {
                ensureSpace(18m);
                if (y - 18m < bottom)
                {
                    newPage();
                    drawText("MRM Paint App - Orders Report (continued)", left, y, 12m, true);
                    y -= 16m;
                    drawTableHeader();
                }

                DataRow row = filtered.Rows[r];
                string[] cells = new string[]
                {
                    (r + 1).ToString(CultureInfo.InvariantCulture),
                    FitCell(GetTableValue(row, dateCol), 15),
                    FitCell(GetTableValue(row, customerCol), 20),
                    FitCell(GetTableValue(row, productCol), 30),
                    FitCell(GetTableValue(row, statusCol), 12),
                    FitCell(GetTableValue(row, amountCol), 14)
                };

                decimal x = left;
                decimal rowTop = y;
                decimal rowHeight = 16m;

                drawRect(left, rowTop, right - left, rowHeight);
                for (int i = 0; i < cells.Length; i++)
                {
                    drawText(cells[i], x + 3m, rowTop - 11m, 9m, false);
                    x += widths[i];
                    if (i < cells.Length - 1)
                    {
                        drawLine(x, rowTop, x, rowTop - rowHeight);
                    }
                }

                y -= rowHeight;
            }
        }

        return BuildPdfDocument(pageStreams);
    }

    private byte[] BuildPdfDocument(List<StringBuilder> pageStreams)
    {
        int pageCount = Math.Max(1, pageStreams.Count);
        int objectCount = 4 + (pageCount * 2);
        long[] offsets = new long[objectCount + 1];

        MemoryStream ms = new MemoryStream();
        WriteAscii(ms, "%PDF-1.4\n");

        offsets[1] = ms.Position;
        WriteAscii(ms, "1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n");

        StringBuilder kids = new StringBuilder();
        for (int i = 0; i < pageCount; i++)
        {
            int pageObjectNumber = 5 + (i * 2);
            kids.Append(pageObjectNumber.ToString(CultureInfo.InvariantCulture)).Append(" 0 R ");
        }

        offsets[2] = ms.Position;
        WriteAscii(ms, "2 0 obj\n<< /Type /Pages /Kids [" + kids.ToString().Trim() + "] /Count " + pageCount.ToString(CultureInfo.InvariantCulture) + " >>\nendobj\n");

        offsets[3] = ms.Position;
        WriteAscii(ms, "3 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>\nendobj\n");

        offsets[4] = ms.Position;
        WriteAscii(ms, "4 0 obj\n<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold >>\nendobj\n");

        for (int i = 0; i < pageCount; i++)
        {
            int pageObjectNumber = 5 + (i * 2);
            int contentObjectNumber = pageObjectNumber + 1;
            byte[] contentBytes = Encoding.ASCII.GetBytes(pageStreams[i].ToString());

            offsets[pageObjectNumber] = ms.Position;
            WriteAscii(ms, pageObjectNumber.ToString(CultureInfo.InvariantCulture) + " 0 obj\n");
            WriteAscii(ms, "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Resources << /Font << /F1 3 0 R /F2 4 0 R >> >> /Contents " + contentObjectNumber.ToString(CultureInfo.InvariantCulture) + " 0 R >>\nendobj\n");

            offsets[contentObjectNumber] = ms.Position;
            WriteAscii(ms, contentObjectNumber.ToString(CultureInfo.InvariantCulture) + " 0 obj\n");
            WriteAscii(ms, "<< /Length " + contentBytes.Length.ToString(CultureInfo.InvariantCulture) + " >>\nstream\n");
            ms.Write(contentBytes, 0, contentBytes.Length);
            WriteAscii(ms, "\nendstream\nendobj\n");
        }

        long xrefPosition = ms.Position;
        WriteAscii(ms, "xref\n");
        WriteAscii(ms, "0 " + (objectCount + 1).ToString(CultureInfo.InvariantCulture) + "\n");
        WriteAscii(ms, "0000000000 65535 f \n");

        for (int i = 1; i <= objectCount; i++)
        {
            WriteAscii(ms, offsets[i].ToString("0000000000", CultureInfo.InvariantCulture) + " 00000 n \n");
        }

        WriteAscii(ms, "trailer\n");
        WriteAscii(ms, "<< /Size " + (objectCount + 1).ToString(CultureInfo.InvariantCulture) + " /Root 1 0 R >>\n");
        WriteAscii(ms, "startxref\n");
        WriteAscii(ms, xrefPosition.ToString(CultureInfo.InvariantCulture) + "\n");
        WriteAscii(ms, "%%EOF");

        return ms.ToArray();
    }

    private string ResolveFirstExistingColumn(DataTable table, string[] preferredNames)
    {
        if (table == null || preferredNames == null)
        {
            return string.Empty;
        }

        for (int i = 0; i < preferredNames.Length; i++)
        {
            string resolved = ResolveColumnName(table, preferredNames[i]);
            if (!string.IsNullOrWhiteSpace(resolved))
            {
                return resolved;
            }
        }

        return string.Empty;
    }

    private string GetTableValue(DataRow row, string columnName)
    {
        if (row == null || string.IsNullOrWhiteSpace(columnName) || !row.Table.Columns.Contains(columnName))
        {
            return "-";
        }

        string text = Convert.ToString(row[columnName]);
        if (string.IsNullOrWhiteSpace(text))
        {
            return "-";
        }

        return SafeAscii(text.Replace("\r", " ").Replace("\n", " ").Trim());
    }

    private string FitCell(string text, int maxChars)
    {
        string safe = string.IsNullOrWhiteSpace(text) ? "-" : SafeAscii(text.Trim());
        if (safe.Length <= maxChars)
        {
            return safe;
        }

        if (maxChars <= 3)
        {
            return safe.Substring(0, maxChars);
        }

        return safe.Substring(0, maxChars - 3) + "...";
    }

    private IEnumerable<string> WrapTextByChars(string text, int maxChars)
    {
        List<string> output = new List<string>();
        string input = string.IsNullOrWhiteSpace(text) ? string.Empty : SafeAscii(text.Trim());

        if (input.Length == 0)
        {
            output.Add(string.Empty);
            return output;
        }

        while (input.Length > maxChars)
        {
            int split = input.LastIndexOf(' ', maxChars);
            if (split <= 0)
            {
                split = maxChars;
            }

            output.Add(input.Substring(0, split).TrimEnd());
            input = input.Substring(split).TrimStart();
        }

        output.Add(input);
        return output;
    }

    private string EscapePdfText(string text)
    {
        if (string.IsNullOrEmpty(text))
        {
            return string.Empty;
        }

        string safe = text.Replace("\\", "\\\\").Replace("(", "\\(").Replace(")", "\\)");
        return safe.Replace("\t", " ");
    }

    private string SafeAscii(string text)
    {
        if (string.IsNullOrEmpty(text))
        {
            return string.Empty;
        }

        StringBuilder sb = new StringBuilder(text.Length);
        for (int i = 0; i < text.Length; i++)
        {
            char ch = text[i];
            if (ch >= 32 && ch <= 126)
            {
                sb.Append(ch);
            }
            else if (ch == '\r' || ch == '\n' || ch == '\t')
            {
                sb.Append(' ');
            }
            else
            {
                sb.Append('?');
            }
        }

        return sb.ToString();
    }

    private void WriteAscii(Stream stream, string content)
    {
        byte[] bytes = Encoding.ASCII.GetBytes(content);
        stream.Write(bytes, 0, bytes.Length);
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;

        DataTable dt = ViewState["ReportData"] as DataTable;
        if (dt == null)
        {
            dt = GetOrdersData();
        }
        BindGrid(dt);
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
    }

    private class DashboardMetrics
    {
        public decimal TotalSales { get; set; }
        public decimal CurrentMonthRevenue { get; set; }
        public string TopCustomerName { get; set; }
        public int StockAlertCount { get; set; }
        public int TotalOrders { get; set; }
        public string DeliveryRateText { get; set; }
        public int TotalUsers { get; set; }
        public int CustomRequestTotal { get; set; }
        public int CustomPendingCount { get; set; }
        public int CustomApprovedCount { get; set; }
        public int CustomPaidHoldCount { get; set; }
        public int CustomNotAvailableCount { get; set; }
        public string AiSummary { get; set; }
        public List<string> MonthLabels { get; set; }
        public List<decimal> MonthValues { get; set; }
        public List<string> DayLabels { get; set; }
        public List<decimal> DayValues { get; set; }
        public List<string> TopCustomerLines { get; set; }
        public List<string> StockAlertLines { get; set; }
        public List<string> TopProductLines { get; set; }
        public List<string> RequestFunnelLines { get; set; }
        public List<string> PendingActionLines { get; set; }

        public DashboardMetrics()
        {
            MonthLabels = new List<string>();
            MonthValues = new List<decimal>();
            DayLabels = new List<string>();
            DayValues = new List<decimal>();
            TopCustomerLines = new List<string>();
            StockAlertLines = new List<string>();
            TopProductLines = new List<string>();
            RequestFunnelLines = new List<string>();
            PendingActionLines = new List<string>();
            DeliveryRateText = "0%";
        }
    }
}