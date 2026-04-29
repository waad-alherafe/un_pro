import 'dart:io';
import 'package:dio/dio.dart';
import 'package:un_project/model/add_apartment_model.dart';
import 'package:un_project/model/apartments_model.dart';
import '../token/token_storage.dart';

class ApartmentService {
  String testToken = '1|B9V8fQsxrTbyB97Bp7PH45VbTHxvHhNl1ek5bRtv9e9d17ea';
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://192.168.1.108:8000/api'));

  Future<void> addApartment({
    required AddApartmentModel data,
    required File mainImage,
    required List<File> detailsImages,
  }) async {
    final token = await TokenStorage.getToken();
    if (token == null) throw Exception('Token not found');

    final formData = FormData.fromMap({
      ...data.toJson(),
      'apartment_image': await MultipartFile.fromFile(mainImage.path),
      'details_image[]': [
        for (var img in detailsImages) await MultipartFile.fromFile(img.path),
      ],
    });

    await _dio.post(
      '/apartments',
      data: formData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }

  Future<List<Apartment>> getOwnerApartments() async {
    final response = await _dio.get(
      '/OwnerApartments',
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );

    final data = response.data;

    if (data is List) {
      return data.map((e) => Apartment.fromJson(e)).toList();
    }

    if (data is Map) {
      print('Unexpected Map response: $data');
      return [];
    }

    print('Unexpected response type: ${data.runtimeType}');
    return [];
  }

  Future<void> deleteApartment(int apartment_id) async {
    final token = await TokenStorage.getToken();
    if (token == null) throw Exception('Token not found');

    await _dio.delete(
      '/apartments',
      data: {'apartment_id': apartment_id},
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }

  Future<void> updateApartment({
    required int apartmentId,
    required Map<String, dynamic> data,
    File? mainImage,
    List<File>? detailsImages,
  }) async {
    final formData = FormData.fromMap({
      'id': apartmentId,
      ...data,

      if (mainImage != null)
        'apartment_image': await MultipartFile.fromFile(mainImage.path),

      if (detailsImages != null && detailsImages.isNotEmpty)
        'details_image[]': [
          for (var img in detailsImages) await MultipartFile.fromFile(img.path),
        ],
    });

    await _dio.post(
      '/apartmentsUpdate',
      data: formData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }
}
