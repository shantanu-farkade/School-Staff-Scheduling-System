## School Faculty Scheduling System

### Overview
This is a PHP + MySQL web application for managing school faculty schedules.

- Admins can manage courses, subjects, faculty, users, and build/view schedules on a calendar.
- Faculty can log in using their faculty ID number to view their own schedules.
- Calendars are rendered with FullCalendar; UI uses Bootstrap and jQuery.

### Demo Roles and Logins
- Admin Panel: `http://localhost/schedulings/admin/login.php`
  - Username: `admin`
  - Password: `admin123`
- Faculty Portal: `http://localhost/schedulings/login.php`
  - Sample IDs (from sample data): `06232014`, `37362629`

Note: Admin passwords are stored as MD5 hashes in the database (for legacy compatibility only). Do not use in production.

---

## Requirements
- PHP 7.2+ (tested with PHP 7.x)
- MySQL/MariaDB 10.4+
- Web server (Apache via XAMPP/WAMP/Laragon or similar)
- Browser with JavaScript enabled

Bundled front-end libraries (included in `admin/assets/`):
- Bootstrap, jQuery, DataTables, Select2, jQuery DateTimePicker, FullCalendar, Font Awesome

---

## Project Structure and Key Functionality

```
schedulings/
  admin/
    admin_class.php        <- Backend actions (login, CRUD for users/courses/subjects/faculty/schedules, events)
    ajax.php               <- AJAX endpoint router (?action=... => methods in admin_class.php)
    db_connect.php         <- Database connection (mysqli) to `scheduling_db`
    index.php              <- Admin dashboard shell (loads pages via ?page=...)
    login.php              <- Admin login page
    home.php               <- Admin dashboard home
    navbar.php             <- Admin sidebar menu
    topbar.php             <- Admin top navbar (account/logout)
    header.php             <- Shared CSS/JS includes for admin UI
    courses.php            <- Manage courses (CRUD)
    subjects.php           <- Manage subjects (CRUD)
    faculty.php            <- Manage faculty (CRUD)
    users.php              <- Manage users (Admin-only)
    schedule.php           <- Admin calendar to view/add schedules; fetches via AJAX
    manage_*.php           <- Modal forms used by pages above (loaded via uni_modal)
    view_*.php             <- Modal views for details (e.g., view_schedule.php)
    database/
      scheduling_db.sql    <- Full database schema + seed data
    assets/                <- All front-end libraries and styles (CSS/JS/images/fonts)

  index.php                <- Faculty calendar view (requires faculty login session)
  login.php                <- Faculty login (by ID number)
  header.php               <- Shared CSS/JS includes for faculty pages
  topbar.php               <- Faculty top navbar (logout)
  view_schedule.php        <- Modal to display a schedule’s details
```

### Data Model (Database Tables)
- `users` (Admin/Staff)
  - `id`, `name`, `username`, `password` (MD5), `type` (1=Admin, 2=Staff, 3=Subscriber)
- `faculty`
  - `id`, `id_no`, `firstname`, `middlename`, `lastname`, `contact`, `gender`, `address`, `email`
- `courses`
  - `id`, `course`, `description`
- `subjects`
  - `id`, `subject`, `description`
- `schedules`
  - `id`, `faculty_id`, `title`, `schedule_type` (1=class,2=meeting,3=others), `description`, `location`,
    `is_repeating` (0/1), `repeating_data` (JSON `{dow,start,end}`), `schedule_date` (for single date),
    `time_from`, `time_to`, `date_created`

### Core Backend Flow
- `admin/ajax.php` routes requests by `?action=...` to methods in `admin/admin_class.php`.
- Examples:
  - `action=login` -> admin login (sets `$_SESSION['login_*']`)
  - `action=login_faculty` -> faculty login by `id_no`
  - `action=save_course` / `delete_course` (CRUD)
  - `action=save_subject` / `delete_subject` (CRUD)
  - `action=save_faculty` / `delete_faculty` (CRUD)
  - `action=save_schedule` / `delete_schedule` (CRUD)
  - `action=get_schecdule` -> returns JSON events for FullCalendar

### Calendars
- Admin `schedule.php`: pick a faculty to view their schedules on the calendar; can open modals to add/edit.
- Faculty `index.php`: renders the logged-in faculty’s schedules via `admin/ajax.php?action=get_schecdule`.
- `view_schedule.php` displays a schedule’s details in a modal.

---

## Step-by-Step Setup (Local Machine)

### 1) Install a PHP + MySQL stack
Use one of:
- XAMPP (Windows/macOS/Linux)
- WAMP (Windows)
- Laragon (Windows)
- MAMP (macOS)

Make sure Apache and MySQL/MariaDB services are running.

### 2) Place the project in your web root
- For XAMPP (Windows): copy the `schedulings` folder into `C:\xampp\htdocs\`.
- Your local URL will be: `http://localhost/schedulings/`

### 3) Create the database and import schema
1. Open phpMyAdmin at `http://localhost/phpmyadmin/`.
2. Create a database named `scheduling_db` (utf8mb4 collation is fine).
3. Select the `scheduling_db` database.
4. Go to the Import tab and import the file: `schedulings/admin/database/scheduling_db.sql`.

This will create tables and seed sample data (admin user, faculty, courses, subjects, schedule examples).

### 4) Configure database connection (if needed)
Open `schedulings/admin/db_connect.php` and verify the credentials match your local setup:

```php
$conn= new mysqli('localhost','root','','scheduling_db')or die("Could not connect to mysql".mysqli_error($con));
```

- If your MySQL root has a password, set it here (second string argument).
- If you use a different database name or host, update accordingly.

### 5) Start the app
- Admin panel: `http://localhost/schedulings/admin/login.php`
  - Login with: `admin` / `admin123`
- Faculty portal: `http://localhost/schedulings/login.php`
  - Enter a sample Faculty ID from the database, e.g., `06232014`.

If login succeeds, you’ll be redirected and see the calendar/dashboard.

---

## How to Use (Quick Guide)

### Admin
1. Log in at `admin/login.php` using admin credentials.
2. From the sidebar:
   - Courses: add/edit/delete course entries.
   - Subjects: add/edit/delete subjects.
   - Faculty: add/edit/delete faculty profiles. The system can auto-generate `id_no` if left blank.
   - Schedule: open the calendar; choose a faculty from the dropdown; click “New Entry” to add schedules.
   - Users (Admins only): add/edit/delete admin/staff users.
3. Calendar Events
   - Repeating events: check “is repeating” (handled by the form modal) to supply days of week and start/end dates.
   - Single-day events: provide `schedule_date`, `time_from`, and `time_to`.
4. Click an event to view details (modal); delete or update via respective modals.

### Faculty
1. Visit `login.php` and enter your `id_no`.
2. You’ll be redirected to a calendar view with your schedules.
3. Click an event to view its details.

---

## Troubleshooting

- Warning: Undefined array key `login_type` or `system`
  - Make sure sessions are started before accessing session keys and use `isset(...)` when reading them.
  - Confirm you are hitting pages via `index.php` shells which start sessions and include shared headers.

- Blank calendar or no events
  - Ensure the database is imported and that the `schedules` table has rows.
  - For faculty calendar, verify you’re logged in as a faculty (session has `login_id`).
  - Check browser console for AJAX errors (network tab to inspect `admin/ajax.php?action=get_schecdule`).

- Database connection errors
  - Verify `admin/db_connect.php` credentials and that MySQL is running.
  - Confirm the database name: `scheduling_db`.

- CSS/JS not loading
  - Confirm the project path: `http://localhost/schedulings/` (folder name matters for relative paths).
  - Check that files exist under `admin/assets/`.

---

## Security Notes (for demos/class projects)
- Passwords are stored with MD5 in this sample. For real systems use password_hash/password_verify with bcrypt/argon2.
- Use prepared statements to prevent SQL injection.
- Restrict direct access to admin pages by session checks (already present) and harden uploads if enabled.

---

## Maintaining and Extending
- Add new pages to the admin by creating `*.php` and including them via `index.php?page=yourpage`.
- Add new AJAX actions in `admin/ajax.php` and implement the method in `admin/admin_class.php`.
- Front-end JS utilities: `uni_modal`, `_conf`, and `alert_toast` are globally available in the shell pages to help with modals, confirmations, and notifications.

---

## Credits
- Libraries: Bootstrap, jQuery, DataTables, Select2, FullCalendar, Font Awesome (bundled in `admin/assets/`).


