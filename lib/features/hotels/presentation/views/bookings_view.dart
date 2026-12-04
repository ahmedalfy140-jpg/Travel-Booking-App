import 'package:flutter/material.dart';
import 'package:travel_booking_app/core/di/injection_container.dart';
import 'package:travel_booking_app/features/hotels/data/datasources/booking_local_data_source.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/booking.dart';
import 'package:travel_booking_app/features/hotels/domain/repositories/hotel_repository.dart';

class BookingsView extends StatefulWidget {
  const BookingsView({super.key, required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  State<BookingsView> createState() => BookingsViewState();
}

class BookingsViewState extends State<BookingsView> {

  List<BookingEntity> _bookings = const [];
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _readBookings();
  }

  void reload() {
    if (mounted) setState(_readBookings);
  }
  Future<void> _confirmClearAll() async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Clear all trips?'),
      content: const Text(
        'Are you sure you want to delete all your bookings? '
        'This action cannot be undone.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          style: FilledButton.styleFrom(
            backgroundColor: Colors.redAccent,
          ),
          child: const Text('Delete All'),
        ),
      ],
    ),
  );

  if (confirmed == true && mounted) {
    await _clearAllBookings();
  }
}

  // void _readBookings() {
  //   try {
  //     _bookings = sl<BookingLocalDataSource>().getBookings().toList()
  //       ..sort((a, b) => a.checkIn.compareTo(b.checkIn));
  //     _hasError = false;
      
   
  //   } catch (_) {
  //     _hasError = true;
      
  //   }
  // }

void _readBookings() {
  try {
    _bookings = sl<BookingLocalDataSource>()
        .getBookings()
        .toList()
      ..sort((a, b) => a.checkIn.compareTo(b.checkIn));

    _hasError = false;

    debugPrint('BOOKINGS LOADED: ${_bookings.length}');
  } catch (e, stackTrace) {
    debugPrint('BOOKINGS ERROR: $e');
    debugPrint('STACK TRACE: $stackTrace');

    _hasError = true;
  }
 
}
 Future<void> _deleteBooking(String bookingId) async {
  try {
    await sl<HotelRepository>().deleteBooking(bookingId);
    reload();
  } catch (e) {
    debugPrint('DELETE BOOKING ERROR: $e');
  }
}

Future<void> _clearAllBookings() async {
  try {
    await sl<HotelRepository>().clearBookings();
    reload();
  } catch (e) {
    debugPrint('CLEAR BOOKINGS ERROR: $e');
  }
}
  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final upcoming = _bookings
        .where(
          (booking) => !DateUtils.dateOnly(booking.checkOut).isBefore(today),
        )
        .toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My trips',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF20251F),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Your hotel stays, all in one place.',
                  style: TextStyle(color: Color(0xFF777D77)),
                ),
                 if (_bookings.isNotEmpty)
         IconButton(
          onPressed: _confirmClearAll,
          tooltip: 'Clear all trips',
          icon: const Icon(
            Icons.delete_sweep_outlined,
            color: Colors.redAccent,
            size: 28,
          ),
        ),
              ],
            ),
          ),
          if (_hasError)
            const Expanded(
              child: Center(child: Text('Could not load your trips.')),
            )
          else if (_bookings.isEmpty)
            _EmptyTrips(onExploreTap: widget.onExploreTap)
          else
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  _TripsSummary(
                    total: _bookings.length,
                    upcoming: upcoming.length,
                  ),
                  const SizedBox(height: 16),
                  ..._bookings.map(
                    (booking) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _BookingCard(booking: booking, today: today,onDelete:() => _deleteBooking(booking.id),),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyTrips extends StatelessWidget {
  const _EmptyTrips({required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 38,
                backgroundColor: Color(0xFFE5EBDD),
                child: Icon(
                  Icons.luggage_outlined,
                  size: 38,
                  color: Color(0xFF426B50),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'No trips yet',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Your hotel bookings will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: onExploreTap,
                icon: const Icon(Icons.explore_outlined),
                label: const Text('Explore destinations'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF426B50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TripsSummary extends StatelessWidget {
  const _TripsSummary({required this.total, required this.upcoming});

  final int total;
  final int upcoming;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF426B50),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.flight_takeoff_rounded,
            color: Colors.white,
            size: 30,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              '$upcoming upcoming ${upcoming == 1 ? 'stay' : 'stays'}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text('$total total', style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking, required this.today, required this.onDelete});

  final BookingEntity booking;
  final DateTime today;
  final VoidCallback onDelete ;

  @override
  Widget build(BuildContext context) {
    final isPast = DateUtils.dateOnly(booking.checkOut).isBefore(today);
    final nights = booking.checkOut.difference(booking.checkIn).inDays;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5EBDD),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.hotel, color: Color(0xFF426B50)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.hotelName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      isPast ? 'Completed stay' : 'Hotel booking',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _StatusBadge(isPast: isPast),
              IconButton(
  onPressed: onDelete,
  icon: const Icon(
    Icons.delete_outline,
    color: Colors.redAccent,
  ),
  tooltip: 'Delete booking',
),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                size: 18,
                color: Color(0xFF426B50),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${_dateLabel(booking.checkIn)}  –  ${_dateLabel(booking.checkOut)}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.people_outline, size: 18, color: Colors.grey.shade600),
              const SizedBox(width: 8),
              Text(
                '${booking.guests} ${booking.guests == 1 ? 'guest' : 'guests'}',
                style: TextStyle(color: Colors.grey.shade700),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.nights_stay_outlined,
                size: 18,
                color: Colors.grey.shade600,
              ),
              const SizedBox(width: 6),
              Text(
                '$nights ${nights == 1 ? 'night' : 'nights'}',
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isPast});

  final bool isPast;

  @override
  Widget build(BuildContext context) {
    final color = isPast ? const Color(0xFF777D77) : const Color(0xFF426B50);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: isPast ? const Color(0xFFF0F0ED) : const Color(0xFFE5EBDD),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isPast ? 'Past' : 'Upcoming',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

String _dateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
