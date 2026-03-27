\## 9. Architektúra és Navigáció



A Flutter keretrendszer "Minden egy Widget" elvére építve az alkalmazás egy fa struktúrájú komponens-hierarchiát követ, a navigációt pedig egy központosított útvonal-kezelő (Router) irányítja.



\---



\### 9.1. Navigációs gráf (Navigation Graph)



A navigáció logikai folyamata a felhasználói interakciók alapján:



1\. \*\*Indítás (Splash) ➔ Auth Check\*\*

&#x20;  - Ha nincs token: ➔ \*\*Login Screen\*\* ➔ \*\*Register Screen\*\* (opcionális).

&#x20;  - Ha van érvényes token: ➔ \*\*Main Navigation (Home)\*\*.



2\. \*\*Home Screen Interakciók:\*\*

&#x20;  - Kattintás egy járatra (RouteCard) ➔ \*\*Route Details Screen\*\* (Push).

&#x20;  - Kattintás a "Csillagozásra" ➔ Adatbázis frissítés (nincs váltás).



3\. \*\*Route Details Screen Interakciók:\*\*

&#x20;  - Kattintás a "Vélemények" gombra ➔ \*\*Review Screen\*\* (Push).

&#x20;  - Kattintás a "Vissza" gombra ➔ \*\*Home Screen\*\* (Pop).



4\. \*\*Review Screen Interakciók:\*\*

&#x20;  - "Új értékelés" gomb ➔ \*\*Review Modal/Form\*\* (Overlay).

&#x20;  - Mentés/Törlés után ➔ Marad a Review Screen-en (frissítve).



5\. \*\*Admin Flow (Csak Admin szerepkörrel):\*\*

&#x20;  - Profile View ➔ \*\*Admin Dashboard\*\* (Push).

&#x20;  - Admin Dashboard ➔ \*\*Route/Stop Editor\*\* (Push).

&#x20;  - Szerkesztés után ➔ \*\*Admin Dashboard\*\* (Pop).



\---



\### 9.2. Navigációs útvonalak (Named Routes)



A Flutter `MaterialApp` routerében definiált elérési utak:



| Útvonal neve | Képernyő (Widget) | Hozzáférés |

|---|---|---|

| `/` | `SplashScreen` | Nyilvános |

| `/login` | `LoginScreen` | Nyilvános |

| `/home` | `MainNavigation` | Regisztrált |

| `/route\_details` | `RouteDetailScreen` | Nyilvános/Regisztrált |

| `/reviews` | `ReviewScreen` | Regisztrált |

| `/admin` | `AdminDashboard` | Csak Admin |

