import 'package:flutter/material.dart';
import 'package:msorted/utils/device/device_utilities.dart';

Widget _buildContactTile({
  required IconData icon,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) {
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(vertical: 8),
    leading: CircleAvatar(
      radius: 25,
      backgroundColor: Colors.blue.withOpacity(0.1),
      child: Icon(
        icon,
        color: Colors.blue,
      ),
    ),
    title: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: Text(subtitle),
    onTap: onTap,
  );
}

class ContactUs extends StatelessWidget {
  const ContactUs({Key? key}) : super(key: key);

  static const routeName = '/contact/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContactTile(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'contact@moneymerchants.com',
              onTap: () => DeviceUtilities.launchUrlFromApp('mailto:contact@moneymerchants.com'),
            ),
            _buildContactTile(
              icon: Icons.phone,
              title: 'Phone',
              subtitle: '+91 8867582248',
              onTap: () => DeviceUtilities.launchUrlFromApp('tel:+918867582248'),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 20),
            _buildSocialMediaSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialMediaSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Connect With Us',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialIcon(context, Icons.facebook, Colors.blue, () {}),
            _buildSocialIcon(context, Icons.chat, Colors.green, () {}),
            _buildSocialIcon(context, Icons.telegram, Colors.blue, () {}),
            _buildSocialIcon(context, Icons.business_center, Colors.purple, () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(BuildContext context, IconData icon, Color color, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: InkWell(
        onTap: onTap,
        child: CircleAvatar(
          radius: 25,
          backgroundColor: color,
          child: Icon(icon, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}
