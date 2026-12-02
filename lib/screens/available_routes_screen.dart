import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'ride_details_screen.dart';
import 'route_details_screen.dart';

class AvailableRoutesScreen extends StatefulWidget {
  final String pickupLocation;
  final String destination;
  final ShuttleRoute? initialRoute;
  final ScheduleSlot? initialSchedule;
  final bool showBackButton;
  final void Function(ShuttleRoute route, ScheduleSlot slot) onSelectionUpdated;
  final ValueChanged<BookingRecord> onBookingCreated;

  const AvailableRoutesScreen({
    super.key,
    required this.pickupLocation,
    required this.destination,
    this.initialRoute,
    this.initialSchedule,
    this.showBackButton = true,
    required this.onSelectionUpdated,
    required this.onBookingCreated,
  });

  @override
  State<AvailableRoutesScreen> createState() => _AvailableRoutesScreenState();
}

class _AvailableRoutesScreenState extends State<AvailableRoutesScreen> {
  ShuttleRoute? _selectedRoute;
  ScheduleSlot? _selectedSlot;

  @override
  void initState() {
    super.initState();
    _selectedRoute = widget.initialRoute;
    _selectedSlot = widget.initialSchedule;
  }

  void _selectSlot(ShuttleRoute route, ScheduleSlot slot) {
    setState(() {
      _selectedRoute = route;
      _selectedSlot = slot;
    });
    widget.onSelectionUpdated(route, slot);
  }

  void _openRouteDetails(ShuttleRoute route) {
    final slotToUse = (_selectedRoute?.id == route.id && _selectedSlot != null)
        ? _selectedSlot!
        : route.schedules.first;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteDetailsScreen(
          route: route,
          pickupLocation: widget.pickupLocation,
          destination: widget.destination,
          selectedSlot: slotToUse,
          onBookingCreated: widget.onBookingCreated,
        ),
      ),
    );
  }

  void _confirmSelection() {
    if (_selectedRoute == null || _selectedSlot == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RideDetailsScreen(
          route: _selectedRoute!,
          slot: _selectedSlot!,
          pickupLocation: widget.pickupLocation,
          destination: widget.destination,
          onBookingCreated: widget.onBookingCreated,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canConfirm = _selectedRoute != null && _selectedSlot != null;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFDCEBFA),
            AppColors.background,
          ],
          stops: [0.0, 0.3],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: widget.showBackButton
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                  onPressed: () => Navigator.of(context).pop(),
                )
              : null,
          automaticallyImplyLeading: widget.showBackButton,
          title: const Text('Available Routes'),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
                itemCount: MockData.routes.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final route = MockData.routes[index];
                  return _RouteScheduleCard(
                    route: route,
                    selectedRouteId: _selectedRoute?.id,
                    selectedSlotId: _selectedSlot?.id,
                    onSelectSlot: (slot) => _selectSlot(route, slot),
                    onOpenDetails: () => _openRouteDetails(route),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
              child: ElevatedButton(
                onPressed: canConfirm ? _confirmSelection : null,
                child: const Text('Confirm'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RouteScheduleCard extends StatelessWidget {
  final ShuttleRoute route;
  final String? selectedRouteId;
  final String? selectedSlotId;
  final ValueChanged<ScheduleSlot> onSelectSlot;
  final VoidCallback onOpenDetails;

  const _RouteScheduleCard({
    required this.route,
    required this.selectedRouteId,
    required this.selectedSlotId,
    required this.onSelectSlot,
    required this.onOpenDetails,
  });

  @override
  Widget build(BuildContext context) {
    final stops = route.stops.map((s) => s.name).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNavy.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryNavy,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  route.routeBadge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: onOpenDetails,
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
                child: const Text(
                  'Route Map & Stops >',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.accentBlue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            route.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            route.summaryPath,
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
          ),
          const SizedBox(height: 14),
          Row(
            children: List.generate(stops.length, (i) {
              final isLast = i == stops.length - 1;
              return Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: i == 0 ? 0 : 2,
                            color: AppColors.accentBlue.withValues(alpha: 0.35),
                          ),
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: isLast ? AppColors.primaryNavy : AppColors.accentBlue,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: isLast ? 0 : 2,
                            color: AppColors.accentBlue.withValues(alpha: 0.35),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      stops[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          ...route.schedules.map((slot) {
            final isSelected =
                selectedRouteId == route.id && selectedSlotId == slot.id;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => onSelectSlot(slot),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.successBg.withValues(alpha: 0.55)
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.successText : Colors.transparent,
                      width: isSelected ? 1.4 : 0,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.directions_bus_rounded,
                        color: AppColors.primaryNavy,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slot.departureTime,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primaryNavy,
                              ),
                            ),
                            Text(
                              'Est. Arrival: ${slot.arrivalTime}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'P${route.fare.toInt()}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.successBg,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${slot.seatsLeft} seats left',
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: AppColors.successText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}