const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
const jwt = require('jsonwebtoken');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

const pool = new Pool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  port: process.env.DB_PORT,
});

// Login route
app.post('/api/login', async (req, res) => {
  const { email, password } = req.body;
  try {
    const result = await pool.query(
      'SELECT * FROM clients WHERE email = $1 AND password = $2',
      [email, password]
    );
    if (result.rows.length === 0) {
      return res.status(401).json({ message: 'Invalid credentials' });
    }
    const client = result.rows[0];
    const token = jwt.sign(
      { id: client.id, name: client.name },
      process.env.JWT_SECRET,
      { expiresIn: '1d' }
    );
    res.json({ token, name: client.name, id: client.id });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Campaigns route
app.get('/api/campaigns/:clientId', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT * FROM campaigns WHERE client_id = $1 ORDER BY created_at',
      [req.params.clientId]
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Leads route
app.get('/api/leads/:clientId', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT * FROM leads WHERE client_id = $1 ORDER BY created_at',
      [req.params.clientId]
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Content route
app.get('/api/content/:clientId', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT * FROM content_published WHERE client_id = $1 ORDER BY created_at',
      [req.params.clientId]
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Summary stats route
app.get('/api/summary/:clientId', async (req, res) => {
  try {
    const campaigns = await pool.query(
      'SELECT COUNT(*) FROM campaigns WHERE client_id = $1',
      [req.params.clientId]
    );
    const leads = await pool.query(
      'SELECT SUM(count) FROM leads WHERE client_id = $1',
      [req.params.clientId]
    );
    const content = await pool.query(
      'SELECT COUNT(*) FROM content_published WHERE client_id = $1',
      [req.params.clientId]
    );
    res.json({
      campaigns: campaigns.rows[0].count,
      leads: leads.rows[0].sum,
      content: content.rows[0].count,
    });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.listen(process.env.PORT, () => {
  console.log(`Server running on port ${process.env.PORT}`);
});