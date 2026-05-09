# AI Prompt Napló

## Fejlesztési Ív és Projekt Áttekintés
A projekt célja egy szegedi tömegközlekedési menetrend alkalmazás elkészítése volt (Flutter + Express.js + SQLite). A fejlesztés során az AI asszisztenst végig "páros programozóként" használtam: kezdetben a specifikáció és az adatmodell megtervezéséhez kértem segítséget, majd a Flutter alapok és a backend felállításához, végül a bonyolultabb autentikációs, jogosultságkezelési és tesztelési feladatok megoldásához.

---

## 10 Jelentős Prompt és AI Válasz

### 1. Projekt inicializálása és tervezése
**Prompt:** "Szeretnék készíteni egy szegedi tömegközlekedési menetrend appot Flutterrel. Mik legyenek az alap entitások az adatbázisban, ha útvonalakat, megállókat, és értékeléseket szeretnék tárolni?"
**AI Válasz:** Az AI felvázolt egy korrekt relációs modellt 5 fő táblával: `Users`, `Routes`, `Stops`, `Route_Stops` (kapcsoló tábla) és `Reviews`. Emellett javasolta a Riverpod használatát állapotkezelésre a skálázhatóság érdekében.

### 2. Flutter UI és Tab navigáció beállítása
**Prompt:** "Készíts egy 4 tabos navigációt a Flutter alkalmazáshoz (Kezdőlap, Keresés, Kedvencek, Beállítások). Kérlek, használd a `NavigationBar` komponenst."
**AI Válasz:** Készített egy `MainNavigationScreen` komponenst egy `StatefulWidget` alapú `IndexedStack` megoldással és az új Material 3 `NavigationBar` elemmel, amivel zökkenőmentes lett a fülváltás.

### 3. Backend alapok és SQLite integráció
**Prompt:** "Írj egy egyszerű Express backendet `node:sqlite` használatával, ami biztosít egy `/api/routes` végpontot a járatok lekérdezéséhez."
**AI Válasz:** Az AI legenerálta a `server.js` és `db.js` fájlokat, inicializálta a SQLite adatbázist, felvette a táblákat és a seeder (mock) adatokat, majd megírta a GET végpontot.

### 4. Riverpod State Management bevezetése
**Prompt:** "A járatok listáját szeretném aszinkron módon letölteni a backendről és megjeleníteni a `HomeScreen`-en. Hogyan csináljam Riverpod `FutureProvider` segítségével?"
**AI Válasz:** Megírta az `api_service.dart` fájlt a Dio HTTP csomaggal, és létrehozott egy `routesProvider`-t. A UI részhez egy `ConsumerWidget`-et generált `.when(data: ..., loading: ..., error: ...)` hibakezeléssel.

### 5. Keresés és szűrés implementálása
**Prompt:** "A `SearchScreen`-en szeretnék egy keresőmezőt és járat típus alapján (villamos, busz) szűrni. Kérlek írj ehhez egy lokális állapotkezelést Riverpod `StateNotifier`-rel."
**AI Válasz:** Létrehozott egy `RouteFilterNotifier`-t és egy kombinált providert, ami összekötötte a keresési kifejezést a backendről letöltött járatok listájával.

### 6. Autentikáció bevezetése (Backend)
**Prompt:** "A backendet szeretném biztonságossá tenni. Adj hozzá JWT alapú bejelentkezést és regisztrációt, a jelszavakat hasheld `bcryptjs` segítségével."
**AI Válasz:** Hozzáadta az `auth/login` és `auth/register` végpontokat, valamint egy `authenticateToken` middleware-t a védett útvonalakhoz.

### 7. SharedPreferences és Session kezelés
**Prompt:** "Hogyan tudom elmenteni a kapott JWT tokent a Flutter appban úgy, hogy újraindításkor ne kelljen bejelentkezni?"
**AI Válasz:** Az AI integrálta a `shared_preferences` csomagot, és javasolt egy `AuthNotifier`-t, ami inicializáláskor megpróbálja beolvasni a tokent és ellenőrzi a lejáratot a `jwt_decoder` segítségével.

### 8. Védett útvonalak (Navigation Guard)
**Prompt:** "Szeretném, ha a Kedvencek tabra kattintva a felhasználó egyből a `LoginScreen`-re kerülne, ha nincs bejelentkezve, anélkül, hogy a tab tartalma egyáltalán megvillanna."
**AI Válasz:** A `MainNavigationScreen` `onDestinationSelected` eseményébe betett egy explicit ellenőrzést: ha a cél tab védett és a token hiányzik, azonnal `Navigator.push()`-t hív a LoginScreen-re.

### 9. Admin jogosultságok ellenőrzése a UI-on
**Prompt:** "Az `AdminRoutesScreen`-t is védeni kell (Route Guard). Csak 'admin' role-lal rendelkező user nyithassa meg, különben dobja vissza a LoginScreen-re."
**AI Válasz:** Az AI a widget `build` metódusába rakta a jogosultság-ellenőrzést, ami `WidgetsBinding.instance.addPostFrameCallback` segítségével biztonságosan végrehajtja az átirányítást.

### 10. E2E Integrációs teszt írása
**Prompt:** "Írj egy E2E integrációs tesztet az `app_test.dart`-ba, ami elindítja az appot, átvált a beállítások fülre és rákattint a Bejelentkezés gombra."
**AI Válasz:** Legenerált egy `IntegrationTestWidgetsFlutterBinding` alapú tesztet, ami a `tester.tap` és `tester.pumpAndSettle` segítségével végigmegy a UI folyamatokon.

---

## Döntéshozatal (5 dokumentált döntés)

1. **Döntés (Módosítás - State Management):** 
   Az AI az 5. lépésben `StateNotifier`-t javasolt a Riverpod állapotok kezelésére.
   *Indoklás:* Bár a kód működött, módosítottam az implementációt, és a frissített `Notifier` alaposztályra tértem át, mert a Flutter Riverpod 3.x verziójával kompatibilisebb és jövőtállóbb megoldás, amihez át kellett írnom a kód néhány sorát.
   
2. **Döntés (Elutasítás - JWT Lejárat):** 
   A 6. lépésben az AI a `jwt.sign` metódus generálásakor nem adott meg lejárati időt (expiresIn paraméter).
   *Indoklás:* Ezt a biztonsági rést elutasítottam, és módosítottam az implementációt, hogy kötelezően 7 napos lejáratot kapjanak a tokenek (`{ expiresIn: '7d' }`), minimalizálva a lopott tokenekkel való visszaélést.

3. **Döntés (Elfogadás - Navigation Guard):** 
   A 8. lépésben az AI a Material 3 `NavigationBar` `onDestinationSelected` callbackjében valósította meg az átirányítást, ahelyett, hogy magába a Tab Widgetbe tette volna a logikát.
   *Indoklás:* Elfogadtam a megoldást, mert ez sokkal tisztább, nem szennyezi a widget fát felesleges visszafelé navigációkkal és azonnali UX visszajelzést ad a felhasználónak.

4. **Döntés (Módosítás - Teszt szelektorok):** 
   A 10. lépésben az E2E tesztnél az AI a `find.byIcon(Icons.settings)` szelektort használta. A teszt futtatáskor "Found multiple widgets" hibával elbukott.
   *Indoklás:* Mivel a NavigationBar kiválasztott és sima állapotban is tarthatja az ikont a fában, módosítottam a tesztet, hogy a `find.byIcon(Icons.settings).first` hívást használja, ami stabilizálta a tesztet.

5. **Döntés (Elfogadás - Route Guard Callback):** 
   Az `AdminRoutesScreen` megírásakor az AI `addPostFrameCallback`-et javasolt az oldal betöltődés közbeni átirányításhoz.
   *Indoklás:* Elfogadtam a kódot, mert a Flutter life-cycle miatt a build fázisban végrehajtott navigáció (pushReplacement) crash-hez vezet. A callback megvárja a frame kirajzolását, ami a best practice.

---

## Kritikai szemlélet (Amikor az AI tévedett)

1. **A jelszó hashelésének rossz sorrendje (Backend):**
   A backend auth megtervezésekor az AI egy olyan regisztrációs kódot írt, ahol a kérésben beérkező plaintext jelszót próbálta elmenteni az SQL lekérdezésben (`INSERT INTO`), és csak utána számolta ki a hash-t a JSON válasz visszaküldéséhez. 
   *Fejlesztési hatás:* Észrevettem a hibát, és jeleztem felé, hogy a DB-be már a hashelt verziónak kell kerülnie. Az AI elismerte a hibát, és átrendezte a kódsorokat, ami kritikus volt az alkalmazás adatvédelme szempontjából.

2. **Értékelések lekérdezési útvonala (Frontend & API hívás):**
   Amikor a `route_details_screen.dart`-on meg akartam jeleníteni a járat értékeléseit, az AI a Flutter Dio API hívását így írta meg: `_dio.get('/reviews/${routeId}')`. Ezzel szemben a backend kódja úgy volt megírva, hogy query paraméterként várta az adatot: `app.get('/api/reviews', req.query.routeId)`. 
   *Fejlesztési hatás:* A kérések 404-es hibát dobtak a felületen. Miután elemeztem a backend hálózati forgalmát, rájöttem a szerkezeti eltérésre, és az AI-t utasítva kicseréltük az API kérést `_dio.get('/reviews', queryParameters: {'routeId': routeId})` formátumra, helyreállítva ezzel a kommunikációt.
