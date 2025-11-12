import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static const String _lastPrimeTimeKey = 'last_prime_time';

  static Future<void> saveLastPrimeTime(DateTime dateTime) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _lastPrimeTimeKey,
      dateTime.millisecondsSinceEpoch.toString(),
    );
  }

  static Future<DateTime?> getLastPrimeTime() async {
    final prefs = await SharedPreferences.getInstance();
    final timeString = prefs.getString(_lastPrimeTimeKey);
    if (timeString != null) {
      return DateTime.fromMillisecondsSinceEpoch(int.parse(timeString));
    }
    return null;
  }
}
