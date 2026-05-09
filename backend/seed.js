const db = require('./db');

const seedDB = () => {
  // Check if data already exists
  const checkRoutes = db.prepare('SELECT COUNT(*) as count FROM routes').get();
  if (checkRoutes.count > 0) {
    console.log('Database already seeded.');
    return;
  }

  console.log('Seeding database...');
  
  // Insert Users
  const bcrypt = require('bcryptjs');
  const insertUser = db.prepare('INSERT INTO users (username, email, password, role) VALUES (?, ?, ?, ?)');
  insertUser.run('admin', 'admin@szemenet.hu', bcrypt.hashSync('admin123', 10), 'admin');
  insertUser.run('utas1', 'utas@test.com', bcrypt.hashSync('utas123', 10), 'user');

  // Insert Routes
  const insertRoute = db.prepare('INSERT INTO routes (routeNumber, type, description) VALUES (?, ?, ?)');
  const route1Info = insertRoute.run('2', 'tram', 'Európa liget - Szeged pályaudvar');
  const route2Info = insertRoute.run('72', 'bus', 'Mars tér - Erdélyi tér');
  
  // Insert Stops
  const insertStop = db.prepare('INSERT INTO stops (name, lat, lng, isAccessible) VALUES (?, ?, ?, ?)');
  const stop1 = insertStop.run('Európa liget', 46.273, 20.136, 1);
  const stop2 = insertStop.run('Széchenyi tér', 46.253, 20.148, 1);
  const stop3 = insertStop.run('Szeged pályaudvar', 46.241, 20.143, 0);

  // Link Route Stops
  const insertRouteStop = db.prepare('INSERT INTO route_stops (route_id, stop_id, stop_order) VALUES (?, ?, ?)');
  insertRouteStop.run(route1Info.lastInsertRowid, stop1.lastInsertRowid, 1);
  insertRouteStop.run(route1Info.lastInsertRowid, stop2.lastInsertRowid, 2);
  insertRouteStop.run(route1Info.lastInsertRowid, stop3.lastInsertRowid, 3);

  // Insert Schedules
  const insertSchedule = db.prepare('INSERT INTO schedules (route_id, departureTime, dayType) VALUES (?, ?, ?)');
  insertSchedule.run(route1Info.lastInsertRowid, '08:00', 'workday');
  insertSchedule.run(route1Info.lastInsertRowid, '08:15', 'workday');
  insertSchedule.run(route1Info.lastInsertRowid, '08:30', 'workday');

  // Insert Reviews
  const insertReview = db.prepare('INSERT INTO reviews (user_id, route_id, rating, comment, createdAt) VALUES (?, ?, ?, ?, ?)');
  insertReview.run(2, route1Info.lastInsertRowid, 5, 'Kiváló és pontos!', new Date().toISOString());

  console.log('Seeding completed.');
};

seedDB();
module.exports = seedDB;
