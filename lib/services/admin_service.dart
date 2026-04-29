import 'package:dio/dio.dart';
import 'package:un_project/model/approved_user.dart';
import '../token/token_storage.dart';
import '../model/pending_user_model.dart';

class AdminService {
  static final String baseUrl = 'http://192.168.137.100:8000/api';

  static final Dio _dio =
      Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {'Accept': 'application/json'},
          ),
        )
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) async {
              String? token = await TokenStorage.getToken();

              if (token != null && token.isNotEmpty) {
                options.headers['Authorization'] = 'Bearer $token';
              } else {
                print('No token found!');
              }

              return handler.next(options);
            },
          ),
        );

  static Future<List<PendingUser>> getPendingUsers() async {
    try {
      final response = await _dio.get('/admin/pending-users');
      final List list = response.data;
      return list.map((json) => PendingUser.fromJson(json)).toList();
    } on DioException catch (e) {
      print('STATUS: ${e.response?.statusCode}');
      print('DATA: ${e.response?.data}');
      throw Exception(e.response?.data ?? 'Failed to load users');
    }
  }

  static Future<void> approveUser(int userId) async {
    try {
      final res = await _dio.post(
        '/admin/approve-user',
        data: {'user_id': userId},
      );
      print(res.data);
    } on DioException catch (e) {
      print('Approve STATUS: ${e.response?.statusCode}');
      print('Approve DATA: ${e.response?.data}');
      rethrow;
    }
  }

  static Future<void> rejectUser(int userId) async {
    try {
      await _dio.post('/admin/reject-user', data: {'user_id': userId});
    } on DioException catch (e) {
      print('Reject STATUS: ${e.response?.statusCode}');
      print('Reject DATA: ${e.response?.data}');
      rethrow;
    }
  }

  static Future<void> deleteUser(int userId) async {
    try {
      await _dio.post('/admin/reject-user', data: {'user_id': userId});
    } on DioException catch (e) {
      print('Delete STATUS: ${e.response?.statusCode}');
      print('Delete DATA: ${e.response?.data}');
      rethrow;
    }
  }

  static Future<List<ApprovedUser>> getApprovedUsers() async {
    final res = await _dio.get('/admin/approved-users');
    final List list = res.data;
    return list.map((e) => ApprovedUser.fromJson(e)).toList();
  }
}
