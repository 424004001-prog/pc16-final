import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/uride_brand_widgets.dart';
import 'location_picker_screen.dart';

class HomeScreen extends StatelessWidget {
  final String? pickupLocation;
  final String destination;
  final ValueChanged<String?> onPickupChanged;
  final ValueChanged<String> onDestinationChanged;
  final VoidCallback onSearchRoutes;
  final ValueChanged<int> onQuickTabJump;

  const HomeScreen({
    super.key,
    required this.pickupLocation,
    required this.destination,
    required this.onPickupChanged,
    required this.onDestinationChanged,
    required this.onSearchRoutes,
    required this.onQuickTabJump,
  });

  Future<void> _pickPickup(BuildContext context) async {
    final chosen = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => PickupLocationScreen(currentPickup: pickupLocation),
      ),
    );
    if (chosen != null) {
      onPickupChanged(chosen);
    }
  }

  Future<void> _pickDestination(BuildContext context) async {
    final chosen = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => DestinationPickerScreen(selectedDestination: destination),
      ),
    );
    if (chosen != null) {
      onDestinationChanged(chosen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFD9EBFC),
            AppColors.background,
          ],
          stops: [0.0, 0.35],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good Day,\nStudent!',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primaryNavy,
                          height: 1.12,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Where are you going today?',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Morning shuttles departing on schedule.'),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: AppColors.primaryNavy,
                      size: 26,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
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
                  children: [
                    _SelectorTile(
                      icon: Icons.location_on_rounded,
                      iconColor: AppColors.primaryNavy,
                      label: 'Pickup Location',
                      value: pickupLocation ?? 'Select Location',
                      isPlaceholder: pickupLocation == null,
                      onTap: () => _pickPickup(context),
                    ),
                    const SizedBox(height: 12),
                    _SelectorTile(
                      icon: Icons.location_on_outlined,
                      iconColor: AppColors.accentBlue,
                      label: 'Destination',
                      value: destination,
                      isPlaceholder: false,
                      onTap: () => _pickDestination(context),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: onSearchRoutes,
                      child: const Text('Search Routes'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _QuickActionCard(
                    icon: Icons.assignment_outlined,
                    label: 'My Bookings',
                    onTap: () => onQuickTabJump(2),
                  ),
                  const SizedBox(width: 10),
                  _QuickActionCard(
                    icon: Icons.directions_bus_outlined,
                    label: 'Buses',
                    onTap: () => onQuickTabJump(1),
                  ),
                  const SizedBox(width: 10),
                  _QuickActionCard(
                    icon: Icons.calendar_today_outlined,
                    label: 'Schedules',
                    onTap: () => onQuickTabJump(1),
                  ),
                  const SizedBox(width: 10),
                  _QuickActionCard(
                    icon: Icons.payments_outlined,
                    label: 'Fare',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Standard student fare: ₱15 per ride.')),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFC8E2FA), Color(0xFFEAF3FC)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Safe Rides\nfor Students',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryNavy,
                              height: 1.15,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Convenient, Affordable,\nReliable',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textMuted,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const URideShuttleGraphic(height: 82),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectorTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final bool isPlaceholder;
  final VoidCallback onTap;

  const _SelectorTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.isPlaceholder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isPlaceholder ? FontWeight.w400 : FontWeight.w700,
                      color: isPlaceholder ? AppColors.textMuted : AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primaryNavy, size: 22),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryNavy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}