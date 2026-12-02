import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'cancel_booking_screen.dart';
import 'route_details_screen.dart';
import 'trip_details_screen.dart';

class BookingsScreen extends StatefulWidget {
  final List<BookingRecord> bookings;
  final VoidCallback onBookingsChanged;

  const BookingsScreen({
    super.key,
    required this.bookings,
    required this.onBookingsChanged,
  });

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  int _selectedTab = 0; // 0 = Current Booking, 1 = Previous Booking

  List<BookingRecord> get _currentBookings => widget.bookings
      .where((b) => b.status == BookingStatus.upcoming)
      .toList();

  List<BookingRecord> get _previousBookings => widget.bookings
      .where((b) => b.status != BookingStatus.upcoming)
      .toList();

  Future<void> _openTripDetails(BookingRecord booking) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TripDetailsScreen(
          booking: booking,
          onCancelPressed: booking.status == BookingStatus.upcoming
              ? () => _openCancelBooking(booking)
              : null,
        ),
      ),
    );
    widget.onBookingsChanged();
    setState(() {});
  }

  Future<void> _openCancelBooking(BookingRecord booking) async {
    final cancelled = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CancelBookingScreen(booking: booking),
      ),
    );
    if (cancelled == true) {
      widget.onBookingsChanged();
      setState(() {});
    }
  }

  void _openTrackMap(BookingRecord booking) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteDetailsScreen(
          route: booking.route,
          pickupLocation: booking.pickupLocation,
          destination: booking.destination,
          selectedSlot: booking.route.schedules.first,
          onBookingCreated: (_) {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(bottom: 18),
            decoration: const BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          onPressed: () => setState(() => _selectedTab = 0),
                        ),
                        const Expanded(
                          child: Text(
                            'Bookings',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        _SegmentButton(
                          label: 'Current Booking',
                          active: _selectedTab == 0,
                          onTap: () => setState(() => _selectedTab = 0),
                        ),
                        _SegmentButton(
                          label: 'Previous Booking',
                          active: _selectedTab == 1,
                          onTap: () => setState(() => _selectedTab = 1),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_selectedTab == 0) ...[
                    const Text(
                      'Current Bookings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (_currentBookings.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text(
                          'No upcoming bookings right now.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                        ),
                      )
                    else
                      ..._currentBookings.map(
                        (b) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _BookingCard(
                            booking: b,
                            onViewTrip: () => _openTripDetails(b),
                            onTrackMap: () => _openTrackMap(b),
                            onCancel: () => _openCancelBooking(b),
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                    const Text(
                      'Previous Bookings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ..._previousBookings.map(
                      (b) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _BookingCard(
                          booking: b,
                          compact: true,
                          onViewTrip: () => _openTripDetails(b),
                        ),
                      ),
                    ),
                  ] else ...[
                    const Text(
                      'Previous Bookings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (_previousBookings.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text(
                          'No previous bookings yet.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                        ),
                      )
                    else
                      ..._previousBookings.map(
                        (b) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _BookingCard(
                            booking: b,
                            compact: true,
                            onViewTrip: () => _openTripDetails(b),
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? AppColors.primaryDark : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final BookingRecord booking;
  final bool compact;
  final VoidCallback onViewTrip;
  final VoidCallback? onTrackMap;
  final VoidCallback? onCancel;

  const _BookingCard({
    required this.booking,
    this.compact = false,
    required this.onViewTrip,
    this.onTrackMap,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final isUpcoming = booking.status == BookingStatus.upcoming;
    final statusLabel = isUpcoming
        ? 'Upcoming'
        : booking.status == BookingStatus.completed
            ? 'Completed'
            : 'Cancelled';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: isUpcoming ? AppColors.primaryNavy : const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: isUpcoming ? Colors.white : AppColors.textDark,
                  ),
                ),
              ),
              Text(
                'Ref.No. ${booking.refNo}',
                style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.directions_bus_rounded,
                  color: AppColors.primaryNavy,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.route.routeBadge,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    Text(
                      booking.route.title.replaceAll(' - ', ' -> '),
                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              if (compact)
                IconButton(
                  icon: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                  onPressed: onViewTrip,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.primaryNavy),
              const SizedBox(width: 6),
              Text(
                '${booking.dateLabel}  -  ${booking.timeLabel}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryNavy,
                ),
              ),
              const Spacer(),
              if (isUpcoming)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.successBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Confirmed',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.successText,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '• Your Pickup Location: ${booking.pickupLocation}\n• Destination: ${booking.destination}',
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted, height: 1.4),
          ),
          const Divider(height: 18, color: AppColors.borderLight),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _MiniMeta(label: 'Seat No.', value: '${booking.seatNo}'),
              _MiniMeta(label: 'Fare', value: 'P${booking.fare.toInt()}'),
              _MiniMeta(label: 'Payment', value: booking.paymentMethod),
            ],
          ),
          if (!compact && isUpcoming) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onViewTrip,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primaryNavy,
                      side: const BorderSide(color: AppColors.borderLight),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('View Trip Details', style: TextStyle(fontSize: 11)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onTrackMap,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 38),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('Track on Map', style: TextStyle(fontSize: 11)),
                  ),
                ),
              ],
            ),
            if (onCancel != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: onCancel,
                  child: const Text(
                    'Cancel Booking',
                    style: TextStyle(fontSize: 11, color: Colors.redAccent),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _MiniMeta extends StatelessWidget {
  final String label;
  final String value;

  const _MiniMeta({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryNavy,
          ),
        ),
      ],
    );
  }
}