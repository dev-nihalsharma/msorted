import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:msorted/authentication/datasource/user_remote_datasource.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/error_handling/toaster.dart';

class CreateAdScreen extends StatefulWidget {
  @override
  _CreateAdScreenState createState() => _CreateAdScreenState();

  static const String routeName = '/mads/create_ad/';
}

class _CreateAdScreenState extends State<CreateAdScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String description = '';
  String link = '';
  int range = 1;
  int days = 1;
  File? thumbnail;
  bool hasCreatedAd = true;
  final picker = ImagePicker();
  bool isSubmitting = false;
  String category = '';

  Future<void> _pickThumbnail() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      // You may want to check image dimensions here
      setState(() {
        thumbnail = File(pickedFile.path);
      });
    }
  }

  int get budget => (range * 10) + (days * 50);
  double get gst => budget * 0.18;
  double get grandTotal => budget + gst;

  @override
  void initState() {
    super.initState();

    fetchHasCreatedAd() async {
      final hasCreatedAd = await UserRemoteDatasourceImpl().getHasCreatedAd();
      if (mounted && hasCreatedAd != null) {
        setState(() {
          this.hasCreatedAd = hasCreatedAd;
        });
      }
    }

    fetchHasCreatedAd();
  }

  Future<void> _submitCreate() async {
    if (_formKey.currentState?.validate() ?? false) {
      if (thumbnail == null) {
        Toaster.error('Please select a thumbnail');
        return;
      }
      _formKey.currentState?.save();

      setState(() {
        isSubmitting = true;
      });
      try {
        // Submit logic here
      } catch (e) {
        print(e);
        Toaster.error('Failed to create ad');
      } finally {
        if (mounted) {
          setState(() {
            isSubmitting = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Campaign')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Title'),
                onSaved: (v) => title = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter title' : null,
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: 'Description'),
                onSaved: (v) => description = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter description' : null,
              ),
              SizedBox(height: 16),
              // DropdownButtonFormField<String>(
              //   decoration: InputDecoration(labelText: 'Category'),
              //   items: [
              //     DropdownMenuItem(value: 'fashion', child: Text('Fashion')),
              //     DropdownMenuItem(value: 'technology', child: Text('Technology')),
              //     DropdownMenuItem(value: 'electronics', child: Text('Electronics')),
              //     DropdownMenuItem(value: 'food', child: Text('Food')),
              //     DropdownMenuItem(value: 'events', child: Text('Events')),
              //     DropdownMenuItem(value: 'other', child: Text('Other')),
              //   ],
              //   onChanged: (value) {
              //     setState(() {
              //       category = value ?? '';
              //     });
              //   },
              //   validator: (value) => value == null ? 'Select category' : null,
              // ),
              // SizedBox(height: 16),
              Text('Thumbnail (2048x1152)', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              thumbnail == null
                  ? ElevatedButton(
                      onPressed: _pickThumbnail,
                      child: Text('Pick Thumbnail'),
                    )
                  : Column(
                      children: [
                        Image.file(
                          thumbnail!,
                          height: 150,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                        TextButton(
                          onPressed: _pickThumbnail,
                          child: Text('Change'),
                        ),
                      ],
                    ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: 'Link'),
                onSaved: (v) => link = v ?? '',
                validator: (v) => v == null || v.isEmpty ? 'Enter link' : null,
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Target Distance Range (km, max 10)'),
                        Slider(
                          value: range.toDouble(),
                          min: 1,
                          max: 10,
                          divisions: 9,
                          label: '$range km',
                          onChanged: (v) => setState(() => range = v.round()),
                        ),
                      ],
                    ),
                  ),
                  Text('$range km'),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Active Days'),
                        Slider(
                          value: days.toDouble(),
                          min: 1,
                          max: 30,
                          divisions: 29,
                          label: '$days days',
                          onChanged: (v) => setState(() => days = v.round()),
                        ),
                      ],
                    ),
                  ),
                  Text('$days days'),
                ],
              ),
              SizedBox(height: 16),
              if (!hasCreatedAd)
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    color: ColorPalate.infoBG,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('New Partner Discount (10%)', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Get New partner discount upto ₹500', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                      ElevatedButton(
                          onPressed: () => {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: ColorPalate.primaryColor,
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
                          child: Text(
                            'Apply',
                            style: TextStyle(color: Colors.white),
                          ))
                    ],
                  ),
                ),
              SizedBox(height: 16),
              ListTile(
                title: Text('Budget'),
                trailing: Text('₹$budget'),
              ),
              ListTile(
                title: Text('GST (18%)'),
                trailing: Text('₹${gst.toStringAsFixed(2)}'),
              ),
              ListTile(
                title: Text('Grand Total'),
                trailing: Text('₹${grandTotal.toStringAsFixed(2)}'),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submitCreate,
                child: Text('Checkout & Create'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
