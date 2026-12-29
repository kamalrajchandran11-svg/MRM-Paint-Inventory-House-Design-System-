# MRM-Paint-Inventory-House-Design-System-

ASP.NET Web Forms (.NET Framework 4.0) application for managing paint inventory, customer orders, employee workflows, and house painting design requests with optional Gemini AI smart color recommendations.

## Structure

- `*.aspx` / `*.aspx.cs` — Web Forms pages for admin, employee, and customer workflows (login, registration, product catalog, cart, orders, design requests, reports).
- `App_Code/` — Shared database connection helper (`Class1.cs`) and `SmartColorRecommendationService.cs`.
- `App_Data/gemini_api_key.txt.example` — Template for configuring the Gemini API key locally.
- `Documentation/` — SQL schema (`EmployeeModule.sql`) and architecture documentation.
- `css/`, `js/`, `fonts/`, `images/`, `img/`, `sampledesign/`, `house design requst*/` — Frontend assets and project imagery.

## Local Setup

1. Configure SQL Server Express with the `nippon` database (connection string is in `App_Code/Class1.cs`).
2. Copy `App_Data/gemini_api_key.txt.example` to `App_Data/gemini_api_key.txt` and add your Gemini API key (or set the `GEMINI_API_KEY` environment variable).
3. Run the site in IIS Express / Visual Studio targeting .NET Framework 4.0.
