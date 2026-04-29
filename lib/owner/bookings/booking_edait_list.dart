import 'package:flutter/material.dart';
import 'package:un_project/model/booking_edait_model.dart';
import 'package:un_project/owner/bookings/booking_edait_card.dart';
import 'package:un_project/services/booking_service.dart';

class BookingEdaitList extends StatefulWidget {
  const BookingEdaitList({super.key});

  @override
  State<BookingEdaitList> createState() => _BookingEdaitListState();
}

class _BookingEdaitListState extends State<BookingEdaitList> {
  List<BookingEdaitModel> _bookings = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await BookingService().getBookingUpdates();
    setState(() {
      _bookings = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_bookings.isEmpty) {
      return const Center(
        child: Text(
          'No pending booking updates',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _bookings.length,
        itemBuilder: (context, index) {
          final booking = _bookings[index];

          return BookingEdaitCard(
            booking: booking,
            onApprove: () async {
              await BookingService().approveBookingUpdate(booking.id);
              setState(() {
                _bookings.removeAt(index);
              });
            },
            onReject: () async {
              await BookingService().rejectBookingUpdate(booking.id);
              setState(() {
                _bookings.removeAt(index);
              });
            },
          );
        },
      ),
    );
  }
}
