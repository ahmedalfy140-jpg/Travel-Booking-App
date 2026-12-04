import 'package:flutter/material.dart';
import 'package:travel_booking_app/core/di/injection_container.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/booking.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';
import 'package:travel_booking_app/features/hotels/domain/usecases/create_booking_usecase.dart';

class BookingView extends StatefulWidget {
  const BookingView({super.key, required this.hotel});

  final HotelEntity hotel;

  @override
  State<BookingView> createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  late DateTime _checkIn;
  late DateTime _checkOut;
  int _guests = 1;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    _checkIn = today.add(const Duration(days: 1));
    _checkOut = today.add(const Duration(days: 2));
  }

  Future<void> _selectDate({required bool isCheckIn}) async {
    final firstDate = DateUtils.dateOnly(DateTime.now());
    final selected = await showDatePicker(
      context: context,
      initialDate: isCheckIn ? _checkIn : _checkOut,
      firstDate: isCheckIn ? firstDate : _checkIn.add(const Duration(days: 1)),
      lastDate: firstDate.add(const Duration(days: 730)),
    );
    if (selected == null) return;

    setState(() {
      if (isCheckIn) {
        _checkIn = selected;
        if (!_checkOut.isAfter(_checkIn)) {
          _checkOut = _checkIn.add(const Duration(days: 1));
        }
      } else {
        _checkOut = selected;
      }
    });
  }

  Future<void> _createBooking() async {
    setState(() => _isSaving = true);
    final now = DateTime.now();
    final booking = BookingEntity(
      id: now.microsecondsSinceEpoch.toString(),
      hotelId: widget.hotel.id,
      hotelName: widget.hotel.name,
      checkIn: _checkIn,
      checkOut: _checkOut,
      guests: _guests,
      createdAt: now,
    );

    try {
      await sl<CreateBookingUseCase>()(booking);
      debugPrint('BOOKING SAVED SUCCESSFULLY: ${booking.id}');
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          icon: const Icon(Icons.check_circle, color: Color(0xFF426B50)),
          title: const Text('Booking saved'),
          content: Text(
            'Your stay at ${widget.hotel.name} was saved on this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Done'),
            ),
          ],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not save booking: $error')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F6F0),
        title: const Text('Your stay'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.hotel.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            widget.hotel.address,
            style: TextStyle(color: Colors.grey.shade700),
          ),
          const SizedBox(height: 24),
          _DateTile(
            label: 'Check-in',
            date: _checkIn,
            onTap: () => _selectDate(isCheckIn: true),
          ),
          const SizedBox(height: 12),
          _DateTile(
            label: 'Check-out',
            date: _checkOut,
            onTap: () => _selectDate(isCheckIn: false),
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Guests',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  IconButton(
                    onPressed: _guests > 1
                        ? () => setState(() => _guests--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('$_guests'),
                  IconButton(
                    onPressed: _guests < 12
                        ? () => setState(() => _guests++)
                        : null,
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _isSaving ? null : _createBooking,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF426B50),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: _isSaving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Confirm booking'),
          ),
        ],
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.date,
    required this.onTap,
  });

  final String label;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final formatted =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';

    return Card(
      color: Colors.white,
      elevation: 0,
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.calendar_month, color: Color(0xFF426B50)),
        title: Text(label),
        subtitle: Text(formatted),
        trailing: const Icon(Icons.edit_calendar_outlined),
      ),
    );
  }
}
