import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'payment_screen.dart';

class RideDetailsScreen extends StatelessWidget {
  final ShuttleRoute route;
  final ScheduleSlot slot;
  final String pickupLocation;
  final String destination;
  final ValueChanged<BookingRecord> onBookingCreated;

  const RideDetailsScreen({
    super.key,
    required this.route,
    required this.slot,
    required this.pickupLocation,
    required this.destination,
    required this.onBookingCreated,
  });

  @override
  Widget build(BuildContext context) {
    final effectivePickup = pickupLocation == 'Current Location'
        ? route.stops.first.name
        : pickupLocation;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Available Routes'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 66,
                              height: 46,
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.airport_shuttle_rounded,
                                color: AppColors.primaryNavy,
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    route.routeBadge,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primaryNavy,
                                    ),
                                  ),
                                  Text(
                                    route.title,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 22, color: AppColors.borderLight),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  slot.departureTime,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primaryNavy,
                                  ),
                                ),
                                Text(
                                  'Est. arrival ${slot.arrivalTime}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'P${route.fare.toInt()}',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primaryNavy,
                                  ),
                                ),
                                const Text(
                                  'Per person',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.successBg,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${slot.seatsLeft} seats left',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.successText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Trip Information',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _InfoTimelineRow(
                          icon: Icons.location_on_rounded,
                          title: 'Pickup Location',
                          subtitle: effectivePickup,
                          showConnector: true,
                        ),
                        _InfoTimelineRow(
                          icon: Icons.location_on_rounded,
                          title: 'Destination',
                          subtitle: destination,
                          showConnector: true,
                        ),
                        _InfoTimelineRow(
                          icon: Icons.directions_bus_rounded,
                          title: 'Route',
                          subtitle: route.stops.map((s) => s.name).join(' > '),
                          showConnector: true,
                        ),
                        _InfoTimelineRow(
                          icon: Icons.access_time_rounded,
                          title: 'Estimated Travel Time',
                          subtitle: route.estTravelTime,
                          showConnector: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PaymentScreen(
                        route: route,
                        slot: slot,
                        pickupLocation: effectivePickup,
                        destination: destination,
                        onBookingCreated: onBookingCreated,
                      ),
                    ),
                  );
                },
                child: const Text('Book Seat'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTimelineRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool showConnector;

  const _InfoTimelineRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.showConnector,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(icon, size: 18, color: AppColors.primaryNavy),
            if (showConnector)
              Container(
                width: 1.5,
                height: 30,
                color: AppColors.borderLight,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryNavy,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}