import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = {
      'স্বাস্থ্য ও সেবা': [
        Service('ডাক্তার', Icons.medical_services_outlined, Colors.lightBlue),
        Service('হাসপাতাল', Icons.local_hospital, Colors.green),
        Service('ডায়াগনস্টিক', Icons.science_outlined, Colors.teal),
        Service('বাসের সময়সূচি', Icons.directions_bus, Colors.orange),
        Service('ট্রেনের সময়সূচি', Icons.train, Colors.red),
        Service('দর্শনীয় স্থান', Icons.location_on, Colors.blueAccent),
      ],
      'বাসস্থান ও জীবনযাপন': [
        Service('বাসা ভাড়া', Icons.house, Colors.brown, isCustomIcon: true, customIconPath: 'assets/images/rent.png'),
        Service('শপিং', Icons.shopping_cart, Colors.pink),
        Service('ফায়ার সার্ভিস', Icons.local_fire_department, Colors.redAccent),
        Service('করিয়ার সার্ভিস', Icons.delivery_dining, Colors.orangeAccent),
        Service('থানা-পুলিশ', Icons.local_police, Colors.indigo),
        Service('আমাদের রাজশাহী', Icons.public, Colors.cyan, isCustomIcon: true, customIconPath: 'assets/images/www.png'),
      ],
    };

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 8),
          _buildBanner(),
          const SizedBox(height: 16),
          _buildNotice(),
          const SizedBox(height: 16),
          Text(
            'সকল সেবা সমূহ',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...services.entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    entry.key,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                _buildServiceGrid(context, entry.value),
                const SizedBox(height: 16),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      height: 150,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage('assets/images/banner.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildNotice() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.teal.withOpacity(0.5)),
      ),
      child: const Row(
        children: [
          Icon(Icons.notifications_active_outlined, color: Colors.teal),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'নোটিশ: আপনাকে স্বাগতম। রাজশাহী সিটি অ্যাপসের উন্নতির জন্য...',
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceGrid(BuildContext context, List<Service> services) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.0,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return _buildServiceItem(context, services[index]);
      },
    );
  }

  Widget _buildServiceItem(BuildContext context, Service service) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          service.isCustomIcon
              ? Image.asset(service.customIconPath!, height: 32)
              : Icon(service.icon, size: 32, color: service.color),
          const SizedBox(height: 8),
          Text(
            service.name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class Service {
  final String name;
  final IconData? icon;
  final Color color;
  final bool isCustomIcon;
  final String? customIconPath;

  Service(this.name, this.icon, this.color, {this.isCustomIcon = false, this.customIconPath});
}
