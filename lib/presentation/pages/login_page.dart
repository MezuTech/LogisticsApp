import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  bool _rememberMe = false;

  void _handleLogin() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill in all fields'),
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
                'Welcome Back!',
                style: AppTypography.headline1.copyWith(
                  fontSize: 32.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              Text(
                'Login to continue your delivery journey',
                style: AppTypography.body.copyWith(
                  color: AppPallete.lightGreyText.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
              Gap(20.h),

              // Email Field
              Text(
                'Email Address',
                style: AppTypography.title.copyWith(
                  fontSize: 14.sp,
                  color: AppPallete.white,
                ),
              ),
              Gap(8.h),
              Container(
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(
                    color: AppPallete.white,
                    fontSize: 14.sp,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter your email',
                    hintStyle: TextStyle(
                      color: AppPallete.lightGreyText.withOpacity(0.4),
                      fontSize: 14.sp,
                    ),
                    prefixIcon: Icon(
                      PhosphorIconsRegular.envelope,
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
              Container(
                decoration: BoxDecoration(
                  color: AppPallete.darkBackground,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  style: TextStyle(
                    color: AppPallete.white,
                    fontSize: 14.sp,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter your password',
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
                        _isPasswordVisible
                            ? PhosphorIconsRegular.eye
                            : PhosphorIconsRegular.eyeSlash,
                        color: AppPallete.lightGreyText,
                        size: 20.sp,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                  ),
                ),
              ),
              Gap(13.h),

              // Remember Me & Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: Checkbox(
                          value: _rememberMe,
                          onChanged: (value) {
                            setState(() {
                              _rememberMe = value ?? false;
                            });
                          },
                          fillColor:
                              MaterialStateProperty.resolveWith((states) {
                            if (states.contains(MaterialState.selected)) {
                              return AppPallete.primaryOrangeAccent;
                            }
                            return AppPallete.mutedGrey;
                          }),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ),
                      ),
                      Gap(8.w),
                      Text(
                        'Remember me',
                        style: AppTypography.body.copyWith(
                          color: AppPallete.lightGreyText.withOpacity(0.7),
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      // Handle forgot password
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content:
                              Text('Forgot password functionality coming soon'),
                          backgroundColor: AppPallete.primaryOrangeAccent,
                        ),
                      );
                    },
                    child: Text(
                      'Forgot Password?',
                      style: AppTypography.body.copyWith(
                        color: AppPallete.primaryOrangeAccent,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(15.h),

              // Login Button
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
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
                          'Login',
                          style: AppTypography.button.copyWith(
                            color: AppPallete.white,
                            fontSize: 16.sp,
                          ),
                        ),
                ),
              ),
              Gap(20.h),

              // Divider with OR
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: AppPallete.mutedGrey.withOpacity(0.3),
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'OR',
                      style: AppTypography.body.copyWith(
                        color: AppPallete.lightGreyText.withOpacity(0.5),
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: AppPallete.mutedGrey.withOpacity(0.3),
                      thickness: 1,
                    ),
                  ),
                ],
              ),
              Gap(20.h),

              // Social Login Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialButton(
                    icon: PhosphorIconsRegular.googleLogo,
                    label: 'Google',
                  ),
                  Gap(16.w),
                  _buildSocialButton(
                    icon: PhosphorIconsRegular.appleLogo,
                    label: 'Apple',
                  ),
                ],
              ),
              Gap(20.h),

              // Sign Up Link
              Align(
                alignment: Alignment.bottomCenter,
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: AppTypography.body.copyWith(
                      color: AppPallete.lightGreyText.withOpacity(0.7),
                      fontSize: 14.sp,
                    ),
                    children: [
                      TextSpan(
                        text: 'Sign Up',
                        style: AppTypography.body.copyWith(
                          color: AppPallete.primaryOrangeAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushReplacementNamed(context, '/signup');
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

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
  }) {
    return Container(
      width: 140.w,
      height: 50.h,
      decoration: BoxDecoration(
        color: AppPallete.darkBackground,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppPallete.mutedGrey.withOpacity(0.3),
        ),
      ),
      child: TextButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$label login coming soon'),
              backgroundColor: AppPallete.primaryOrangeAccent,
            ),
          );
        },
        icon: Icon(
          icon,
          color: AppPallete.white,
          size: 20.sp,
        ),
        label: Text(
          label,
          style: TextStyle(
            color: AppPallete.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
