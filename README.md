# Doctor Appointment System (Django & SQLite)

A dynamic, fully responsive **Doctor Appointment System** web application built using **Python Django** and powered by a local pre-seeded SQLite database. The project enables seamless clinic operations connecting Patients, Doctors, and Administrators.

---

## 🚀 How to Run the Project (Any Windows Laptop)

We have created an automated startup launcher that handles dependency installation, database setup, and launches the application automatically.

### Easy 1-Step Setup:
1. Double-click the **`run_doctor_system.bat`** file in the root folder of this project.
2. The script will automatically:
   * Create a local Python virtual environment (`venv_portable`).
   * Install/upgrade all required packages (`django`, `pillow`, `pymysql`, `mysqlclient`).
   * Run initial database migrations.
   * Start the server.
   * Open your default web browser directly to the homepage: **`http://127.0.0.1:8000`**

---

## 📋 Features & Functionalities

### 🩺 1. Patients Panel
* **View Services:** Search through medical domains (Cardiology, Neurology, Orthopedics, Dental, etc.).
* **Doctor Profiles:** View active registered doctors, names, specializations, and booking hours.
* **Book Appointments:** Reserve slots with selected doctors using an easy form with future-date constraints.
* **Search Bookings:** Search appointment status (Approved, Cancelled, Completed) using name or unique 9-digit booking IDs.

### 🥼 2. Doctors Panel
* **Manage Appointments:** Check incoming new bookings.
* **Approve / Reject:** Transition requests through lifecycle status states with administrative logs.
* **Add Remark / Prescriptions:** Record patient medical session notes, prescribe medicines, and recommend diagnostic tests.

### 🔑 3. Administrator Control
* **Website Management:** Update clinic details, contact numbers, email, address, and about-us contents dynamically.
* **Manage Specialties:** Create, edit, and delete medical departments.
* **Manage Doctors:** Oversee registrations and examine general booking trends.
