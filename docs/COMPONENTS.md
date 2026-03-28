# 9. Architektúra és Navigáció

Az alkalmazás modern Flutter architektúrát követ, ahol a UI komponensek elkülönített fájlokban (`lib/widgets/`) találhatók, a stílusokat pedig egy központi Design Token rendszer irányítja.

---

## 9.1. Navigációs struktúra (Tab-based)

A fő navigációt az `IndexedStack` és `NavigationBar` kombinációja látja el a `MainNavigationScreen` keretében. Ez biztosítja az állapotmegőrzést a váltások között és az intuitív felhasználói élményt.

1. **Main Navigation (Főoldal)**:
    - **Home (Kezdőlap)**: Legfontosabb információk és kedvencek.
    - **Search (Keresés)**: Globális járatkereső és kategória szűrő.
    - **Favorites (Kedvencek)**: Dedikált lista a megjelölt járatokhoz.
    - **Settings (Beállítások)**: Alkalmazás konfiguráció.

2. **Stack-alapú mélynavigáció**:
    - Bármely listaelemre kattintva a `Navigator.push` segítségével nyílik meg a **Route Details Screen**.
    - A visszalépést a rendszer szintű "vissza" gomb vagy az AppBar dedikált gombja biztosítja (`Navigator.pop`).

3. **Hibakezelés**:
    - Ismeretlen útvonalak esetén a `MaterialApp.onUnknownRoute` egy egyedi hibaoldalt jelenít meg.

---

## 9.2. Kliens oldali útvonalak

| Képernyő (Widget) | Navigáció típusa | Hozzáférés |
|---|---|---|
| `MainNavigationScreen` | Root (Tabs) | Nyilvános |
| `HomeScreen` | Tab 0 | Nyilvános |
| `SearchScreen` | Tab 1 | Nyilvános |
| `FavoritesScreen` | Tab 2 | Regisztrált |
| `SettingsScreen` | Tab 3 | Nyilvános |
| `RouteDetailsScreen` | Push (Stack) | Nyilvános |

---

# 10. Design System & Tokenek

Az alkalmazás vizuális konzisztenciáját a `lib/theme/design_tokens.dart` fájlban definiált `AppTokens` osztály biztosítja.

## 10.1. Token típusok
- **Színek**: Elsődleges kék, másodlagos árnyalatok, státusz színek (hiba, siker).
- **Térközök**: `spacingXS` (4px) - `spacingXXL` (48px) skála.
- **Tipográfia**: Standardizált méretek a `display`, `headline`, `title` és `body` stílusokhoz.
- **Formák**: `radiusS` (4px) - `radiusXXL` (24px) borderradius értékek.

## 10.2. Újrafelhasználható Komponensek
Legalább 6 önálló komponens biztosítja a moduláris felépítést:
1. `RouteCard`: Járatmegjelenítő kártya listákhoz.
2. `FavoriteButton`: Akadálymentes kedvenc-toggle gomb.
3. `StopItem`: Timeline-alapú megálló megjelenítő.
4. `CategoryChip`: Választható szűrőelem ikonnal.
5. `ActionButton`: Egységesített, touch-barát (56px magas) akció gomb.
6. `AppSectionHeader`: Szemantikus címsor szekciókhoz.

---

# 11. Akadálymentesség (Accessibility)

Az alkalmazás kiemelt figyelmet fordít az akadálymentes használatra:
- **Semantics**: Interaktív elemeknél egyedi címkék és állapotjelzések (pl. `isToggled`, `button: true`).
- **Heading Hierarchy**: A képernyők logikus címsor-hierarchiát követnek (`headlineMedium` -> `titleLarge` -> `body`).
- **Touch Targets**: Minden kattintható felület garantáltan legalább 44x44px méretű (fő gombok 56px).
- **Contrast**: A színpaletta megfelel a WCAG 2.1 AA szintű kontraszt elvárásainak.
