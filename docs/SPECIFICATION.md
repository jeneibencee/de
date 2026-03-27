# Szegedi Menetrendek (SzeMenet)

**Mobil/Web alkalmazás specifikáció**
**Programrendszerek fejlesztése gyakorlat**
**Flutter & Express.js – Demonstrációs projekt**
**2026. tavasz**

---

## 1. Bevezetés

A Szegedi Menetrendek egy modern tömegközlekedési információs alkalmazás, amely a szegedi közösségi közlekedés (villamos, trolibusz, autóbusz) vonalait, megállóit és menetrendjeit rendszerezi. A projekt célja a tanult technológiák demonstrálása egy mobil-fókuszú, teljes értékű CRUD rendszeren keresztül.

A rendszer két szerepkört különböztet meg: adminisztrátor (diszpécser) és felhasználó (utas). Az admin előre regisztrálva van, a felhasználók pedig a regisztrációs felületen keresztül hozhatnak létre fiókot.

### 1.1. Technológiai stack

- **MongoDB** – NoSQL adatbázis a járatadatokhoz és visszajelzésekhez
- **Express.js** – RESTful API szerver oldali keretrendszer
- **Flutter (v3.x)** – Kliens oldali keretrendszer (Dart nyelven)
- **Node.js (v24)** – Szerver oldali futási környezet

---

## 2. Szerepkörök

### 2.1. Adminisztrátor (Diszpécser)

Az admin előre regisztrált fiókkal rendelkezik (seed adat). Jogosultságai:

- Járműtípusok (kategóriák) kezelése (villamos, troli, busz)
- Járatok (vonalak) létrehozása, útvonalak és megállók módosítása
- Menetrendi adatok feltöltése és törlése

### 2.2. Felhasználó (Utas)

A felhasználó a regisztrációs felületen keresztül hozhat létre fiókot. Jogosultságai:

- Járatok és megállók böngészése, keresése
- Kedvenc járatok listázása
- Értékelés és szöveges visszajelzés írása járatokhoz (pl. késés, tisztaság)
- Saját visszajelzéseinek módosítása és törlése

---

## 3. Funkcionális követelmények

1. A felhasználó regisztrálhat az alkalmazásba felhasználónév, e-mail és jelszó megadásával.
2. A felhasználó bejelentkezhet, sikeres hitelesítés után JWT tokent kap, amelyet a Flutter kliens tárol (Secure Storage).
3. Az admin járattípusokat (pl. Villamos, Trolibusz, Autóbusz) hozhat létre, módosíthat és törölhet.
4. Az admin járatokat hozhat létre (pl. "2-es villamos"), hozzárendelve a megállók listáját és az indulási időket.
5. A bejelentkezett felhasználó értékelést (1–5 csillag) és kommentet fűzhet egy járathoz.
6. A felhasználó módosíthatja és törölheti a saját beküldett értékeléseit.
7. Az alkalmazás vendég módban (bejelentkezés nélkül) is használható keresésre és menetrend böngészésre.
8. A járat részletei oldalon megjelennek a megállók sorrendben és a következő indulási időpontok.
9. Az adatbázis demo adatokat tartalmaz (legalább 3 járműtípus, 5 fontos szegedi járat megállókkal).

---

## 4. Nem-funkcionális követelmények

1. A jelszavak tárolása a szerveren bcrypt hash-sel történik.
2. JWT alapú autentikáció minden védett végponton (Bearer token).
3. Role-based hozzáférés-vezérlés (admin/user) a backend middleware szintjén.
4. A Flutter kliens HTTP klienssel (Dio vagy Http csomag) kommunikál a szerverrel.
5. Hibakezelés: Validációs hibaüzenetek megjelenítése a felhasználói felületen (Snackbars/Dialogs).
6. Modern, Material Design 3 alapú reszponzív felület, amely mobilon és weben is konzisztens.

---

## 5. Kliens oldali nézetek (Flutter Screens)

A Flutter alkalmazás az alábbi fő nézeteket tartalmazza:

### 5.1. Nyilvános nézetek

- **Home Screen** – Járatok listája kategória szűrővel (TabView)
- **Route Details Screen** – Megállólista és menetrendi adatok
- **Login Screen** – Bejelentkezési űrlap
- **Register Screen** – Regisztrációs űrlap

### 5.2. Bejelentkezett felhasználói nézetek

- **Review Dialog/Screen** – Értékelés leadása és szerkesztése
- **Favorites Screen** – A felhasználó által megjelölt kedvenc járatok listája

### 5.3. Admin nézetek

- **Admin Dashboard** – Statisztikák és gyorselérés a kezelőfelületekhez
- **Line Management** – Járatok és megállók szerkesztése (Form-ok)
- **Review Moderator** – Beérkezett visszajelzések listázása és törlési opció

---

## 6. Telepítés és futtatás

A rendszer komponensei fejlesztői környezetben az alábbiak szerint futtathatók:

- **Szerver:** Node.js (v24), MongoDB (lokális vagy Atlas)
- **Kliens:** Flutter SDK (v3.x), Android Studio / VS Code
- **Futtatás:** `flutter run -d chrome` vagy mobil emulátoron

---

## 7. Mappaszerkezet

A projekt elvárt struktúrája:

| Mappa / Fájl | Leírás |
|---|---|
| `/backend` | Express.js REST API forráskód (Node.js) |
| `/frontend` | Flutter projekt forráskódja (lib, assets) |
| `/docs` | Részletes dokumentáció és specifikáció |
| `/prompts` | Fejlesztés során használt AI promptok |
| `README.md` | Beállítási és indítási útmutató |