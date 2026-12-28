/// Configuración central de la invitación.
/// Editá estos valores en un solo lugar para actualizar toda la web.
class EventConfig {
  EventConfig._();

  static const String honoreeName = 'Alejandro Morales';
  static const int age = 53;
  static const String headline = '¡Brindemos por los 53!';
  static const String subtitle =
      'Noche de risas, buenos amigos y cerveza bien fría para este calor.';

  /// Fecha y hora del evento (formato ISO local para la cuenta regresiva).
  /// Ajustá día/mes/año/hora según corresponda.
  static final DateTime eventDate = DateTime(2026, 12, 29, 20, 0);

  static const String dateLabel = 'Martes 29 de diciembre, 2026';
  static const String timeLabel = 'Arrancamos a las 20:00 hs';
  static const String venueName = 'Ubicación del festejo';
  static const String venueAddress = 'Ver ubicación exacta en Google Maps';
  static const String mapsUrl =
      'https://www.google.com/maps/@-29.3922133,-66.8349745,474a,75y,180.88h,84.72t/data=!3m7!1e1!3m5!1st-G-SJx-AsWK-kBkLd3bRg!2e0!6shttps:%2F%2Fstreetviewpixels-pa.clients6.google.com%2Fv1%2Fthumbnail%3Fcb_client%3Dmaps_sv.tactile%26w%3D900%26h%3D600%26pitch%3D5.282345666934901%26panoid%3Dt-G-SJx-AsWK-kBkLd3bRg%26yaw%3D180.88158159438987!7i16384!8i8192?entry=ttu&g_ep=EgoyMDI2MTIxNi4wIKXMDSoASAFQAw%3D%3D';
  static const String dressCode = 'Venite cómodo y fresco para el brindis';
  static const String bringNote =
      'La heladera ya está cargada de birras. ¡Traé ganas de festejar!';

  static const String footerTagline =
      '53 años de Alejandro Morales · Hecho con amigos y cerveza bien fría';
}
