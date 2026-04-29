// import 'package:dio/dio.dart';
// import 'package:un_project/model/user_model.dart';
// import 'dart:convert';

// class UserServices {
//   static final Dio _dio = Dio();

//   static Future<bool> createOne({
//     required UserModel newuser,
//     required String tempToken,
//     required String role,
//   }) async {
//     try {
//       FormData formData = FormData.fromMap({
//         "temp_token": tempToken,
//         "first_name": newuser.firstName,
//         "last_name": newuser.lastName,
//         "birth_date": newuser.birthDate,
//         "role": role,
//         "profile_image": await MultipartFile.fromFile(
//           newuser.profileImage!.path,
//         ),
//         "id_image": await MultipartFile.fromFile(newuser.idImage!.path),
//       });

//       final response = await _dio.post(
//         'http://192.168.1.108:8000/api/complete-profile',
//         data: formData,
//         options: Options(validateStatus: (s) => true),
//       );

//       return response.statusCode == 201;
//     } catch (e) {
//       return false;
//     }
//   }

//   static Future<int?> signupPhone(String phone) async {
//     final res = await _dio.post(
//       'http://192.168.1.108:8000/api/signup/phone',
//       data: {"phone": phone},
//       options: Options(validateStatus: (_) => true),
//     );

//     print('STATUS CODE: ${res.statusCode}');
//     print('RESPONSE DATA: ${res.data}');

//     return res.statusCode == 201 ? res.data['pending_user_id'] : null;
//   }

//   static Future<String?> verifyOtp({
//     required int pendingUserId,
//     required String otp,
//   }) async {
//     final res = await _dio.post(
//       'http://192.168.1.108:8000/api/verify-phone-otp',
//       data: {"pending_user_id": pendingUserId, "otp": otp},
//       options: Options(validateStatus: (_) => true),
//     );

//     if (res.statusCode == 200) {
//       return res.data['temp_token'];
//     }
//     return null;
//   }
// }
import 'package:dio/dio.dart';
import 'package:un_project/model/user_model.dart';

class UserServices {
  static final Dio _dio = Dio(
    BaseOptions(headers: {'Accept': 'application/json'}),
  );

  static Future<bool> createOne({
    required UserModel newuser,
    required String tempToken,
    required String role,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        "temp_token": tempToken,
        "first_name": newuser.firstName,
        "last_name": newuser.lastName,
        "birth_date": newuser.birthDate,
        "role": role,
        "profile_image": await MultipartFile.fromFile(
          newuser.profileImage!.path,
        ),
        "id_image": await MultipartFile.fromFile(newuser.idImage!.path),
      });

      final response = await _dio.post(
        'http://10.239.230.79/api/complete-profile',
        data: formData,
        options: Options(
          headers: {'Authorization': 'Bearer $tempToken'},
          validateStatus: (_) => true,
        ),
      );

      print('STATUS CODE: ${response.statusCode}');
      print('RESPONSE DATA: ${response.data}');
      print('TYPE: ${response.data.runtimeType}');

      return response.statusCode == 201;
    } catch (e) {
      print('CREATE ONE ERROR: $e');
      return false;
    }
  }

  static Future<int?> signupPhone(String phone) async {
    try {
      final res = await _dio.post(
        'http://10.239.230.79:8000/api/signup/phone',
        data: {"phone": phone},
        options: Options(validateStatus: (_) => true),
      );

      print('STATUS CODE: ${res.statusCode}');
      print('RESPONSE DATA: ${res.data}');
      print('TYPE: ${res.data.runtimeType}');

      if (res.statusCode == 201 && res.data is Map) {
        return res.data['pending_user_id'];
      }
      return null;
    } catch (e) {
      print('SIGNUP PHONE ERROR: $e');
      return null;
    }
  }

  static Future<String?> verifyOtp({
    required int pendingUserId,
    required String otp,
  }) async {
    try {
      final res = await _dio.post(
        'http://10.239.230.79:8000/api/verify-phone-otp',
        data: {"pending_user_id": pendingUserId, "otp": otp},
        options: Options(validateStatus: (_) => true),
      );

      print('STATUS CODE: ${res.statusCode}');
      print('RESPONSE DATA: ${res.data}');
      print('TYPE: ${res.data.runtimeType}');

      if (res.statusCode == 200 && res.data is Map) {
        return res.data['temp_token'];
      }
      return null;
    } catch (e) {
      print('VERIFY OTP ERROR: $e');
      return null;
    }
  }
}
