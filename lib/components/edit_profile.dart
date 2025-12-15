import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/datasource/auth_remote_datasource.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/error_handling/toaster.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  static const routeName = '/edit_profile';

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final user = context.read<UserCubit>().state;
    _firstnameController.text = user.firstName;
    _lastnameController.text = user.lastName;
    _emailController.text = user.email;
    _phoneController.text = user.mobile;
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final user = context.read<UserCubit>().state;

      Map<String, dynamic> updatedFields = {};

      if (user.firstName != _firstnameController.text) {
        updatedFields['first_name'] = _firstnameController.text;
      }
      if (user.lastName != _lastnameController.text) {
        updatedFields['last_name'] = _lastnameController.text;
      }
      if (user.email != _emailController.text) {
        updatedFields['email'] = _emailController.text;
      }
      if (user.mobile != _phoneController.text) {
        updatedFields['mobile'] = _phoneController.text;
      }

      if (updatedFields.isEmpty) {
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final updatedUser = await AuthRemoteDatasourceImpl().updateUser(updatedFields);
      if (updatedUser != null) {
        context.read<UserCubit>().setUser(updatedUser);
        Toaster.snackBarSuccess(context, 'Profile updated successfully', 'Success');

        Navigator.of(context).pop();
        Navigator.pop(context); // Pop the EditProfilePage and the previous page
      } else {
        Toaster.snackBarError(context, 'Failed to update profile', 'Update Failed');
        setState(() {
          _isLoading = false;
        });
        return;
      }
    } catch (e) {
      Toaster.snackBarError(context, 'Some error occurred while saving changes', 'Failed to save changes');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _firstnameController.dispose();
    _lastnameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: BlocBuilder<UserCubit, User>(
        builder: (context, user) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Text(
                      _firstnameController.text.isNotEmpty ? _firstnameController.text[0].toUpperCase() : "",
                      style: TextStyle(
                        fontSize: 24.0,
                        color: ColorPalate.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _firstnameController,
                    decoration: const InputDecoration(
                      labelText: 'First Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _lastnameController,
                    decoration: const InputDecoration(
                      labelText: 'Last Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    enabled: false,
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Change Number?',
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                            color: ColorPalate.blue,
                            decoration: TextDecoration.underline,
                            decorationColor: ColorPalate.blue)),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _saveProfile,
                      child: Text('Save Changes'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
