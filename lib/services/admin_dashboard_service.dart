import 'package:dio/dio.dart';
import '../token/token_storage.dart';

class AdminDashboardService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.108:8000/api',
      headers: {'Accept': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static Future<int> _getCount(String endpoint, String key) async {
    final token = await TokenStorage.getToken();

    final res = await _dio.get(
      endpoint,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
        },
      ),
    );

    return res.data[key];
  }

  static Future<int> countPendingUsers() =>
      _getCount('/countPendingUsers', 'pending_users_count');

  static Future<int> countBookedApartments() =>
      _getCount('/countBookedAdminApartments', 'booked_apartments_count');

  static Future<int> countBookingUsers() =>
      _getCount('/countBookingUsers', 'booking_users_count');

  static Future<int> countAllApartments() =>
      _getCount('/countAllApartments', 'all_apartments_count');
}
