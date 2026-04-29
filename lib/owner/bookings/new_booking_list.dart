import 'package:flutter/material.dart';
import 'package:un_project/model/pending_booking_model.dart';
import 'package:un_project/owner/bookings/booking_request_card.dart';
import 'package:un_project/services/booking_service.dart';

class NewBookingList extends StatefulWidget {
  const NewBookingList({super.key});

  @override
  State<NewBookingList> createState() => _NewBookingListState();
}

class _NewBookingListState extends State<NewBookingList> {
  late Future<List<PendingBooking>> _futureBookings;

  @override
  void initState() {
    super.initState();
    _futureBookings = BookingService().getPendingBookings();
  }

  void _reload() {
    setState(() {
      _futureBookings = BookingService().getPendingBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder<List<PendingBooking>>(
        future: _futureBookings,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('error: ${snapshot.error}'));
          }

          final bookings = snapshot.data!;

          if (bookings.isEmpty) {
            return const Center(child: Text('no pending booking'));
          }


          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final booking = bookings[index];

              return BookingRequestCard(
                booking: booking,
                onApprove: () async {
                  await BookingService().approveBooking(booking.id);
                  _reload();
                },
                onReject: () async {
                  await BookingService().rejectBooking(booking.id);
                  _reload();
                },
              );
            },
          );
        },
      ),
    );
  }
}
