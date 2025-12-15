import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      'আপনাকে স্বাগতম। রাজশাহী সিটি অ্যাপসের উন্নতির জন্য আপনার মতামত দিন',
      'নতুন সেবা যোগ করা হয়েছে: হোম ডেলিভারি',
      'বিশেষ অফার: সকল কেনাকাটায় ১০% ছাড়!',
      'জরুরী নোটিশ: সার্ভার রক্ষণাবেক্ষণের জন্য অ্যাপটি কিছুক্ষণের জন্য अनुपलब्ध থাকবে',
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ListTile(
            leading: const Icon(Icons.notifications_active_outlined, color: Colors.teal),
            title: Text(notifications[index]),
            subtitle: Text('${index + 1} ঘণ্টা আগে'),
            onTap: () {},
          ),
        );
      },
    );
  }
}
