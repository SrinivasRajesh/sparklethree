import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/string_constants.dart';
import '../widgets/custom_text_field.dart';
import '../../../../core/constants/app_constants.dart';
import 'home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dobController = TextEditingController();
  final _mobileController = TextEditingController();
  final _otpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _addressController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _otpSent = false;
  bool _otpVerified = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dobController.dispose();
    _mobileController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    if (_otpVerified) return;
    
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  void _sendOtp() {
    if (_mobileController.text.length == 10) {
      setState(() {
        _otpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(StringConstants.otpSentMessage)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(StringConstants.enterValidMobile)),
      );
    }
  }

  void _verifyOtp() {
    if (_otpController.text == AppConstants.staticOtp) {
      setState(() {
        _otpVerified = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(StringConstants.otpVerifySuccess)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(StringConstants.invalidOtp)),
      );
    }
  }

  void _signUp() {
    if (_formKey.currentState!.validate()) {
      if (!_otpVerified) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(StringConstants.verifyOtpFirst)),
        );
        return;
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(StringConstants.accountCreated)),
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(StringConstants.createAccount),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.1),
              Theme.of(context).colorScheme.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: _firstNameController,
                        label: StringConstants.firstName,
                        prefixIcon: Icons.person_outline,
                        validator: (v) => v!.isEmpty ? StringConstants.enterFirstName : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _lastNameController,
                        label: StringConstants.lastName,
                        prefixIcon: Icons.person_outline,
                        validator: (v) => v!.isEmpty ? StringConstants.enterLastName : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _dobController,
                        label: StringConstants.dob,
                        prefixIcon: Icons.calendar_today,
                        readOnly: true,
                        onTap: () => _selectDate(context),
                        validator: (v) => v!.isEmpty ? StringConstants.selectDob : null,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            flex: 3,
                            child: CustomTextField(
                              controller: _mobileController,
                              label: StringConstants.mobileNumber,
                              prefixIcon: Icons.phone_android,
                              keyboardType: TextInputType.number,
                              readOnly: _otpVerified,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              validator: (v) {
                                if (v == null || v.isEmpty) return StringConstants.enterMobile;
                                if (v.length != 10) return StringConstants.mobile10Digits;
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(80, 52),
                              ),
                              onPressed: _otpVerified ? null : _sendOtp,
                              child: Text(_otpSent ? StringConstants.resendOtp : StringConstants.sendOtp),
                            ),
                          ),
                        ],
                      ),
                      if (_otpSent) ...[
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              flex: 3,
                              child: CustomTextField(
                                controller: _otpController,
                                label: StringConstants.verifyOtp,
                                prefixIcon: Icons.security,
                                keyboardType: TextInputType.number,
                                readOnly: _otpVerified,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(4),
                                ],
                                validator: (v) {
                                  if (v == null || v.isEmpty) return StringConstants.enterOtp;
                                  if (v.length != 4) return StringConstants.otp4Digits;
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(80, 52),
                                  backgroundColor: Colors.green,
                                ),
                                onPressed: _otpVerified ? null : _verifyOtp,
                                child: Text(_otpVerified ? StringConstants.otpVerified : StringConstants.verifyOtp),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _passwordController,
                        label: StringConstants.password,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        isVisible: _isPasswordVisible,
                        onToggleVisibility: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                        validator: (v) => v!.length < 6 ? StringConstants.password6Chars : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _confirmPasswordController,
                        label: StringConstants.confirmPassword,
                        prefixIcon: Icons.lock_reset,
                        isPassword: true,
                        isVisible: _isConfirmPasswordVisible,
                        onToggleVisibility: () => setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
                        validator: (v) => v != _passwordController.text ? StringConstants.passwordsNoMatch : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _addressController,
                        label: StringConstants.address,
                        prefixIcon: Icons.home_outlined,
                        maxLines: 4,
                        validator: (v) => v!.isEmpty ? StringConstants.enterAddress : null,
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: _signUp,
                        child: const Text(StringConstants.signUp),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(StringConstants.alreadyAccount),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text(StringConstants.signIn),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
