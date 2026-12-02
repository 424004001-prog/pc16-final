import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'available_routes_screen.dart';
import 'bookings_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;
  String? _pickupLocation;
  String _destination = 'NTC Main';
  ShuttleRoute? _selectedRoute;
  ScheduleSlot? _selectedSchedule;
  final List<BookingRecord> _bookings = List<BookingRecord>.from(MockData.bookings);

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onPickupChanged(String? pickup) {
    setState(() => _pickupLocation = pickup);
  }

  void _onDestinationChanged(String dest) {
    setState(() => _destination = dest);
  }

  void _openAvailableRoutes({bool requirePickup = true}) {
    if (requirePickup && (_pickupLocation == null || _pickupLocation!.trim().isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a pickup location first.')),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AvailableRoutesScreen(
          pickupLocation: _pickupLocation ?? 'Divisoria - KP Tower',
          destination: _destination,
          initialRoute: _selectedRoute,
          initialSchedule: _selectedSchedule,
          onSelectionUpdated: (route, slot) {
            setState(() {
              _selectedRoute = route;
              _selectedSchedule = slot;
            });
          },
          onBookingCreated: (BookingRecord newBooking) {
            setState(() {
              _bookings.insert(0, newBooking);
              _currentIndex = 2;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        pickupLocation: _pickupLocation,
        destination: _destination,
        onPickupChanged: _onPickupChanged,
        onDestinationChanged: _onDestinationChanged,
        onSearchRoutes: () => _openAvailableRoutes(requirePickup: true),
        onQuickTabJump: (tabIndex) {
          if (tabIndex == 1) {
            _openAvailableRoutes(requirePickup: false);
          } else {
            setState(() => _currentIndex = tabIndex);
          }
        },
      ),
      AvailableRoutesScreen(
        pickupLocation: _pickupLocation ?? 'Divisoria - KP Tower',
        destination: _destination,
        initialRoute: _selectedRoute,
        initialSchedule: _selectedSchedule,
        showBackButton: false,
        onSelectionUpdated: (route, slot) {
          setState(() {
            _selectedRoute = route;
            _selectedSchedule = slot;
          });
        },
        onBookingCreated: (BookingRecord newBooking) {
          setState(() {
            _bookings.insert(0, newBooking);
            _currentIndex = 2;
          });
        },
      ),
      BookingsScreen(
        bookings: _bookings,
        onBookingsChanged: () => setState(() {}),
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x140B4A82),
              blurRadius: 12,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primaryNavy,
          unselectedItemColor: AppColors.textMuted,
          selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          unselectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_on_outlined),
              activeIcon: Icon(Icons.location_on_rounded),
              label: 'Routes',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              activeIcon: Icon(Icons.assignment_rounded),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}