import 'package:dio/dio.dart';
import 'package:un_project/model/booking_edait_model.dart';
import 'package:un_project/model/owner_booking_model.dart';
import 'package:un_project/model/pending_booking_model.dart';
import 'package:un_project/model/renter_model.dart';

class BookingService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://192.168.1.108:8000/api'));

  String testToken = '1|B9V8fQsxrTbyB97Bp7PH45VbTHxvHhNl1ek5bRtv9e9d17ea';

  Future<List<PendingBooking>> getPendingBookings() async {
    final response = await _dio.get(
      '/pending-booking',
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );

    final List list = response.data['pending_bookings'];

    return list.map((e) => PendingBooking.fromJson(e)).toList();
  }

  Future<void> approveBooking(int bookingId) async {
    await _dio.post(
      '/approve-booking',
      data: {'id': bookingId},
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }

  Future<void> rejectBooking(int bookingId) async {
    await _dio.post(
      '/reject-booking',
      data: {'id': bookingId},
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }

  Future<void> approveBookingUpdate(int bookingId) async {
    await _dio.post(
      '/bookingApproveUpdate',
      data: {'id': bookingId},
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }

  Future<void> rejectBookingUpdate(int bookingId) async {
    await _dio.post(
      'owner/reject-booking-update',
      data: {'id': bookingId},
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );
  }

  Future<List<OwnerBookingModel>> getApprovedOwnerBookings() async {
    final response = await _dio.get(
      '/owner/bookings',
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );

    final List list = response.data['owner_bookings'];

    return list.map((e) => OwnerBookingModel.fromJson(e)).toList();
  }

  Future<List<BookingEdaitModel>> getBookingUpdates() async {
    final response = await _dio.get(
      '/OwnerUpdatedBooking',
      options: Options(
        headers: {
          'Authorization': 'Bearer $testToken',
          'Accept': 'application/json',
        },
      ),
    );

    final data = response.data;

    final List bookingsJson = data is Map && data['updated_bookings'] is List
        ? data['updated_bookings']
        : [];

    final List rentersJson = data is Map && data['renter_info'] is List
        ? data['renter_info']
        : [];

    final Map<int, RenterModel> rentersMap = {
      for (var r in rentersJson)
        if (r['booking_id'] != null) r['booking_id']: RenterModel.fromJson(r),
    };

    return bookingsJson.map<BookingEdaitModel>((b) {
      final renter =
          rentersMap[b['id']] ??
          RenterModel(
            bookingId: b['id'],
            firstName: 'Unknown',
            lastName: '',
            phone: '',
          );

      return BookingEdaitModel.fromJson(b, renter);
    }).toList();
  }
}
