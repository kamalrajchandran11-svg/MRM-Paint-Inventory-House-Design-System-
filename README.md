# MRM Paint Inventory & House Design System

![ASP.NET](https://img.shields.io/badge/ASP.NET-Web%20Forms%204.0-512BD4?logo=dotnet&logoColor=white)
![SQL Server](https://img.shields.io/badge/Database-SQL%20Server%20Express-CC2927?logo=microsoftsqlserver&logoColor=white)
![Frontend](https://img.shields.io/badge/Frontend-Bootstrap%204%20%7C%20jQuery-7952B3?logo=bootstrap&logoColor=white)
![AI](https://img.shields.io/badge/AI-Google%20Gemini%20API-4285F4?logo=google&logoColor=white)

A web-based **Paint Inventory, Order Management & House Design System** built with **ASP.NET Web Forms (.NET Framework 4.0)** and **SQL Server Express**. It streamlines customer paint shopping, custom house design requests, interactive canvas-based color visualization, employee branch management, and AI-assisted color palette recommendations.

---

## Features

### Customer Portal
- **Account Management** — Registration (`Userreg.aspx`) and login (`Userlogin.aspx`) with admin approval status and email notifications.
- **Paint Catalog & Ordering** — Browse available paints (`Orderproduct.aspx`, `Product.aspx`), manage items in the cart (`Add To Cart.aspx`), and track order history (`Uservieworder.aspx`).
- **House Design Requests** — Submit new house painting design requests with uploaded images (`Newrequest.aspx`) and monitor request progress (`viewreqstatus.aspx`).
- **AI Smart Color Recommendations** — Integrated with Google Gemini (`SmartColorRecommendationService.cs`) to suggest cohesive multi-color palettes (primary, secondary, accent, and fourth shades with hex codes and reasoning). Automatically falls back to built-in smart recommendations if no API key is configured.
- **Sample Designs Gallery** — Preview curated house paint design samples (`Viewdesign.aspx`).

### Admin & Design Portal
- **Admin Dashboard** — Central management hub (`Adminhome.aspx`) secured by admin login (`Adminlogin.aspx`).
- **User Approvals** — Review and approve or manage registered customers (`Viewuser.aspx`).
- **Inventory & Sample Design Management** — Add and manage paint products (`Product.aspx`) and sample designs (`Adddesign.aspx`).
- **Request & Design Workflow** — Review incoming house design requests (`Adminviewnewrequest.aspx`, `adminviewreq1.aspx`), confirm designs (`confirmdesign.aspx`), and email painted outputs back to customers.
- **Interactive Draw & Paint Visualizer** — Built-in browser drawing canvas (`Default7.aspx` with `jscolor.js`) and server-side PNG saving (`SaveImage.aspx` → `PaintedImages/`).
- **Order Processing** — Track and update customer paint orders (`Adminvieworder.aspx`) with automated email status updates.
- **Employee Branch Management** — Manage employee records, departments, branches, and statuses (`Adminemployee.aspx`).
- **Reports & AI Summaries** — View detailed orders reports (`report.aspx`) with optional Gemini-generated summaries.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | ASP.NET Web Forms (C#, .NET Framework 4.0) |
| Database | Microsoft SQL Server Express (`nippon`) |
| Frontend | HTML5, CSS3, Bootstrap 4, jQuery, Owl Carousel, Magnific Popup, `jscolor.js` |
| Icons & Fonts | Font Awesome 4.7, Elegant Icons, Themify Icons, Muli (Google Fonts) |
| AI Integration | Google Gemini REST API (`gemini-flash-latest`, `gemini-2.5-flash`, `gemma-3-4b-it`, `gemini-2.0-flash`) |
| Email | `System.Net.Mail.SmtpClient` |

---

## Project Structure

```text
MRMPAINT/
├── App_Code/
│   ├── Class1.cs                          # SQL Server connection helper
│   └── SmartColorRecommendationService.cs # Gemini AI color palette service + fallback
├── App_Data/
│   └── gemini_api_key.txt.example         # Local Gemini API key template
├── Bin/                                   # Compiled helper assemblies
├── Documentation/
│   ├── EmployeeModule.sql                 # SQL schema & seed data for mrm_employee
│   └── Section_4_3_DFD_System_Architecture.rtf
├── css/                                   # Stylesheets (Bootstrap, Font Awesome, custom)
├── fonts/                                 # Icon & web fonts
├── js/                                    # JavaScript libraries & main scripts
├── images/, img/, photos/                 # UI and product imagery
├── sampledesign/                          # Sample house design images
├── house design requst*/                  # Uploaded & painted house design images
├── PaintedImages/                         # Saved images from the Draw Design tool
├── Uploads/, acceptfiles/                 # Runtime uploads and accepted design files
├── Source/                                # Bundled frontend library archives
├── *.aspx / *.aspx.cs                     # Web Forms pages & code-behind files
├── index.html                             # Landing page
├── jscolor.js                             # Color picker library
├── Web.config                             # ASP.NET configuration (.NET 4.0)
└── README.md
```

---

## Key Pages

| Module | Pages |
|---|---|
| Public / Entry | `index.html`, `Index.aspx`, `Default.aspx` |
| Customer | `Userreg.aspx`, `Userlogin.aspx`, `Userhome.aspx`, `Orderproduct.aspx`, `Add To Cart.aspx`, `Uservieworder.aspx` |
| Design Requests | `Newrequest.aspx`, `Viewdesign.aspx`, `viewreqstatus.aspx`, `Default7.aspx`, `SaveImage.aspx` |
| Admin | `Adminlogin.aspx`, `Adminhome.aspx`, `Viewuser.aspx`, `Product.aspx`, `Adddesign.aspx`, `Adminviewnewrequest.aspx`, `adminviewreq1.aspx`, `confirmdesign.aspx`, `Adminvieworder.aspx`, `Adminemployee.aspx`, `report.aspx` |

---

## Database Setup

The application connects to a SQL Server Express database named `nippon` using Windows Integrated Security (configured in `App_Code/Class1.cs`):

```text
Data Source=KAMAL\SQLEXPRESS;Initial Catalog=nippon;Integrated Security=True
```

Update the `Data Source` in `App_Code/Class1.cs` to match your local SQL Server instance.

Core tables referenced in the project include:
- `mrm_adminlogin`
- `mrm_userreg`
- `mrm_employee` *(setup script provided in `Documentation/EmployeeModule.sql`)*
- `mrm_design1`
- `mrm_newrequest`
- `mrm_customcolorrequest`
- `mrm_purchasedetails2`

---

## Local Setup & Run

1. **Prerequisites**
   - Windows with **Visual Studio** (or IIS Express) supporting **.NET Framework 4.0**
   - **SQL Server Express** (and SSMS to run setup scripts)

2. **Configure the Database**
   - Create a database named `nippon` in SQL Server Express.
   - Run `Documentation/EmployeeModule.sql` to create and seed the `mrm_employee` table (along with the remaining project tables).
   - Update the connection string in `App_Code/Class1.cs` if your SQL Server instance name differs.

3. **Configure Gemini AI (Optional)**
   - Copy `App_Data/gemini_api_key.txt.example` to `App_Data/gemini_api_key.txt` and paste your Gemini API key — **or** set the `GEMINI_API_KEY` environment variable / `appSettings` entry in `Web.config`.
   - `App_Data/gemini_api_key.txt` is listed in `.gitignore` so your key is never committed.
   - Without an API key, the app falls back to built-in color recommendations.

4. **Launch**
   - Open the folder as a Website in Visual Studio and run via IIS Express.
   - Open `index.html` or `Index.aspx` to get started.

---

## Configuration Notes

- **File Upload Limit:** `Web.config` allows uploads up to `30 MB` (`maxRequestLength="30720"`, `maxAllowedContentLength="31457280"`).
- **Email Notifications:** Configure valid SMTP credentials in the mail-sending pages before deploying to a live environment. Keep API keys and passwords out of version control.

---

## Author

**Kamalraj Chandran** — [GitHub](https://github.com/kamalrajchandran11-svg)
