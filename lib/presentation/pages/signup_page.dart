import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;

  void _handleSignup() {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });

      // Navigate to home page
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPallete.mediumDarkGrey,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              IconButton(
                icon: Icon(
                  PhosphorIconsRegular.arrowLeft,
                  color: AppPallete.white,
                  size: 24.sp,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              Gap(15.h),

              // Header
              Text(
                'Create Account',
                style: AppTypography.headline1.copyWith(
                  fontSize: 32.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              Text(
                'Sign up to get started with fast delivery',
                style: AppTypography.body.copyWith(
                  color: AppPallete.lightGreyText.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
              Gap(20.h),

              // Full Name Field
              Text(
                'Full Name',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildTextField(
                controller: _nameController,
                hintText: 'Enter your full name',
                icon: PhosphorIconsRegular.user,
              ),
              Gap(15.h),

              // Email Field
              Text(
                'Email Address',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildTextField(
                controller: _emailController,
                hintText: 'Enter your email',
                icon: PhosphorIconsRegular.envelope,
                keyboardType: TextInputType.emailAddress,
              ),
              Gap(15.h),

              // Phone Field
              Text(
                'Phone Number',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildTextField(
                controller: _phoneController,
                hintText: 'Enter your phone number',
                icon: PhosphorIconsRegular.phone,
                keyboardType: TextInputType.phone,
              ),
              Gap(15.h),

              // Password Field
              Text(
                'Password',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildPasswordField(
                controller: _passwordController,
                hintText: 'Create a password',
                isVisible: _isPasswordVisible,
                onToggle: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
              Gap(15.h),

              // Confirm Password Field
              Text(
                'Confirm Password',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              _buildPasswordField(
                controller: _confirmPasswordController,
                hintText: 'Re-enter your password',
                isVisible: _isConfirmPasswordVisible,
                onToggle: () {
                  setState(() {
                    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                  });
                },
              ),
              Gap(15.h),

              // Sign Up Button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleSignup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppPallete.primaryOrangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 24.h,
                          width: 24.w,
                          child: CircularProgressIndicator(
                            color: AppPallete.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Sign Up',
                          style: AppTypography.button.copyWith(
                            color: AppPallete.white,
                            fontSize: 16.sp,
                          ),
                        ),
                ),
              ),
              Gap(20.h),

              // Login Link
              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'Already have an account? ',
                    style: AppTypography.body.copyWith(
                      color: AppPallete.lightGreyText.withOpacity(0.7),
                      fontSize: 14.sp,
                    ),
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: AppTypography.body.copyWith(
                          color: AppPallete.primaryOrangeAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushReplacementNamed(context, '/login');
                          },
                      ),
                    ],
                  ),
                ),
              ),
              Gap(10.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppPallete.darkBackground,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(
          color: AppPallete.white,
          fontSize: 14.sp,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppPallete.lightGreyText.withOpacity(0.4),
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(
            icon,
            color: AppPallete.primaryOrangeAccent,
            size: 20.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    required bool isVisible,
    required VoidCallback onToggle,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppPallete.darkBackground,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        obscureText: !isVisible,
        style: TextStyle(
          color: AppPallete.white,
          fontSize: 14.sp,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppPallete.lightGreyText.withOpacity(0.4),
            fontSize: 14.sp,
          ),
          prefixIcon: Icon(
            PhosphorIconsRegular.lock,
            color: AppPallete.primaryOrangeAccent,
            size: 20.sp,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              isVisible
                  ? PhosphorIconsRegular.eye
                  : PhosphorIconsRegular.eyeSlash,
              color: AppPallete.lightGreyText,
              size: 20.sp,
            ),
            onPressed: onToggle,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
