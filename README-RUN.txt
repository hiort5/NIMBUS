===================================================
  NIMBUS - Smart Restaurant Quick Start Guide
===================================================

PROJECT PLACEMENT (XAMPP):
  Place this project folder inside your XAMPP htdocs directory, e.g.:
    <XAMPP_DIR>\htdocs\smart_restaurant   (or <XAMPP_DIR>\htdocs\NIMBUS-)

REQUIREMENTS:
  - XAMPP (Apache + PHP 8.x + MySQL / MariaDB)

DATABASE SETUP:
  1. Start Apache and MySQL in XAMPP Control Panel
  2. Open http://localhost/phpmyadmin/
  3. Create a database named: smart_restaurant
  4. Select "smart_restaurant" -> Import -> choose "database/nimbus.sql" -> Go
  5. Verify credentials in config/db.php (default XAMPP: root / empty password)

HOW TO START (WINDOWS):
  Option 1: Double-click "run.bat" in this folder (auto-detects XAMPP on C:\ or D:\,
            starts Apache & MySQL if needed, and opens the portal in your browser).
  Option 2: Start Apache and MySQL manually in XAMPP Control Panel and open:
            http://localhost/<folder-name>/

HOW TO STOP XAMPP:
  - Open XAMPP Control Panel (<XAMPP_DIR>\xampp-control.exe)
  - Click "Stop" next to Apache and MySQL

PORTALS:
  Landing Suite: http://localhost/<folder-name>/index.php
  Customer:      http://localhost/<folder-name>/customer/
  Kitchen KDS:   http://localhost/<folder-name>/kitchen/dashboard.php
  Counter POS:   http://localhost/<folder-name>/counter/dashboard.php
  Admin Portal:  http://localhost/<folder-name>/admin/login.php
                 (Demo credentials: admin / admin123)
