import 'package:dio/dio.dart';
import '../token/token_storage.dart';

class DashboardService {
  late final Dio dio;

  DashboardService() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'hhttp://192.168.1.108:8000/api',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Accept': 'application/json'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          //  final token = await TokenStorage.getToken();
          final token = '1|B9V8fQsxrTbyB97Bp7PH45VbTHxvHhNl1ek5bRtv9e9d17ea';

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },
        onResponse: (response, handler) {
          print(' RESPONSE [${response.statusCode}]: ${response.data}');
          handler.next(response);
        },
        onError: (error, handler) {
          print(' ERROR: ${error.message}');
          handler.next(error);
        },
      ),
    );
  }

  Future<int> _getCount(String endpoint, String key) async {
    try {
      final response = await dio.get(endpoint);
      final data = response.data;

      if (data is Map && data.containsKey(key)) {
        return data[key] ?? 0;
      }

      if (data is Map && data.containsKey('data')) {
        final inner = data['data'];
        if (inner is Map && inner.containsKey(key)) {
          return inner[key] ?? 0;
        }
      }

      return 0;
    } catch (e) {
      print(' Failed to fetch $endpoint: $e');
      return 0;
    }
  }

  Future<int> ownerApartmentsCount() async =>
      _getCount('/countOwnerApartments', 'apartment_count');

  Future<int> bookedApartmentsCount() async =>
      _getCount('/countBookedApartments', 'booked_apartment_count');

  Future<int> pendingApartmentsCount() async =>
      _getCount('/countPendingApartments', 'pending_apartment_count');
}
