const db = require('./db');

console.log('Hozzáadom az új járatokat...');

const insertRoute = db.prepare('INSERT INTO routes (routeNumber, type, description) VALUES (?, ?, ?)');

try {
  insertRoute.run('1', 'tram', 'Szeged Plaza - Szeged pályaudvar');
  insertRoute.run('3', 'tram', 'Tarján - Vadaspark');
  insertRoute.run('3F', 'tram', 'Tarján - Fonógyári út');
  insertRoute.run('4', 'tram', 'Tarján - Kecskés');
  
  insertRoute.run('5', 'trolley', 'Körtöltés utca - Újszeged, Gyermekkórház');
  insertRoute.run('9', 'trolley', 'Vértó - Lugas utca');
  insertRoute.run('10', 'trolley', 'Víztorony tér - Klinika');
  insertRoute.run('19', 'trolley', 'Makkosház - Tarján, Víztorony tér');

  insertRoute.run('20', 'bus', 'Petőfitelep, Fő tér - Vadkerti tér, buszforduló');
  insertRoute.run('21', 'bus', 'Új-Petőfitelep - Személypályaudvar');
  insertRoute.run('60', 'bus', 'Mars tér - Szőreg, malom');
  insertRoute.run('71', 'bus', 'Szőreg, malom - Mars tér');
  insertRoute.run('72A', 'bus', 'Mars tér - ELI-ALPS');
  insertRoute.run('74', 'bus', 'Gyálarét - Tápé, Csatár utca');
  
  console.log('Sikeresen hozzáadva 14 db új járat a szegedi menetrendből!');
} catch (err) {
  console.error('Hiba történt:', err);
}
