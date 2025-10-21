const express = require('express');
const mysql = require('mysql2');
const app = express();

// TAMBAHKAN INI - CORS Middleware
app.use((req, res, next) => {
    res.header('Access-Control-Allow-Origin', '*');
    res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE');
    res.header('Access-Control-Allow-Headers', 'Content-Type');
    next();
});

// Atau gunakan package cors (install dulu: npm install cors)
// const cors = require('cors');
// app.use(cors());

const db = mysql.createConnection({
    host: 'localhost',
    user: 'msob', // sesuaikan
    password: '123', // sesuaikan
    database: 'mylab' // sesuaikan
});

db.connect((err) => {
    if (err) {
        console.error('Error connecting to database:', err);
        return;
    }
    console.log('Terhubung ke database MySQL');
});

app.get('/api/devices', (req, res) => {
    const query = 'SELECT * FROM kwh ORDER BY created_at DESC';
    db.query(query, (err, results) => {
        if (err) {
            res.status(500).json({ error: err.message });
            return;
        }
        res.json(results);
    });
});

app.listen(3000, () => {
    console.log('API aktif di http://localhost:3000');
});