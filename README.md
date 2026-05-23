# 🎓 University Management System (DBMS Project)

A modern, full-stack **University Management System** designed to streamline academic operations, hostel allocations, course scheduling, and student enrollment records. Built as a Database Management System (DBMS) project, it combines a responsive React frontend, a robust Express backend, and a PostgreSQL relational database.

---

## 🚀 Key Features

*   **📊 Interactive Dashboard:** Instant metrics showing total Students, Instructors, Departments, Hostels, Courses, and Classrooms with interactive cards.
*   **👩‍🎓 Student Management:** Register, update, search, and manage student details.
*   **👨‍🏫 Instructor Management:** Track instructors, their departments, salaries, and details.
*   **🏢 Department Management:** Organize and manage university departments.
*   **📚 Course Directory:** Catalog academic courses, credits, and match them to specific departments.
*   **🕒 Classroom Scheduler:** Schedule classes across rooms, timeslots, and manage seat capacities.
*   **📝 Academic Enrollments:** Register students to courses and track ongoing academic records.
*   **🏨 Hostel Allocation:** Manage hostel building details, room capacities, and assign student occupancies.

---

## 🛠️ Technology Stack

| Component | Technology | Description |
| :--- | :--- | :--- |
| **Frontend** | React (Vite) | Modern, fast, state-managed SPA development |
| **Styling** | Vanilla CSS | Bespoke CSS layout using custom variables, responsive grid systems |
| **Icons** | React Icons | Sleek modern typography icons |
| **Backend** | Node.js & Express | RESTful API design with clean modular routing |
| **Database** | PostgreSQL | Enterprise-grade relational database management |
| **Database Client** | `pg` (node-postgres) | High-performance PostgreSQL client for Node.js |
| **Dev Tooling** | Nodemon | Hot-reloads backend server upon code changes |

---

## 📁 Repository Structure

```text
University-Manage1/
├── PMK_COLLEGE.sql                  # PostgreSQL Database Schema & Seed Data
└── University-Manage-main/          # Core Codebase
    ├── package.json                 # Client dependencies & scripts
    ├── vite.config.js               # Vite configurations
    ├── index.html                   # HTML Entry point
    ├── src/                         # React components, pages & API service
    │   ├── api/                     # Axios API endpoints
    │   ├── components/              # Layout, Navbar, Sidebar, Modals
    │   ├── pages/                   # Feature Pages (Dashboard, Students, etc.)
    │   └── main.jsx                 # Client entry point
    └── server/                      # Express Backend
        ├── package.json             # Server dependencies & scripts
        ├── server.js                # Server entry point
        ├── db/                      # Database pool settings (db.js)
        └── routes/                  # Express routes matching each entity
```

---

## ⚙️ Setup & Installation

### Prerequisites
*   [Node.js](https://nodejs.org/) installed on your machine.
*   [PostgreSQL](https://www.postgresql.org/) database server installed and running.

---

### 1. Database Setup

1.  Open your PostgreSQL CLI (`psql`) or a GUI tool like **pgAdmin**.
2.  Create a new database named `college`:
    ```sql
    CREATE DATABASE college;
    ```
3.  Import the schema and initial data from `PMK_COLLEGE.sql` located at the root of the project:
    ```bash
    psql -U postgres -d college -f PMK_COLLEGE.sql
    ```
4.  Configure database credentials in the backend:
    *   Open `University-Manage-main/server/db/db.js`
    *   Verify/update your database configuration credentials:
        ```javascript
        const pool = new Pool({
          user: 'postgres',     // Your PostgreSQL username
          host: 'localhost',
          database: 'college',  // Your database name
          password: 'student',  // Your PostgreSQL password
          port: 5432,
        });
        ```

---

### 2. Backend Installation & Start

1.  Navigate into the `server` directory:
    ```bash
    cd University-Manage-main/server
    ```
2.  Install dependencies:
    ```bash
    npm install
    ```
3.  Start the backend development server (runs on `http://localhost:5000`):
    ```bash
    npm run dev
    ```

---

### 3. Frontend Installation & Start

1.  Navigate into the parent/client directory:
    ```bash
    cd University-Manage-main
    ```
2.  Install client dependencies:
    ```bash
    npm install
    ```
3.  Launch the React application (runs on `http://localhost:5173`):
    ```bash
    npm run dev
    ```

---

## 🔒 License
This project is open-source and available for educational purposes. Feel free to use and adapt!
