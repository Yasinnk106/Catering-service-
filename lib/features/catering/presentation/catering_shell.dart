import 'package:caterflow_app/features/catering/application/booking_draft.dart';
import 'package:caterflow_app/features/catering/presentation/screens/booking_flow_screen.dart';
import 'package:caterflow_app/features/catering/presentation/screens/home_screen.dart';
import 'package:caterflow_app/features/catering/presentation/screens/menu_screen.dart';
import 'package:caterflow_app/features/catering/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class CateringShell extends StatefulWidget {
  const CateringShell({
    super.key,
    required this.displayName,
    required this.email,
    required this.onSignOut,
  });

  final String displayName;
  final String email;
  final VoidCallback onSignOut;

  @override
  State<CateringShell> createState() => _CateringShellState();
}

class _CateringShellState extends State<CateringShell> {
  final BookingDraft _draft = BookingDraft();
  int _selectedIndex = 0;

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openMenu() => _selectTab(1);

  void _openBooking([int step = 0]) {
    _draft.jumpToStep(step);
    _selectTab(2);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFFBF6), Color(0xFFFFF4E7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            HomeScreen(
              draft: _draft,
              onExploreMenu: _openMenu,
              onStartBooking: _openBooking,
            ),
            MenuScreen(draft: _draft, onReviewBooking: () => _openBooking(1)),
            BookingFlowScreen(draft: _draft),
            ProfileScreen(
              draft: _draft,
              displayName: widget.displayName,
              email: widget.email,
              onResumeBooking: _openBooking,
              onSignOut: widget.onSignOut,
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_mosaic_outlined),
            selectedIcon: Icon(Icons.auto_awesome_mosaic_rounded),
            label: 'Events',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined),
            selectedIcon: Icon(Icons.restaurant_menu_rounded),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            selectedIcon: Icon(Icons.event_note_rounded),
            label: 'Booking',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
