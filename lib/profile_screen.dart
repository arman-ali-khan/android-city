import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Column(
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 24),
            _buildSupportGrid(context),
            const SizedBox(height: 24),
            _buildMenuList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.tealAccent,
            child: Icon(Icons.person, size: 30, color: Colors.white),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'robiul',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'business',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.teal),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSupportGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          _buildGridItem(context, Icons.support_agent, '২৪ ঘণ্টা\nসাপোর্ট'),
          const SizedBox(width: 10),
          _buildGridItem(context, Icons.android, 'সকল সেবা\nএক অ্যাপে'),
          const SizedBox(width: 10),
          _buildGridItem(context, Icons.favorite_border, 'আমাদের\nসাথে থাকুন'),
        ],
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, IconData icon, String text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.teal.withOpacity(0.5))
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: Colors.teal),
            const SizedBox(height: 8),
            Text(
              text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuList(BuildContext context) {
    final menuItems = [
      {'icon': Icons.person_outline, 'title': 'প্রোফাইল আপডেট করুন'},
      {'icon': Icons.home_outlined, 'title': 'হোম'},
      {'icon': Icons.card_giftcard, 'title': 'প্যাকেজ কিনুন'},
      {'icon': Icons.history, 'title': 'পেমেন্ট হিস্টোরি'},
      {'icon': Icons.campaign_outlined, 'title': 'বিজ্ঞাপন দিন'},
      {'icon': Icons.notifications_outlined, 'title': 'নোটিফিকেশন'},
      {'icon': Icons.contact_support_outlined, 'title': 'যোগাযোগ করুন'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: menuItems.map((item) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.teal.withOpacity(0.5))
            ),
            child: ListTile(
              leading: Icon(item['icon'] as IconData, color: Colors.teal),
              title: Text(item['title'] as String),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {},
            ),
          );
        }).toList(),
      ),
    );
  }
}
