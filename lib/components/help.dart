import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({Key? key}) : super(key: key);

  static const routeName = '/help/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildHelpSection(
            'What is Money Merchants?',
            'Money Merchants is a finance management app that helps you track expenses, manage budgets, and get insights into your spending habits.',
          ),
          _buildHelpSection(
            'How do I add a new transaction?',
            'Tap the "+" button on the home screen, select the transaction type, enter the amount, category, and any notes, then tap "Save".',
          ),
          _buildHelpSection(
            'Can I set budget limits?',
            'Yes! Go to the Budget section, tap "Create Budget", select a category, set your monthly limit, and save to start tracking your spending against your budget.',
          ),
          _buildHelpSection(
            'How do I generate reports?',
            'Navigate to the Reports tab, select your desired time period and report type (spending by category, income vs. expenses, etc.), and the app will generate detailed visualizations.',
          ),
          _buildHelpSection(
            'Is my data secure?',
            'We use industry-standard encryption to protect your financial data. Your information is stored securely and never shared with third parties without your consent.',
          ),
          _buildContactSection(context),
        ],
      ),
    );
  }

  Widget _buildHelpSection(String question, String answer) {
    return Card(
      color: Colors.white,
      shape: Border(
        bottom: BorderSide(
          color: Colors.grey.shade300,
          width: 1.0,
        ),
      ),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(answer),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      color: Colors.white,
      shape: Border(
        bottom: BorderSide(
          color: Colors.grey.shade300,
          width: 1.0,
        ),
      ),
      elevation: 0,
      child: ExpansionTile(
        title: const Text(
          'How can I contact Money Merchants?',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'You can reach our support team through:',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () => _makePhoneCall('+918867582248'),
                  child: Row(
                    children: const [
                      Icon(Icons.phone, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'Mobile: +91 88675 82248',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: () => _sendEmail('contact@moneymerchants.com'),
                  child: Row(
                    children: const [
                      Icon(Icons.email, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'Email: contact@moneymerchants.com',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> _sendEmail(String email) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }
}
