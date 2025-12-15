import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              'বিজ্ঞাপন দিন',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Image.asset('assets/images/logo.png', height: 100),
            const SizedBox(height: 10),
            Text(
              'RajshahiCity',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'অ্যাপের মধ্যে যেকোনো প্রতিষ্ঠান বা পণ্যের বিজ্ঞাপন দিন',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),
            _buildContactOptions(context),
            const SizedBox(height: 30),
            const Divider(),
            const Text(
              'বিস্তারিত',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const Divider(),
            const SizedBox(height: 10),
            const Text(
              'শুভেচ্ছা জানাচ্ছি রাজশাহীবাসী আপনাদের। যারা নিজ নিজ প্রতিষ্ঠান এর প্রসার এবং প্রচারের কথা ভাবছেন তাদের জন্য রাজশাহী সিটি App এ রয়েছে ডিজিটাল মার্কেটিং এর সুযোগ। আপনার পণ্যের বা প্রতিষ্ঠানের ব্র্যান্ড ভ্যালু বৃদ্ধির জন্য সুযোগটি গ্রহণ করতে পারবেন। প্রচারেই প্রসার, অধিক মানুষের কাছে নিজের প্রতিষ্ঠানকে পরিচিত করে তোলার জন্য বিজ্ঞাপনের বিকল্প নেই। যতো বেশি বিজ্ঞাপন ততো মানুষ আপনার প্রতিষ্ঠান সম্পর্কে জানতে পারবে। ডিজিটাল মার্কেটিং এর মাধ্যমে রাজশাহী সিটি App এ প্রতিষ্ঠানের ব্যানার দিয়ে বিজ্ঞাপন দিতে পারবেন। যেমন: হাসপাতাল,ডায়াগনস্টিক সেন্টার, রেস্টুরেন্ট দোকান বা শো-রুমের ইত্যাদি বৈধ।',
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactOptions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildContactItem(context, Icons.call, 'কল করুন'),
        const SizedBox(height: 40, child: VerticalDivider(thickness: 1)),
        _buildContactItem(context, Icons.email, 'ই-মেইল করুন'),
        const SizedBox(height: 40, child: VerticalDivider(thickness: 1)),
        _buildContactItem(context, Icons.facebook, 'ফেসবুক'),
      ],
    );
  }

  Widget _buildContactItem(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.teal, size: 30),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}
