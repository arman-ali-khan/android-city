import 'package:flutter/material.dart';
import 'package:myapp/home_screen.dart';
import 'package:myapp/notification_screen.dart';
import 'package:myapp/profile_screen.dart';
import 'package:myapp/support_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0; // Start with the home screen

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    SupportScreen(),
    NotificationScreen(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.asset('assets/images/logo.png', height: 40),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black54),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'হোম',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.headset_mic),
            label: 'সাপোর্ট',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'নোটিফিকেশন',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'প্রোফাইল',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildDrawer() {
    final menuItems = [
      {'icon': Icons.person_outline, 'title': 'প্রোফাইল আপডেট করুন'},
      {'icon': Icons.home_outlined, 'title': 'হোম'},
      {'icon': Icons.card_giftcard, 'title': 'প্যাকেজ কিনুন'},
      {'icon': Icons.history, 'title': 'পেমেন্ট হিস্টোরি'},
      {'icon': Icons.campaign_outlined, 'title': 'বিজ্ঞাপন দিন'},
      {'icon': Icons.notifications_outlined, 'title': 'নোটিফিকেশন'},
      {'icon': Icons.contact_support_outlined, 'title': 'যোগাযোগ করুন'},
      {'icon': Icons.logout, 'title': 'লগ আউট'},
    ];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.teal,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 30, color: Colors.teal),
                ),
                const SizedBox(height: 10),
                Text(
                  'Robiul Islam',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
                ),
                Text(
                  'robiul@example.com',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          ...menuItems.map((item) {
            return ListTile(
              leading: Icon(item['icon'] as IconData, color: Colors.black54),
              title: Text(item['title'] as String),
              onTap: () {
                Navigator.pop(context);
                if (item['title'] == 'হোম') {
                  _onItemTapped(0);
                } else if (item['title'] == 'যোগাযোগ করুন') {
                  _onItemTapped(1);
                } else if (item['title'] == 'নোটিফিকেশন') {
                  _onItemTapped(2);
                } else if (item['title'] == 'প্রোফাইল আপডেট করুন') {
                  _onItemTapped(3);
                } 
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}
