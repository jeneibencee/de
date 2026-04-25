const express = require('express');
const cors = require('cors');
const db = require('./db');
require('./seed'); // Seed the DB on startup

const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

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
app.post('/api/routes', (req, res) => {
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
app.delete('/api/routes/:id', (req, res) => {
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
app.post('/api/reviews', (req, res) => {
  const { route_id, rating, comment, user_id } = req.body;
  try {
    const info = db.prepare('INSERT INTO reviews (user_id, route_id, rating, comment, createdAt) VALUES (?, ?, ?, ?, ?)').run(
      user_id || 1, route_id, rating, comment, new Date().toISOString()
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
