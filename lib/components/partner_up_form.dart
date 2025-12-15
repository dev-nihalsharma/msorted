import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:msorted/utils/error_handling/toaster.dart';

class PartnerUpForm extends StatefulWidget {
  const PartnerUpForm({Key? key}) : super(key: key);

  static const routeName = '/partner_with_us/';
  @override
  _PartnerUpFormState createState() => _PartnerUpFormState();
}

class _PartnerUpFormState extends State<PartnerUpForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _contactPersonController = TextEditingController();
  final TextEditingController _gstinController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _businessDescriptionController = TextEditingController();

  @override
  void dispose() {
    _companyNameController.dispose();
    _contactPersonController.dispose();
    _gstinController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _businessDescriptionController.dispose();
    super.dispose();
  }

  Future<bool> _submitToGoogleForm(Map<String, String> formData) async {
    // https://docs.google.com/forms/d/e/1FAIpQLSekvDQ4RszTjmQYGTppnO4lSYVoJmYMAWLeV81J9n39sS4bXA/viewform?usp=pp_url&entry.301756887=ABC&entry.711499235=1234&entry.1665596420=John+Doe&entry.1045711120=Mobile+Number&entry.1110700807=Address&entry.1300487965=Description
    final String formUrl =
        "https://docs.google.com/forms/d/e/1FAIpQLSekvDQ4RszTjmQYGTppnO4lSYVoJmYMAWLeV81J9n39sS4bXA/formResponse";

    print(formUrl);

    final Map<String, String> mapData = {
      'entry.301756887': formData['companyName']!,
      'entry.711499235': formData['gstin']!,
      'entry.1665596420': formData['contactPerson']!,
      'entry.1045711120': formData['phone']!,
      'entry.1110700807': formData['address']!,
      'entry.1300487965': formData['businessDescription']!,
    };

    final response = await http.post(
      Uri.parse(formUrl),
      body: mapData,
    );

    if (response.statusCode == 200 || response.statusCode == 302) {
      return true;
    } else {
      print('Error submitting form: ${response.body}');
      return false;
    }
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final partnerData = {
      'companyName': _companyNameController.text,
      'contactPerson': _contactPersonController.text,
      'gstin': _gstinController.text,
      'email': _gstinController.text,
      'phone': _phoneController.text,
      'address': _addressController.text,
      'businessDescription': _businessDescriptionController.text,
    };

    try {
      bool isSubmitted = await _submitToGoogleForm(partnerData);

      if (!isSubmitted) {
        Toaster.error('Failed to Submit form');
        return;
      }
    } catch (e) {
      Toaster.error('Failed to Submit form');
      return;
    }

    Toaster.snackBarSuccess(
        context, 'We\'ll review your submission and contact you within 48 hours.', 'Thank You!');

    // Clear form
    _formKey.currentState!.reset();
    _companyNameController.clear();
    _contactPersonController.clear();
    _gstinController.clear();
    _phoneController.clear();
    _addressController.clear();
    _businessDescriptionController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Partner With Us'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _companyNameController,
                        decoration: const InputDecoration(
                          labelText: 'Company Name *',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your company name';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _contactPersonController,
                        decoration: const InputDecoration(
                          labelText: 'Your Name *',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _gstinController,
                  decoration: const InputDecoration(
                    labelText: 'GSTIN *',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your GSTIN';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number *',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Company Address *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your company address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _businessDescriptionController,
                  decoration: const InputDecoration(
                    alignLabelWithHint: true,
                    labelText: 'What does your company do/sell? *',
                    border: OutlineInputBorder(),
                    hintText: 'Please describe your business and products/services',
                  ),
                  maxLines: 5,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your business description';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: _submitForm, // Only enable if the form is valid
                    child: const Text(
                      'Submit',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                      'Your data will be sent to our team for review. We will contact you within 48 hours.',
                      style: Theme.of(context).textTheme.labelMedium,
                      textAlign: TextAlign.center),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
