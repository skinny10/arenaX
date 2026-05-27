import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String get baseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'http://10.0.2.2:3000';

  // Auth
  static String get login    => '$baseUrl/auth/login';
  static String get register => '$baseUrl/auth/register';

  // Profile
  static String get profile  => '$baseUrl/profile';
}