# 📚 Smart Academic System

A full-stack web application for students, teachers, and parents to manage academic information through role-based dashboards.

---

## 🗂️ Project Structure

```
smart-academic-system/
├── frontend/
│   ├── index.html               ← Login page
│   ├── student-dashboard.html   ← Student portal
│   ├── teacher-dashboard.html   ← Teacher portal
│   └── parent-dashboard.html    ← Parent portal
├── backend/
│   ├── server.js                ← Express REST API
│   └── package.json
├── database.sql                 ← MySQL schema + seed data
└── README.md
```

---

## ⚙️ Tech Stack

| Layer    | Technology                          |
|----------|-------------------------------------|
| Frontend | HTML5, CSS3, Vanilla JavaScript     |
| Backend  | Node.js, Express.js                 |
| Database | MySQL (mysql2 driver)               |
| API      | REST over HTTP, Fetch API on client |

---

## 🚀 Setup & Run

### Prerequisites
- Node.js (v16+)
- MySQL Server (v5.7 or v8+)

---

### Step 1 — Set up the Database

Open a MySQL terminal and run:

```bash
mysql -u root -p < database.sql
```

This creates the `smart_academic_db` database with tables and demo data.

---

### Step 2 — Configure Database Credentials

Open `backend/server.js` and update:

```js
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',       // ← your MySQL username
  password: '',       // ← your MySQL password
  database: 'smart_academic_db',
  port: 3306
});
```

---

### Step 3 — Install Backend Dependencies

```bash
cd backend
npm install
```

---

### Step 4 — Start the Backend Server

```bash
npm start
```

Server runs at: **http://localhost:3000**

---

### Step 5 — Open the Frontend

Open `frontend/index.html` directly in a browser, **or** visit:

```
http://localhost:3000/index.html
```

---

## 🔑 Demo Login Credentials

| Role    | Username  | Password |
|---------|-----------|----------|
| Student | student1  | pass123  |
| Student | student2  | pass123  |
| Student | student3  | pass123  |
| Teacher | teacher1  | pass123  |
| Teacher | teacher2  | pass123  |
| Parent  | parent1   | pass123  |
| Parent  | parent2   | pass123  |

---

## 📡 REST API Reference

| Method | Endpoint                   | Description                          |
|--------|----------------------------|--------------------------------------|
| POST   | `/api/login`               | Authenticate user, returns role      |
| GET    | `/api/student/:username`   | Get student profile by username      |
| GET    | `/api/students`            | Get all students (teacher use)       |
| GET    | `/api/marks/:username`     | Get all marks for a student          |
| POST   | `/api/marks`               | Insert or update a student's mark    |

### POST `/api/login`
```json
Request:  { "username": "student1", "password": "pass123" }
Response: { "success": true, "user": { "username": "student1", "role": "student" } }
```

### POST `/api/marks`
```json
Request:  { "username": "student1", "subject": "Mathematics", "mark": 88 }
Response: { "success": true, "message": "Mark saved successfully." }
```

---

## 🗄️ Database Schema

```sql
users    (id, username*, password, role)
students (id, username*, name, register_number*, course)
marks    (id, username, subject, mark)  -- UNIQUE on (username, subject)
```

`*` = UNIQUE constraint

---

## 🎭 Dashboard Features

### 🎓 Student Dashboard
- View personal profile (name, register number, course)
- See all subject marks in a table with grades and progress bars
- Summary stats: total subjects, average mark, highest mark

### 📋 Teacher Dashboard
- View all registered students
- Search students by name or username
- Enter new marks (username + subject + mark)
- Select a student to bulk-edit all their marks inline
- Marks are upserted (insert if new, update if exists)

### 👨‍👩‍👧 Parent Dashboard
- Search any student by username
- View child's profile information
- Full performance report with grades, progress bars, and remarks
- Summary stats: subjects, average, highest, lowest marks

---

## 🔒 Security Notes

> This project uses plain-text passwords for simplicity. For a production system, consider:
> - Password hashing with `bcrypt`
> - JWT/session-based authentication
> - HTTPS/TLS
> - Input validation & parameterised queries (already used here via `mysql2`)
