###### \## 8. Adatmodell (Entitások és Kapcsolatok)

###### 

###### A rendszer 5 fő entitást kezel. Az alábbiakban láthatóak a mezők, típusaik és a köztük lévő logikai összefüggések.

###### 

###### \### 8.1. Entitások leírása

###### 

###### \#### 1. User (Felhasználó)

###### A rendszerbe regisztrált utasok és adminok adatai.

###### \- `\_id`: ObjectId (egyedi azonosító)

###### \- `username`: String (felhasználónév)

###### \- `email`: String (egyedi e-mail cím)

###### \- `password`: String (bcrypt hash)

###### \- `role`: Enum ("user", "admin")

###### \- `favorites`: Array<ObjectId> (Ref: Route - kedvenc járatok azonosítói)

###### 

###### \#### 2. Route (Járat / Vonal)

###### Egy adott közlekedési vonal adatai (pl. 2-es villamos).

###### \- `\_id`: ObjectId

###### \- `routeNumber`: String (pl. "2", "19", "72A")

###### \- `type`: Enum ("tram", "trolley", "bus")

###### \- `description`: String (pl. "Európa liget - Nagyállomás")

###### \- `stops`: Array<ObjectId> (Ref: Stop - a megállók rendezett listája)

###### 

###### \#### 3. Stop (Megálló)

###### Egy fizikai megállóhely adatai.

###### \- `\_id`: ObjectId

###### \- `name`: String (pl. "Széchenyi tér")

###### \- `location`: Object { lat: Number, lng: Number } (GPS koordináták)

###### \- `isAccessible`: Boolean (akadálymentesített-e)

###### 

###### \#### 4. Schedule (Menetrendi bejegyzés)

###### Egy konkrét indítási időpont egy adott járathoz.

###### \- `\_id`: ObjectId

###### \- `routeId`: ObjectId (Ref: Route)

###### \- `departureTime`: String (pl. "14:25")

###### \- `dayType`: Enum ("workday", "weekend", "holiday")

###### 

###### \#### 5. Review (Visszajelzés)

###### A felhasználók által írt értékelések.

###### \- `\_id`: ObjectId

###### \- `userId`: ObjectId (Ref: User)

###### \- `routeId`: ObjectId (Ref: Route)

###### \- `rating`: Number (1-5 közötti egész szám)

###### \- `comment`: String (opcionális szöveges vélemény)

###### \- `createdAt`: Date (létrehozás időpontja)

###### 

###### \---

###### 

###### \### 8.2. Logikai kapcsolatok (ER-modell)

###### 

###### A rendszer az alábbi relációkra épül:

###### 

###### 1\. \*\*User – Review (1:N):\*\* Egy felhasználó több értékelést is írhat különböző járatokhoz, de egy konkrét értékelés pontosan egy felhasználóhoz tartozik.

###### &#x20;  

###### 2\. \*\*Route – Review (1:N):\*\* Egy járathoz (pl. 1-es villamos) számos utasvélemény tartozhat, de egy vélemény mindig csak egy konkrét járatra vonatkozik.

###### 

###### 3\. \*\*Route – Stop (N:M):\*\* Egy járat több megállón halad keresztül, és egy megállóban (pl. Mars tér) több különböző járat is megállhat. 

###### &#x20;  \*(Megvalósítás: A Route entitásban egy tömb tárolja a Stop ID-kat sorrendben.)\*

###### 

###### 4\. \*\*Route – Schedule (1:N):\*\* Egy járathoz számos indulási időpont tartozik a nap folyamán, de egy konkrét indulási időpont egy adott vonalhoz van rendelve.

###### 

###### 5\. \*\*User – Route (N:M) - Kedvencek:\*\* Egy felhasználó több járatot is megjelölhet kedvencnek, és egy járat több felhasználó kedvencei között is szerepelhet.

