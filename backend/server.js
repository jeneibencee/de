const express = require('express');
const cors = require('cors');
const db = require('./db');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
require('./seed'); // Seed the DB on startup

const JWT_SECRET = 'szemenet_secret_key_123';


const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// Auth POST (Register)
app.post('/api/auth/register', (req, res) => {
  const { username, email, password } = req.body;
  if (!username || !email || !password || password.length < 6) {
    return res.status(400).json({ error: 'Hibás adatok. A jelszónak min. 6 karakternek kell lennie.' });
  }
  
  try {
    const checkEmail = db.prepare('SELECT * FROM users WHERE email = ?').get(email);
    if (checkEmail) return res.status(400).json({ error: 'Az email cím már foglalt.' });
    
    const hashedPassword = bcrypt.hashSync(password, 10);
    const info = db.prepare('INSERT INTO users (username, email, password, role) VALUES (?, ?, ?, ?)').run(username, email, hashedPassword, 'user');
    
    res.status(201).json({ id: info.lastInsertRowid, username, email, role: 'user' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Auth POST (Login)
app.post('/api/auth/login', (req, res) => {
  const { email, password } = req.body;
  try {
    const user = db.prepare('SELECT * FROM users WHERE email = ?').get(email);
    if (!user) return res.status(400).json({ error: 'Hibás email vagy jelszó.' });
    
    const validPassword = bcrypt.compareSync(password, user.password);
    if (!validPassword) return res.status(400).json({ error: 'Hibás email vagy jelszó.' });
    
    const token = jwt.sign({ id: user.id, username: user.username, email: user.email, role: user.role }, JWT_SECRET, { expiresIn: '7d' });
    res.json({ token, user: { id: user.id, username: user.username, email: user.email, role: user.role } });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Middleware
const authenticateToken = (req, res, next) => {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];
  if (!token) return res.sendStatus(401);

  jwt.verify(token, JWT_SECRET, (err, user) => {
    if (err) return res.sendStatus(403);
    req.user = user;
    next();
  });
};

const requireAdmin = (req, res, next) => {
  if (req.user && req.user.role === 'admin') {
    next();
  } else {
    res.sendStatus(403);
  }
};

// Routes GET
app.get('/api/routes', (req, res) => {
  const routes = db.prepare('SELECT * FROM routes').all();
  // Attach stops for each route just to simulate NoSQL document behavior simply
  for (const r of routes) {
      const stops = db.prepare(`
          SELECT s.*, rs.stop_order 
          FROM stops s 
          JOIN route_stops rs ON s.id = rs.stop_id 
          WHERE rs.route_id = ? ORDER BY rs.stop_order
      `).all(r.id);
      r.stops = stops;
  }
  res.json(routes);
});

// Route POST
app.post('/api/routes', authenticateToken, requireAdmin, (req, res) => {
  const { routeNumber, type, description } = req.body;
  try {
    const info = db.prepare('INSERT INTO routes (routeNumber, type, description) VALUES (?, ?, ?)').run(routeNumber, type, description);
    const newRoute = db.prepare('SELECT * FROM routes WHERE id = ?').get(info.lastInsertRowid);
    newRoute.stops = [];
    res.status(201).json(newRoute);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Route DELETE
app.delete('/api/routes/:id', authenticateToken, requireAdmin, (req, res) => {
  db.prepare('DELETE FROM routes WHERE id = ?').run(req.params.id);
  res.status(204).send();
});

// Reviews GET (by route)
app.get('/api/reviews', (req, res) => {
  const routeId = req.query.routeId;
  let reviews;
  if (routeId) {
    reviews = db.prepare('SELECT * FROM reviews WHERE route_id = ? ORDER BY id DESC').all(routeId);
  } else {
    reviews = db.prepare('SELECT * FROM reviews ORDER BY id DESC').all();
  }
  res.json(reviews);
});

// Review POST
app.post('/api/reviews', authenticateToken, (req, res) => {
  const { route_id, rating, comment } = req.body;
  try {
    const info = db.prepare('INSERT INTO reviews (user_id, route_id, rating, comment, createdAt) VALUES (?, ?, ?, ?, ?)').run(
      req.user.id, route_id, rating, comment, new Date().toISOString()
    );
    const newReview = db.prepare('SELECT * FROM reviews WHERE id = ?').get(info.lastInsertRowid);
    res.status(201).json(newReview);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Review PUT
app.put('/api/reviews/:id', (req, res) => {
  const { rating, comment } = req.body;
  try {
    db.prepare('UPDATE reviews SET rating = ?, comment = ? WHERE id = ?').run(rating, comment, req.params.id);
    const updatedReview = db.prepare('SELECT * FROM reviews WHERE id = ?').get(req.params.id);
    res.json(updatedReview);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Review DELETE
app.delete('/api/reviews/:id', (req, res) => {
  db.prepare('DELETE FROM reviews WHERE id = ?').run(req.params.id);
  res.status(204).send();
});

app.listen(port, "0.0.0.0", () => {
  console.log(`SzeMenet backend listening on port ${port}`);
});
