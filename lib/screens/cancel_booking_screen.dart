import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';

class CancelBookingScreen extends StatefulWidget {
  final BookingRecord booking;

  const CancelBookingScreen({super.key, required this.booking});

  @override
  State<CancelBookingScreen> createState() => _CancelBookingScreenState();
}

class _CancelBookingScreenState extends State<CancelBookingScreen> {
  String? _selectedReason;
  final TextEditingController _detailsController = TextEditingController();
  bool _isCancelledView = false;

  static const List<String> _reasons = [
    'Schedule / class changed',
    'Taking another ride',
    'Delayed departure',
    'Booked by mistake',
  ];

  @override
  void dispose() {
    _detailsController.dispose();
    super.dispose();
  }

  void _confirmCancellation() {
    setState(() {
      widget.booking.status = BookingStatus.cancelled;
      widget.booking.cancellationReason =
          _selectedReason ?? _detailsController.text.trim();
      _isCancelledView = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.primaryNavy,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 16, 16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      onPressed: () => Navigator.of(context).pop(_isCancelledView),
                    ),
                    const Text(
                      'Cancel Booking',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: _isCancelledView
                  ? _CancelledSuccessBody(
                      booking: b,
                      onBackToBookings: () => Navigator.of(context).pop(true),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _BookingSummaryTile(booking: b),
                        const SizedBox(height: 14),
                        const Text(
                          'Cancellation Policy',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF3FC),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '• You can cancel up to 1 hour before the trip.\n'
                            '• A small cancellation fee may apply (P5).\n'
                            '• Refund will be sent to your account.',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.primaryNavy,
                              height: 1.45,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Reason for Cancellation (Optional)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedReason,
                          hint: const Text(
                            'Select a reason',
                            style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                          ),
                          items: _reasons
                              .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                              .toList(),
                          onChanged: (val) => setState(() => _selectedReason = val),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _detailsController,
                          maxLines: 2,
                          maxLength: 90,
                          decoration: const InputDecoration(
                            hintText: 'Additional details (optional)...',
                          ),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          onPressed: _confirmCancellation,
                          child: const Text('Confirm Cancellation'),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 48),
                            foregroundColor: AppColors.primaryNavy,
                            side: const BorderSide(color: AppColors.borderLight),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: const Text('Go Back'),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CancelledSuccessBody extends StatelessWidget {
  final BookingRecord booking;
  final VoidCallback onBackToBookings;

  const _CancelledSuccessBody({
    required this.booking,
    required this.onBackToBookings,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 8),
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(
                color: Color(0xFFDCEBFA),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.directions_bus_rounded,
                size: 44,
                color: AppColors.primaryNavy,
              ),
            ),
            Container(
              width: 26,
              height: 26,
              decoration: const BoxDecoration(
                color: AppColors.primaryNavy,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close_rounded, color: Colors.white, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          'Your booking for ${booking.route.routeBadge} has been cancelled successfully.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryNavy,
          ),
        ),
        const SizedBox(height: 16),
        _BookingSummaryTile(booking: booking),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF3FC),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.credit_card_rounded, color: AppColors.primaryNavy, size: 22),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Refund Information',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    Text(
                      'Your refund will be sent to your account.',
                      style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ElevatedButton(
          onPressed: onBackToBookings,
          child: const Text('Back to Bookings'),
        ),
      ],
    );
  }
}

class _BookingSummaryTile extends StatelessWidget {
  final BookingRecord booking;

  const _BookingSummaryTile({required this.booking});

  @override
  Widget build(BuildContext context) {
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
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.directions_bus_rounded,
                  color: AppColors.primaryNavy,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    booking.route.routeBadge,
                    style: const TextStyle(
                      fontSize: 14,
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
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${booking.dateLabel}  •  ${booking.timeLabel}',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '• Your Pickup Location: ${booking.pickupLocation}\n• Destination: ${booking.destination}',
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted, height: 1.35),
          ),
          const Divider(height: 16, color: AppColors.borderLight),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _InfoCol(label: 'Seat No.', value: '${booking.seatNo}'),
              _InfoCol(label: 'Fare', value: 'P${booking.fare.toInt()}'),
              _InfoCol(label: 'Payment', value: booking.paymentMethod),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCol extends StatelessWidget {
  final String label;
  final String value;

  const _InfoCol({required this.label, required this.value});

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