# ☀️🍺 Los 53 de Alejandro Morales — Invitación Web en Flutter

Invitación web súper dinámica y animada hecha en **Flutter Web**, preparada para desplegar en **Vercel** y guardar **confirmaciones de asistencia (RSVP)** y **comentarios/saludos** en **Firebase Cloud Firestore**.

## ✨ Qué incluye

- **Brindis de verano**: animación liviana con cervezas y una invitación a refrescarse.
- **Diseño liviano para celulares**: se quitaron los efectos continuos de pantalla completa.
- **Confirmación de asistencia (`rsvps`)**: nombre, si asiste o no, cantidad de personas, bebida preferida (*Birra rubia, IPA, Negra, Fernet, Sin alcohol*), nota opcional, contador en vivo y confeti de espuma dorada.
- **Muro de saludos y brindis (`comments`)**: mensajes con emoji festivo y botón de brindis (`🍻`) con contador en tiempo real.
- **Firestore**: los saludos y confirmaciones se comparten en línea cuando se configura Firebase. Sin esas credenciales, los formularios no guardan datos y muestran el estado de configuración.

---

## 🛠️ 1. Editar los datos del cumple

Abrí [lib/config/event_config.dart](lib/config/event_config.dart) y cambiá en un solo lugar:
- Fecha y hora (`eventDate`, `dateLabel`, `timeLabel`)
- Lugar, dirección y enlace de Google Maps (`venueName`, `venueAddress`, `mapsUrl`)
- Notas y mensaje del footer

---

## ▶️ 2. Probar en local

En PowerShell dentro de esta carpeta (`C:\Users\max\Downloads\cumple-alejandro-53`):

```powershell
flutter create . --platforms=web
flutter pub get
flutter run -d chrome
```

*(Nota: `flutter create . --platforms=web` solo completa los archivos base de la carpeta `web/` si faltan íconos; no sobrescribe `lib/`).*

---

## 🔥 3. Conectar Firebase Cloud Firestore

1. Creá un proyecto en [Firebase Console](https://console.firebase.google.com).
2. Activá **Cloud Firestore** en modo producción.
3. Registrá una **App Web**. En Vercel, agregá las variables `FIREBASE_API_KEY`, `FIREBASE_APP_ID`, `FIREBASE_MESSAGING_SENDER_ID` y `FIREBASE_PROJECT_ID` con los valores de esa app. El build las pasa a Flutter automáticamente.
4. (Recomendado) Desplegá las reglas de seguridad ya listas en `firestore.rules`:
   ```powershell
   npx -y firebase-tools@latest deploy --only firestore:rules --project TU_PROJECT_ID
   ```
   *(Validan campos, tamaños y tipos de `rsvps` y `comments`, y solo permiten sumar `+1` en `likes`).*

---

## 🚀 4. Subir a Vercel

### Opción A — Subir el build listo (la más rápida)
```powershell
flutter build web --release
npx vercel --prod build/web
```

### Opción B — Deploy automático desde GitHub
1. Subí esta carpeta a un repo en GitHub.
2. Importalo en Vercel: ya incluye `vercel.json` y `vercel-build.sh` que instalan Flutter y compilan `build/web`.
3. **Importante (plan Hobby):** asegurate de que `git config user.email` coincida con el correo de tu cuenta de GitHub vinculada en Vercel para evitar deploys `BLOCKED`.
