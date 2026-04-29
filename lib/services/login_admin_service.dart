import 'package:dio/dio.dart';
import '../model/login_response.dart';
import '../token/token_storage.dart';

class LoginAdminService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.108:8000/api',
      headers: {'Accept': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  /// 1️⃣ إرسال OTP
  static Future<String> login(String phone) async {
    final res = await _dio.post('/login', data: {'phone': phone});

    /// نرجّع message مباشرة
    return res.data['message'];
  }

  /// 2️⃣ تحقق OTP + حفظ التوكن
  static Future<LoginResponse> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    final res = await _dio.post(
      '/login/verify-otp',
      data: {'phone': phone, 'otp': otp},
    );

    final loginResponse = LoginResponse.fromJson(res.data);

    /// حفظ التوكن باستخدام TokenStorage تبعك
    await TokenStorage.saveToken(loginResponse.accessToken);

    return loginResponse;
  }
}
