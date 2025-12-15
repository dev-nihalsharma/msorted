import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  static const String routeName = '/privacy_policy/';

  const PrivacyPolicyPage({Key? key}) : super(key: key);

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      );

  Widget _sectionContent(List<String> lines) => Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lines
              .map((line) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Text(
                      line,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ))
              .toList(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Privacy Policy'),
            const Text(
              'Last Updated: October 2025',
              style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 16),
            const Text(
              'mSorted respects your privacy and is committed to protecting your personal and financial information.',
              style: TextStyle(fontSize: 16),
            ),
            _sectionTitle('1. Information We Collect'),
            _sectionContent([
              '- Personal details: name, email, contact, and demographic data',
              '- Financial data: account balances, bill payments, and transaction metadata',
              '- Device data: IP address, OS, and app usage analytics',
            ]),
            _sectionTitle('2. How We Use Your Information'),
            _sectionContent([
              '- To provide goal and bill management services',
              '- To generate AI-based recommendations',
              '- To comply with regulatory and DLT requirements',
              '- To improve app experience and security',
            ]),
            _sectionTitle('3. Data Sharing'),
            _sectionContent([
              'We never sell or share your data. Information may be shared only with regulated financial institutions, payment gateways, or government-authorized systems for processing purposes.',
            ]),
            _sectionTitle('4. Security Measures'),
            _sectionContent([
              'Your data is encrypted in transit and at rest using AES-256 protocols. Access is role-restricted and monitored.',
            ]),
            _sectionTitle('5. AI & Automation'),
            _sectionContent([
              'AI features operate within Indian legal frameworks and are designed to enhance financial literacy. No decisions are made without your consent.',
            ]),
            _sectionTitle('6. User Rights'),
            _sectionContent([
              'You can request data access, correction, or deletion by contacting contact@moneymerchants.in.',
            ]),
            _sectionTitle('7. Data Retention'),
            _sectionContent([
              'We retain your data only for as long as necessary to fulfill legal and service requirements.',
            ]),
            _sectionTitle('8. Updates to Policy'),
            _sectionContent([
              'We may revise this Privacy Policy from time to time. Updates will be notified through the app.',
            ]),
            const SizedBox(height: 24),
            const Text(
              'For any questions or requests regarding your data, please contact contact@moneymerchants.in.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
