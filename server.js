const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');
const bodyParser = require('body-parser');

const app = express();
const PORT = 3000;

// ─── Middleware ──────────────────────────────────────────────────────────────
app.use(cors());
app.use(bodyParser.json());
app.use(express.static('../frontend'));

// ─── MySQL Connection ─────────────────────────────────────────────────────────
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',         // ← Change to your MySQL username
  password: 'Surya@8055',         // ← Change to your MySQL password
  database: 'smart_academic_db',
  port: 3306
});

db.connect((err) => {
  if (err) {
    console.error('❌  MySQL connection failed:', err.message);
    console.log('   Make sure MySQL is running and credentials are correct in server.js');
    process.exit(1);
  }
  console.log('✅  Connected to MySQL database: smart_academic_db');
});

// ─── API: Login ───────────────────────────────────────────────────────────────
app.post('/api/login', (req, res) => {
  const { username, password } = req.body;
  if (!username || !password) {
    return res.status(400).json({ success: false, message: 'Username and password required.' });
  }

  const sql = 'SELECT * FROM users WHERE username = ? AND password = ?';
  db.query(sql, [username, password], (err, results) => {
    if (err) return res.status(500).json({ success: false, message: 'Database error.' });
    if (results.length === 0) {
      return res.json({ success: false, message: 'Invalid username or password.' });
    }
    const user = results[0];
    res.json({
      success: true,
      user: { username: user.username, role: user.role }
    });
  });
});

// ─── API: Get Student Profile ─────────────────────────────────────────────────
app.get('/api/student/:username', (req, res) => {
  const { username } = req.params;
  db.query('SELECT * FROM students WHERE username = ?', [username], (err, results) => {
    if (err) return res.status(500).json({ success: false, message: 'Database error.' });
    if (results.length === 0) return res.json({ success: false, message: 'Student not found.' });
    res.json({ success: true, student: results[0] });
  });
});

// ─── API: Get All Students (for teacher) ─────────────────────────────────────
app.get('/api/students', (req, res) => {
  db.query('SELECT * FROM students ORDER BY name', (err, results) => {
    if (err) return res.status(500).json({ success: false, message: 'Database error.' });
    res.json({ success: true, students: results });
  });
});

// ─── API: Get Marks for a Student ─────────────────────────────────────────────
app.get('/api/marks/:username', (req, res) => {
  const { username } = req.params;
  db.query('SELECT * FROM marks WHERE username = ? ORDER BY subject', [username], (err, results) => {
    if (err) return res.status(500).json({ success: false, message: 'Database error.' });
    res.json({ success: true, marks: results });
  });
});

// ─── API: Insert / Update Mark ────────────────────────────────────────────────
app.post('/api/marks', (req, res) => {
  const { username, subject, mark } = req.body;
  if (!username || !subject || mark === undefined) {
    return res.status(400).json({ success: false, message: 'username, subject, and mark are required.' });
  }
  if (mark < 0 || mark > 100) {
    return res.status(400).json({ success: false, message: 'Mark must be between 0 and 100.' });
  }

  // Upsert: insert or update if exists
  const sql = `
    INSERT INTO marks (username, subject, mark)
    VALUES (?, ?, ?)
    ON DUPLICATE KEY UPDATE mark = VALUES(mark)
  `;
  db.query(sql, [username, subject, mark], (err, result) => {
    if (err) return res.status(500).json({ success: false, message: 'Database error: ' + err.message });
    res.json({ success: true, message: 'Mark saved successfully.' });
  });
});

// ─── Start Server ─────────────────────────────────────────────────────────────
app.listen(PORT, () => {
  console.log(`🚀  Smart Academic System backend running at http://localhost:${PORT}`);
  console.log(`📄  Frontend served from: http://localhost:${PORT}/index.html`);
});
