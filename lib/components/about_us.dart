import 'package:flutter/material.dart';
import 'package:msorted/utils/device/device_utilities.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({Key? key}) : super(key: key);

  static const routeName = '/about/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo and company name
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      'assets/images/logo.png', // Update with your actual logo path
                      height: 120,
                      width: 120,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.account_balance,
                        size: 120,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Money Merchants',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your Financial Partner',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // About section
            const Text(
              'About Our Company',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Money Merchants is a financial services company dedicated to providing innovative solutions to help you manage your finances efficiently. Our mission is to empower individuals and businesses with simple yet powerful financial tools.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 40),

            // Contact information
            const Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildContactTile(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'contact@moneymerchants.com',
              onTap: () => DeviceUtilities.launchUrlFromApp('mailto:contact@moneymerchants.com'),
            ),
            _buildContactTile(
              icon: Icons.phone,
              title: 'Phone',
              subtitle: '+91 88675 82248',
              onTap: () => DeviceUtilities.launchUrlFromApp('tel:+918867582248'),
            ),
            _buildContactTile(
              icon: Icons.location_on,
              title: 'Location',
              subtitle: '902, Block 2, Bengaluru Urban, PIN 560035',
              onTap: () => DeviceUtilities.launchUrlFromApp(
                  'https://maps.google.com/?q=902,+Block+2,+Bengaluru+Urban,+PIN+560035'),
            ),

            const SizedBox(height: 40),

            // Version information
            Center(
              child: Column(
                children: const [
                  Text(
                    'App Version',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '1.0.0',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    '© 2025 Money Merchants. All rights reserved.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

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
}
