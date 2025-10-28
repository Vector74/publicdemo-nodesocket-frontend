// lib/call_handler.dart
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart'; // Engedélyek importálása

class CallHandler {
  // Telefonhívás indítása
  static Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);

    // Kérjük el az engedélyt
    if (await Permission.phone.request().isGranted) {
      try {
        if (await canLaunchUrl(launchUri)) {
          await launchUrl(launchUri);
        } else {
          print('Nem lehetett elindítani a hívást: $launchUri');
        }
      } catch (e) {
        print('Hiba történt: $e');
      }
    } else {
      // Ha az engedélyt nem kaptad meg, tájékoztasd a felhasználót
      print('A CALL_PHONE engedélyt elutasították');
    }
  }
}
