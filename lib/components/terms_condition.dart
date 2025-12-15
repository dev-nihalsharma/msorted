import 'package:flutter/material.dart';

import 'package:msorted/utils/constants/colors.dart';

class TermsAndConditionsPage extends StatelessWidget {
  static const String routeName = '/terms_and_conditions/';

  const TermsAndConditionsPage({Key? key}) : super(key: key);

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Text(
          title,
          style: TextStyle(
            color: ColorPalate.heading,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      );

  Widget _sectionSubtitle(String subtitle) => Padding(
        padding: const EdgeInsets.only(top: 12.0, bottom: 4.0),
        child: Text(
          subtitle,
          style: TextStyle(
            color: ColorPalate.lightHeading,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      );

  Widget _sectionBody(String body) => Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Text(
          body,
          style: TextStyle(
            color: ColorPalate.subHeading,
            fontSize: 15,
            height: 1.5,
          ),
        ),
      );

  Widget _bulletList(List<String> items) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map((item) => Padding(
                  padding: const EdgeInsets.only(left: 12.0, bottom: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '• ',
                        style: TextStyle(
                          color: ColorPalate.subHeading,
                          fontSize: 15,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                            color: ColorPalate.subHeading,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
            .toList(),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalate.whiteBG,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: ColorPalate.whiteBG,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          children: [
            Center(
              child: Text(
                'mSorted Legal & Policy Document',
                style: TextStyle(
                  color: ColorPalate.heading,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ),
            const SizedBox(height: 8),
            _sectionBody(
                'Company Name: Money Merchants\nWebsite: www.msorted.com\nRegistered Address: Bengaluru, India\nSupport Email: support@msorted.com\nCompliance Email: info@msorted.in'),
            const Divider(height: 32),
            _sectionTitle('A. Frequently Asked Questions (FAQs)'),
            _sectionSubtitle('1. What is mSorted?'),
            _sectionBody(
                'mSorted is a goal-based personal finance app that helps you plan, save, and manage your money intelligently. It offers goal pots, bill payments, spending insights, and AI-driven financial advice—all in one place.'),
            _sectionSubtitle('2. Is mSorted secure to use?'),
            _sectionBody(
                'Yes. mSorted is fully DLT-compliant and follows RBI, NPCI, and data protection regulations in India. All transactions are encrypted and verified.'),
            _sectionSubtitle('3. What are Goal Pots?'),
            _sectionBody(
                'Goal Pots are personalized savings targets—for example, saving for a gadget, car, or home. You can allocate money towards each goal and track your progress visually.'),
            _sectionSubtitle('4. Can I pay utility bills through mSorted?'),
            _sectionBody(
                'Absolutely. You can pay electricity, water, gas, DTH, mobile, and internet bills securely within the app.'),
            _sectionSubtitle('5. How does AI help me manage my money?'),
            _sectionBody(
                'The built-in AI advisor analyzes your income, spending patterns, and upcoming payments to recommend smarter saving and investment strategies.'),
            _sectionSubtitle('6. Is my data shared with anyone?'),
            _sectionBody(
                'No. Your personal and financial data is never sold or shared with third parties without your explicit consent.'),
            _sectionSubtitle('7. Does mSorted connect with my bank accounts?'),
            _sectionBody(
                'Yes. You can link multiple bank accounts securely using regulated APIs for balance and transaction updates.'),
            _sectionSubtitle('8. What happens if I miss a bill payment?'),
            _sectionBody(
                'The app sends proactive reminders and notifications. Late payment penalties depend on the respective service provider.'),
            _sectionSubtitle('9. Can I use mSorted for business or joint goals?'),
            _sectionBody(
                'Yes. Shared goal pots and small business budgeting features are supported (based on verification).'),
            _sectionSubtitle('10. How do I contact support?'),
            _sectionBody(
                'You can reach our support team anytime at support@msorted.com or via in-app chat support.'),
            const Divider(height: 32),
            _sectionTitle('B. Terms and Conditions'),
            _sectionBody('Last Updated: October 2025'),
            _sectionBody(
                'Welcome to mSorted, a product by Money Merchants, India. By accessing or using this application, you agree to be bound by these Terms and Conditions.'),
            _sectionSubtitle('1. Eligibility'),
            _sectionBody(
                'You must be at least 18 years old and legally competent under the Indian Contract Act, 1872, to use this app.'),
            _sectionSubtitle('2. Account Registration'),
            _sectionBody(
                'You are responsible for maintaining confidentiality of your account credentials. Any unauthorized use must be reported immediately.'),
            _sectionSubtitle('3. Services Offered'),
            _sectionBody(
                'mSorted provides goal-based financial management, AI-driven insights, bill payment utilities, and personal budgeting tools. Certain features may require KYC verification as per RBI and NPCI guidelines.'),
            _sectionSubtitle('4. Payments & Transactions'),
            _sectionBody(
                'All transactions processed through the app are subject to applicable service provider and government charges. mSorted does not store card or bank credentials.'),
            _sectionSubtitle('5. Data Accuracy'),
            _sectionBody(
                'Users are responsible for ensuring accuracy of their financial information and linked accounts.'),
            _sectionSubtitle('6. AI Recommendations'),
            _sectionBody(
                'All AI-generated suggestions are advisory in nature and do not constitute legal, investment, or financial advice. Users should verify before acting.'),
            _sectionSubtitle('7. Limitation of Liability'),
            _sectionBody(
                'mSorted shall not be liable for any direct or indirect losses due to service interruptions, inaccurate data, or third-party actions.'),
            _sectionSubtitle('8. Termination'),
            _sectionBody(
                'We may suspend or terminate your access if you violate these Terms or any applicable laws.'),
            _sectionSubtitle('9. Governing Law'),
            _sectionBody(
                'These Terms shall be governed by and construed in accordance with the laws of India, and disputes shall be subject to the jurisdiction of the courts of Bengaluru, Karnataka.'),
            const Divider(height: 32),
            _sectionTitle('C. Privacy Policy'),
            _sectionBody('Last Updated: October 2025'),
            _sectionSubtitle('1. Information We Collect'),
            _bulletList([
              'Personal details: name, email, contact, and demographic data',
              'Financial data: account balances, bill payments, and transaction metadata',
              'Device data: IP address, OS, and app usage analytics',
            ]),
            _sectionSubtitle('2. How We Use Your Information'),
            _bulletList([
              'To provide goal and bill management services',
              'To generate AI-based recommendations',
              'To comply with regulatory and DLT requirements',
              'To improve app experience and security',
            ]),
            _sectionSubtitle('3. Data Sharing'),
            _sectionBody(
                'We never sell or share your data. Information may be shared only with regulated financial institutions, payment gateways, or government-authorized systems for processing purposes.'),
            _sectionSubtitle('4. Security Measures'),
            _sectionBody(
                'Your data is encrypted in transit and at rest using AES-256 protocols. Access is role-restricted and monitored.'),
            _sectionSubtitle('5. AI & Automation'),
            _sectionBody(
                'AI features operate within Indian legal frameworks and are designed to enhance financial literacy. No decisions are made without your consent.'),
            _sectionSubtitle('6. User Rights'),
            _sectionBody(
                'You can request data access, correction, or deletion by contacting contact@moneymerchants.in.'),
            _sectionSubtitle('7. Data Retention'),
            _sectionBody(
                'We retain your data only for as long as necessary to fulfill legal and service requirements.'),
            _sectionSubtitle('8. Updates to Policy'),
            _sectionBody(
                'We may revise this Privacy Policy from time to time. Updates will be notified through the app.'),
            const Divider(height: 32),
            _sectionTitle('D. About Us'),
            _sectionBody(
                'mSorted is a goal-based personal finance and utility management platform developed by Money Merchants, India.\n\nWe are driven by a single mission — to simplify money management for every Indian household and small business through technology, transparency, and trusted AI.'),
            _bulletList([
              'Create and track goal pots',
              'Pay utility bills securely',
              'Receive AI-powered financial insights',
              'Stay compliant with DLT and RBI guidelines',
              'Get personalized alerts and smart recommendations',
            ]),
            _sectionBody('Head Office: Bengaluru, Karnataka, India\nEmail: info@msorted.com'),
            const Divider(height: 32),
            _sectionTitle('E. Compliance & Disclaimers'),
            _sectionSubtitle('1. Legal Compliance'),
            _sectionBody(
                'mSorted operates under Indian laws including the IT Act 2000, Data Protection Rules 2023, and RBI/NPCI digital finance regulations.'),
            _sectionSubtitle('2. Disclaimers'),
            _bulletList([
              'Financial Advice Disclaimer: AI-generated insights are for informational purposes only.',
              'Liability Disclaimer: mSorted is not responsible for losses due to external or technical causes.',
              'Data Disclaimer: All data processed with user consent.',
              'Service Availability: Services may vary regionally.',
            ]),
            _sectionSubtitle('3. Regulatory Note'),
            _sectionBody(
                'mSorted partners with licensed payment aggregators and financial institutions. All DLT communications are verified for authenticity.'),
            _sectionSubtitle('4. Contact Compliance Team'),
            _sectionBody('Email: info@msorted.in\nLocation: Bengaluru, India'),
            const Divider(height: 32),
            _sectionTitle('F. User Consent & AI Advisory Disclosure'),
            _sectionBody('By continuing, you agree and provide consent to the following:'),
            _bulletList([
              'You authorize Money Merchants (mSorted) to collect, process, and securely store your personal, financial, and transactional data for the purpose of providing goal tracking, bill payment, and financial management services. Your data will be processed only as per our Privacy Policy and Terms of Service, in compliance with Indian laws and DLT standards.',
              'You acknowledge that mSorted uses Artificial Intelligence (AI) to analyze your financial patterns and provide advisory suggestions. These insights are for informational purposes only and do not constitute certified financial, legal, or investment advice. You remain solely responsible for any financial decisions made based on AI-generated suggestions.',
              'Certain services (like bill payments or bank connections) are powered by licensed third-party partners and APIs compliant with RBI and NPCI norms. You consent to limited, secure data exchange with such partners for transaction processing.',
              'You agree to receive in-app notifications, SMS, and emails regarding payments, goals, and product updates. All such communications are DLT-verified and sent through registered channels.',
              'You may withdraw consent or request deletion of your data anytime by contacting contact@moneymerchants.in. Doing so may limit or terminate access to certain app features.',
            ]),
            const Divider(height: 32),
            _sectionTitle('G. Short-Form Terms Summary'),
            _sectionBody(
                'Welcome to mSorted by Money Merchants!\n\nBy continuing, you agree to our Terms of Use and Privacy Policy.\n\nmSorted securely manages your financial data to help you track goals, make payments, and receive AI-powered money insights — all in compliance with Indian DLT, RBI, and Data Protection laws.\n\nYour data is encrypted, never sold, and used only to enhance your experience.\n\nYou can withdraw consent anytime via contact@moneymerchants.in.\n\nTap “Agree & Continue” to get started.'),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
