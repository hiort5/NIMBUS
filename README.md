# NIMBUS — Automated Restaurant Food Ordering and Management System

![PHP](https://img.shields.io/badge/PHP-8.x-777BB4?style=flat-square&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-MariaDB-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3.7-7952B3?style=flat-square&logo=bootstrap&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-ES6%2B_Fetch-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![XAMPP](https://img.shields.io/badge/Server-XAMPP-FB7A24?style=flat-square&logo=xampp&logoColor=white)

---

## 1. Project Introduction

**NIMBUS** (*Automated Restaurant Food Ordering and Management System*) is a full-stack, multi-portal dine-in restaurant web application built with **PHP**, **MySQL**, **HTML5**, **CSS3**, **JavaScript**, and **Bootstrap 5.3.7**.

It digitizes the complete in-restaurant workflow across four interconnected portals—**Customer Dining**, **Kitchen Display System (KDS)**, **Counter POS**, and **Admin Management**—backed by a shared 8-table relational MySQL database (`smart_restaurant`).

---

## 2. Problem Statement

Traditional dine-in restaurants that rely on printed menus, handwritten order slips, and manual cash registers frequently experience:
- Delays between customers placing orders and kitchen staff receiving tickets.
- Order transcription mistakes, missing item updates, and slow table turnover.
- Difficulty tracking active bills across multiple orders submitted during a single table visit.
- Lack of instant menu stock synchronization when dishes run out mid-shift.

NIMBUS addresses these operational gaps with a unified, browser-based dining and kitchen workflow.

---

## 3. Project Objectives

- Provide a self-service table ordering terminal for tables **1 to 20** with real-time item availability.
- Synchronize incoming customer orders directly with a live **Kitchen Display System (KDS)** featuring audio notifications and stage tracking.
- Give front-of-house cashiers a live **Counter POS** floor overview with aggregated session billing and dual settlement flows (**UPI QR** and **Counter Slip**).
- Equip administrators with an executive dashboard displaying live KPIs, menu CRUD operations, dish image uploads, and instant stock toggling.
- Store dining sessions, orders, line items, and payments in a normalized MySQL schema with foreign-key integrity.

---

## 4. Main Features

- **Unified Portal Launcher (`index.php`):** Displays live database metrics (Available Menu Items, Occupied Tables, Live Kitchen Orders) and quick navigation to all four operational modules.
- **Session-Based Table Lifecycle:** Tracks every table visit (`Dining` &rarr; `Waiting Payment` &rarr; `Completed`) and prevents double-booking occupied tables.
- **Real-Time Polling & Notifications:** Auto-refreshes the Kitchen Display every 3 seconds with Web Audio API chime alerts and live customer order-status polling.
- **Dual Checkout Support:** Supports instant UPI QR code generation (with online QR API + client-side `QRCode.js` canvas fallback) and printable counter payment slips/receipts.
- **Responsive Multi-Theme UI:** Distinct light dining interface for guests and high-contrast dark mode dashboards for Kitchen, Counter, and Admin teams.

---

## 5. Customer Module (`customer/`)

- **Table Selection (`customer/index.php`):** Interactive 20-table picker showing real-time `Vacant` and `Occupied` states; resumes active sessions automatically if present.
- **Interactive Digital Menu (`customer/dashboard.php`):**
  - Displays only `Available` dishes organized into parent categories (`Fast Food`, `Beverages`, `Desserts`) and subcategories (`Burger`, `Pizza`, `Wraps`, `Chicken`, `Fries`, `Soft Drinks`, `Ice Cream`, `Brownies`, `Cake`).
  - Client-side live search by dish name and instant category/subcategory chip filtering (`Nimbus.setupMenuFilter()`).
  - Veg / Non-Veg dietary markers, dish descriptions, and culinary highlight tags (`BestSeller`, `Chef's Pick`, `Ice Chilled`, `Sweet Treat`).
- **Shopping Cart & Order Placement (`customer/add_to_cart.php`, `cart.php`, `cart_sidebar.php`, `place_order.php`):**
  - Add items from the menu via AJAX without full page reload, update cart quantities (`+`/`-`), remove items, or clear cart.
  - Converts confirmed cart items transactionally into `orders` and `order_items` records and increments the session total.
- **Live Order Tracking (`customer/order_progress.php`):** 4-stage visual progress stepper (`Pending` &rarr; `Preparing` &rarr; `Ready` &rarr; `Served`) showing the latest order status.
- **Billing & Receipt (`payment.php`, `upi_payment.php`, `counter_payment.php`, `counter_bill.php`, `receipt.php`, `end_session.php`):**
  - Aggregates all orders placed during a dining session.
  - Generates a UPI QR payment page or printable Counter Payment Slip, then outputs a printable `PAID` tax invoice/receipt and releases the table upon exit.

---

## 6. Admin Module (`admin/`)

- **Authentication (`admin/login.php`, `logout.php`):** Session-protected administrator login gate.
- **Executive KPI Dashboard (`admin/dashboard.php`):** Displays total menu items, in-stock vs. out-of-stock counts, total orders placed, gross settled revenue, floor capacity (`20`), quick actions, and the 6 most recent orders.
- **Menu Catalog Management (`admin/view_food.php`):** Searchable catalog table listing dish thumbnails, categories/subcategories, pricing, availability, and edit/delete actions.
- **Dish CRUD & Image Upload (`add_food.php`, `edit_food.php`, `delete_food.php`):** Uses `mysqli_prepare` prepared statements, category/subcategory dropdown filtering, live image preview, file extension/size validation (5 MB limit for `jpg`, `jpeg`, `png`, `webp`, `jfif`), and automatic cleanup of replaced/deleted image files.
- **One-Click Stock Toggle (`admin/toggle_stock.php`):** AJAX endpoint to switch dishes between `Available` and `Out of Stock`, reflected immediately on customer menus.

---

## 7. Kitchen Module (`kitchen/`)

- **Live Kitchen Display System (`kitchen/dashboard.php`, `fetch_orders.php`):**
  - Polls active orders (`status != 'Served'`) every 3 seconds without full page refreshes.
  - Triggers a synthesized Web Audio API chime (`Nimbus.playChime()`) and toast alert whenever a new `Pending` order arrives (with Sound ON/OFF toggle).
  - Color-coded elapsed wait timers (`<5m`, `5–14m`, `15m+`), per-item cook checkboxes, and status filter chips (`All`, `Pending`, `Preparing`, `Ready`).
- **One-Click Status Workflow (`kitchen/update_status.php`):** Advances tickets across `Pending` &rarr; `Preparing` &rarr; `Ready` &rarr; `Served`.
- **Table-Wise Aggregation (`kitchen/table_view.php`):** Groups active non-served orders per occupied table.
- **Order Checklist & History (`order_details.php`, `completed_orders.php`):** Detailed cook checklist view for individual orders and a history table of all `Served` orders.

---

## 8. Counter Module (`counter/`)

- **20-Table Floor Plan Dashboard (`counter/dashboard.php`):**
  - Live summary cards for Vacant Tables, Active Dining, Payment Pending, and Today's Revenue.
  - Filterable 20-table floor grid (`All`, `Occupied`, `Vacant`, `Pending Pay`) showing Session ID, start time, and live itemized bill total.
- **Payment Settlement (`counter/mark_paid.php`):** Executes a database transaction to mark pending counter bills as `Paid` (or create a settled `Counter` payment record), record `end_time`, and close the dining session.
- **Manual Table Release (`counter/force_end_session.php`):** Allows counter staff to force-close a dining session and free the table.

---

## 9. Technologies Used

| Layer | Technology |
| :--- | :--- |
| **Backend** | PHP 8.x (Procedural PHP + `mysqli`) |
| **Database** | MySQL / MariaDB (InnoDB, 8 normalized tables) |
| **Frontend** | HTML5, CSS3 (`assets/css/nimbus.css`), Bootstrap 5.3.7 (CDN) |
| **Client Scripting** | Vanilla JavaScript ES6+ (`Fetch API`, `Web Audio API`, `FileReader`, `QRCode.js` fallback) |
| **Local Stack** | XAMPP (Apache HTTP Server + MariaDB/MySQL) |

---

## 10. Application Screenshots

### Customer Experience
| Table Selection (20 Tables) | Digital Menu & Live Sidebar |
| :---: | :---: |
| ![Customer Table Selection](docs/screenshots/customer-table-selection.png) | ![Customer Menu Dashboard](docs/screenshots/customer-menu-dashboard.png) |

| Shopping Cart & Summary | Live Order Tracking |
| :---: | :---: |
| ![Shopping Cart](docs/screenshots/customer-cart.png) | ![Live Order Tracking](docs/screenshots/customer-order-tracking.png) |

| Counter Payment Slip | Paid Invoice & Receipt |
| :---: | :---: |
| ![Counter Slip](docs/screenshots/customer-counter-slip.png) | ![Paid Receipt](docs/screenshots/customer-receipt.png) |

### Kitchen, Counter POS & Admin Modules
| Kitchen Display System (KDS) | Counter POS Floor Plan |
| :---: | :---: |
| ![Kitchen KDS Dashboard](docs/screenshots/kitchen-kds-dashboard.png) | ![Counter POS Dashboard](docs/screenshots/counter-pos-dashboard.png) |

| Admin Executive Dashboard | Admin Food Menu Catalog |
| :---: | :---: |
| ![Admin Dashboard](docs/screenshots/admin-dashboard.png) | ![Admin Menu Catalog](docs/screenshots/admin-menu-catalog.png) |

| Admin Login | Add New Dish |
| :---: | :---: |
| ![Admin Login](docs/screenshots/admin-login.png) | ![Admin Add Dish](docs/screenshots/admin-add-dish.png) |

### System & Database Diagrams
Clean diagram exports (ER Diagram, System Flowchart, and Level 0/1/2 DFDs) are available in [`docs/diagrams/`](docs/diagrams/), including the [Entity-Relationship Diagram](docs/diagrams/08_System_ER_Diagram.png).

---

## 11. Project Folder Structure

```text
NIMBUS-/
├── admin/                  # Admin authentication, KPI dashboard, menu CRUD & stock toggle
├── assets/
│   ├── css/nimbus.css      # Unified UI styles across all portals
│   ├── images/             # Menu dish photos & visual assets
│   └── js/nimbus.js        # Toast alerts, Web Audio chime, image preview & menu filter
├── config/
│   ├── db.php              # Active local MySQL database connection
│   └── db.example.php      # Safe template configuration file
├── counter/                # Counter POS 20-table floor plan & settlement handlers
├── customer/               # Table selection, menu, cart, UPI/Counter billing & tracking
├── database/
│   └── nimbus.sql          # Complete MySQL schema & sample seed data
├── docs/
│   ├── diagrams/           # ER Diagram, System Flowchart & DFD PNGs
│   └── screenshots/        # Application UI screenshots
├── kitchen/                # Live KDS ticket queue, table view & order history
├── .gitignore
├── index.php               # Multi-portal entry suite
├── README.md
├── README-RUN.txt          # Quick-start reference guide
└── run.bat                 # Portable Windows XAMPP launcher
```

---

## 12. System Requirements

- **Operating System:** Windows 10/11 (or macOS / Linux with Apache, PHP & MySQL)
- **Web Server & Runtime:** XAMPP (recommended) with **Apache**, **PHP 8.0+**, and **MySQL 5.7+ / MariaDB 10.4+**
- **PHP Extensions:** `mysqli` (enabled by default in XAMPP)
- **Browser:** Modern Chrome, Edge, or Firefox (Internet connection needed for Bootstrap 5.3.7 CDN and QR API; client-side QR canvas fallback also requires CDN script load)

---

## 13. XAMPP Installation Instructions

1. Download and install **[XAMPP](https://www.apachefriends.org/)** (PHP 8.x bundle).
2. Clone or copy this repository folder into XAMPP's `htdocs` directory:
   ```bash
   git clone https://github.com/hiort5/NIMBUS-.git
   ```
   Ensure the folder is placed at `<XAMPP_DIR>/htdocs/NIMBUS-` (or `<XAMPP_DIR>/htdocs/smart_restaurant`).
3. Open **XAMPP Control Panel** and start **Apache** and **MySQL**.

---

## 14. Database Import Instructions

The schema and sample seed data are stored in [`database/nimbus.sql`](database/nimbus.sql) (8 tables: `admin`, `categories`, `subcategories`, `menu`, `dining_session`, `orders`, `order_items`, `payments`).

1. Open phpMyAdmin in your browser: `http://localhost/phpmyadmin/`
2. Click **New** in the left sidebar, enter database name **`smart_restaurant`**, select collation `utf8mb4_general_ci`, and click **Create**.
   *(Important: `database/nimbus.sql` contains table definitions and data without a `CREATE DATABASE` statement, so create `smart_restaurant` first).*
3. Click on the **`smart_restaurant`** database in the left sidebar.
4. Go to the **Import** tab, click **Choose File**, and select `database/nimbus.sql`.
5. Scroll down and click **Import** (or **Go**).

---

## 15. Database Configuration

Verify [`config/db.php`](config/db.php) matches your local MySQL credentials (or copy [`config/db.example.php`](config/db.example.php) to `config/db.php` if setting up fresh):

```php
$host = "localhost";
$user = "root";
$password = "";
$database = "smart_restaurant";
```

To customize the demo UPI ID displayed on the UPI checkout page, update `$upi_id` and `$payee_name` inside `customer/upi_payment.php`.

---

## 16. How to Run the Application

### Option A: Automated Launcher (Windows)
Double-click **`run.bat`** inside the project folder. It automatically detects XAMPP (`C:\xampp`, `D:\xampp`, or `%XAMPP_HOME%`), starts Apache and MySQL if they are not already running, and opens the application in your default browser.

### Option B: Manual Launch
Start Apache and MySQL in XAMPP Control Panel and open `http://localhost/NIMBUS-/` (or `http://localhost/<your-folder-name>/`).

### Module URLs & Demo Credentials
| Portal | Path | Access |
| :--- | :--- | :--- |
| **Suite Home** | `/index.php` | Open access |
| **Customer Dining** | `/customer/index.php` | Select any vacant table (`1–20`) |
| **Kitchen KDS** | `/kitchen/dashboard.php` | Open access |
| **Counter POS** | `/counter/dashboard.php` | Open access |
| **Admin Portal** | `/admin/login.php` | Username: `admin` / Password: `admin123` |

---

## 17. Security Notes & Future Enhancements

> **Portfolio Note:** Because this application was built for academic evaluation and local restaurant LAN demonstrations, it preserves straightforward setup defaults. Before deploying to a public production server, the following engineering upgrades are planned:

- **Password Hashing:** Migrate plaintext admin passwords to `password_hash()` / `password_verify()` and remove default credential hints from the login UI.
- **Role-Based Access Control:** Add session authentication gates to Kitchen KDS and Counter POS routes (`kitchen/` and `counter/`).
- **Consistent Prepared Statements & CSRF Protection:** Convert remaining `mysqli_query()` calls to prepared statements and replace GET-based state mutations (`delete_food.php`, `toggle_stock.php`, `update_status.php`, `force_end_session.php`) with POST + CSRF tokens.
- **MIME-Level Upload Validation & Production Error Config:** Enforce `finfo` MIME inspection on dish uploads and disable `display_errors` in production.
- **Real-Time WebSockets & Sales Analytics:** Replace 3-second HTTP polling with WebSockets/SSE and add date-range revenue charts & GST tax configuration.

---

## 18. Author Information

- **Author:** Rohit (`hiort5`)
- **Program:** Master of Computer Applications (MCA)
- **GitHub:** [github.com/hiort5](https://github.com/hiort5)
- **Repository:** [github.com/hiort5/NIMBUS-](https://github.com/hiort5/NIMBUS-)

*All Rights Reserved. Shared strictly for software engineering portfolio review and educational evaluation.*
