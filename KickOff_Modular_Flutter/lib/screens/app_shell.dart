import 'package:flutter/material.dart';
import '../models/field.dart';
import '../screens/home_page.dart';
import '../screens/fields_page.dart';
import '../screens/history_page.dart';
import '../screens/profile_page.dart';
import '../screens/field_detail_page.dart';
import '../screens/booking_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  final List<Map<String, String>> _bookings = [];

  void _openField(SoccerField field) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FieldDetailPage(
          field: field,
          onBook: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookingPage(
                  field: field,
                  onConfirm: (date, time, payment) {
                    setState(() {
                      _bookings.insert(0, {
                        'name': field.name,
                        'date': date,
                        'time': time,
                        'price': field.price,
                        'payment': payment,
                      });
                    });
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onOpenField: _openField, onSeeAll: () {
        setState(() => _selectedIndex = 1);
      }),
      FieldsPage(onOpenField: _openField),
      HistoryPage(bookings: _bookings),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() => _selectedIndex = value);
        },
        backgroundColor: Colors.white,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_soccer_outlined),
            selectedIcon: Icon(Icons.sports_soccer),
            label: 'Lapangan',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Pesanan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
