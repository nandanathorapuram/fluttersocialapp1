import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get isLoggedIn => _prefs.getBool('loggedIn') ?? false;

  static void saveLogin() => _prefs.setBool('loggedIn', true);

  static void logout() => _prefs.setBool('loggedIn', false);
}
