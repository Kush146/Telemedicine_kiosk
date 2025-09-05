import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class KioskService {
  static const MethodChannel _channel = MethodChannel('kiosk_mode');

  static Future<void> enableKioskMode() async {
    // Skip kiosk mode on web platform
    if (kIsWeb) {
      print('Kiosk mode not available on web platform');
      return;
    }
    
    try {
      await _channel.invokeMethod('enableKioskMode');
    } on PlatformException catch (e) {
      print('Failed to enable kiosk mode: ${e.message}');
    }
  }

  static Future<void> disableKioskMode() async {
    // Skip kiosk mode on web platform
    if (kIsWeb) {
      print('Kiosk mode not available on web platform');
      return;
    }
    
    try {
      await _channel.invokeMethod('disableKioskMode');
    } on PlatformException catch (e) {
      print('Failed to disable kiosk mode: ${e.message}');
    }
  }

  static Future<bool> isKioskModeEnabled() async {
    // Return false on web platform
    if (kIsWeb) {
      return false;
    }
    
    try {
      final bool result = await _channel.invokeMethod('isKioskModeEnabled');
      return result;
    } on PlatformException catch (e) {
      print('Failed to check kiosk mode: ${e.message}');
      return false;
    }
  }
}
