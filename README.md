# Socket Hívás Alkalmazás

Ez a projekt egy Flutter alapú alkalmazás, amely integrálja a Socket.io-t telefonhívások kezdeményezésére. Az alkalmazás képes csatlakozni egy Node.js backendhez, fogadni parancsokat, és hívásokat indítani a megadott telefonszámokra.

## Funkciók

- Telefontárcsázás: A felhasználók közvetlenül az alkalmazásból indíthatnak hívásokat a beérkezett parancsok alapján.
- Socket.io Integráció: Az alkalmazás képes csatlakozni a Socket.io backendhez, és folyamatosan figyeli a beérkező parancsokat.
- Megjelenítés: Az aktuális csatlakozási státusz és a beérkezett parancsok kiírásra kerülnek az alkalmazás felületén.

## Telepítés

1. Klónozd a repót vagy másold a fájlokat a saját gépedre.
2. Nyisd meg a terminált és navigálj a projekt mappájába.
3. Futtasd a következő parancsot a szükséges csomagok telepítéséhez:

   ```bash
   flutter pub get
   ```

4. A `android/app/src/main/AndroidManifest.xml` fájlban add hozzá a szükséges engedélyt a telefonhívásokhoz:

   ```xml
   <uses-permission android:name="android.permission.CALL_PHONE"/>
   ```

## Használat

### Elindítás

A projekt elindításához futtasd a következő parancsot:

```bash
flutter run
```

### API Végpontok

- Az alkalmazás a Socket.io-n keresztül várja a parancsokat a backendtől.
- A parancsnak a következő formátumban kell lennie:

```json
{
  "command": "call",
  "data": {
    "phone": "+3620..."
  }
}
```

Ha a `command` értéke `call`, az alkalmazás automatikusan tárcsázza a megadott telefonszámot.

## Fejlesztő

- Antal Viktor

## License

MIT License