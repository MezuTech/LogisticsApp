import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:slide_to_act/slide_to_act.dart';

class OnboardPage extends StatelessWidget {
  const OnboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(
                height: 330.h,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30.r),
                  ),
                  child: Transform.flip(
                    flipX: true,
                    child: Image.asset("assets/images/truckBG.png",
                        fit: BoxFit.cover),
                  ),
                ),
              ),
              Gap(15.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25.h),
                child: Text(
                  "Easy, Fast and Secure Reliable Delivery Excellence.",
                  textAlign: TextAlign.center,
                  style: AppTypography.headline2,
                ),
              ),
              Gap(50.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.0),
                child: SlideAction(
                  height: 70.h,
                  sliderButtonIconPadding: 15.h,
                  outerColor: AppPallete.mutedGrey.withAlpha(130),
                  innerColor: AppPallete.primaryOrangeAccent,
                  sliderButtonYOffset: 5.h,
                  alignment: Alignment.center,
                  sliderRotate: false,
                  submittedIcon: Icon(
                    Icons.check,
                    color: AppPallete.successGreen,
                  ),
                  onSubmit: () {
                    Navigator.pushNamed(context, '/signup');
                    return null;
                  },
                  sliderButtonIcon: Icon(
                    Icons.check,
                    color: AppPallete.white,
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Gap(80.w),
                        Text(
                          "Slide to signup",
                          style: AppTypography.button.copyWith(
                            fontSize: 14.5.sp,
                          ),
                        ),
                        Gap(15.h),
                        Padding(
                          padding: EdgeInsets.only(left: 5.h),
                          child: CircleAvatar(
                            radius: 20.h,
                            backgroundColor: AppPallete.mutedGrey,
                            child: Icon(
                              Icons.check,
                              color: AppPallete.white,
                              size: 20.h,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomSheet: Container(
            height: 35.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppPallete.darkBackground,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(50.r),
              ),
            ),
            child: Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: "Already have account?",
                  children: [
                    TextSpan(
                      text: " ",
                    ),
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushNamed(context, '/login');
                        },
                      text: "Login",
                      style: AppTypography.body.copyWith(
                        color: AppPallete.primaryOrangeAccent,
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}
