import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'dashboard_page.dart';
import 'customers_page.dart';
import 'delivery_page.dart';
import 'invoices_page.dart';
import 'profile_page.dart';

class MainScreen extends StatefulWidget {
  final String userName;
  const MainScreen({required this.userName, Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [
    DashboardPage(),
    CustomersPage(),
    DeliveryPage(),
    InvoicesPage(),
    ProfilePage(),
  ];

  static final List<String> _titles = [
    "Dashboard",
    "Customers",
    "Delivery",
    "Invoices",
    "Profile",
  ];

  void _onNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isHome = _selectedIndex == 0;

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [kPrimaryColor, kPrimaryColor.withOpacity(0.85)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          isHome
              ? "Good Morning, ${widget.userName}"
              : _titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey[600],
            onTap: _onNavTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            items: [
              _navBarItem(Icons.home, "Home", 0),
              _navBarItem(Icons.people, "Customers", 1),
              _navBarItem(Icons.local_shipping, "Delivery", 2),
              _navBarItem(Icons.receipt_long, "Invoices", 3),
              _navBarItem(Icons.person, "Profile", 4),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _navBarItem(IconData icon, String label, int index) {
    bool isActive = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? kPrimaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: isActive ? Colors.white : Colors.grey[600]),
      ),
      label: label,
    );
  }
}
