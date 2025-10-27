import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DeliveredCard extends StatelessWidget {
  const DeliveredCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 5.0.h,
      ),
      child: Container(
        width: double.infinity,
        height: 100.h,
        decoration: BoxDecoration(
          color: AppPallete.primaryOrangeAccent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(9.0.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(" #RW3E-78RFE4",
                      style: AppTypography.headline2.copyWith()),

                  // Row for the date,location and arrow
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "27 jan 2025",
                            style: AppTypography.subtitle.copyWith(
                              fontSize: 11.sp,
                              color: AppPallete.white.withAlpha(180),
                            ),
                          ),
                          Gap(5.h),
                          Text(
                            "Gbagada, Lagos",
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppPallete.white,
                            ),
                          ),
                        ],
                      ),
                      Gap(25.w),
                      RichText(
                        text: TextSpan(
                          text: ">",
                          style: AppTypography.subtitle.copyWith(
                            fontSize: 35.sp,
                            color: AppPallete.white.withAlpha(40),
                          ),
                          children: [
                            TextSpan(
                              text: ">",
                              style: AppTypography.subtitle.copyWith(
                                fontSize: 35.sp,
                                color: AppPallete.white.withAlpha(155),
                              ),
                            ),
                            TextSpan(
                              text: ">",
                              style: AppTypography.subtitle.copyWith(
                                fontSize: 35.sp,
                                color: AppPallete.white.withAlpha(180),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 5.0.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 65.w,
                      height: 20.w,
                      decoration: BoxDecoration(
                        color: AppPallete.white,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(2.0.h),
                        child: Text(
                          "Delivered",
                          textAlign: TextAlign.center,
                          style: AppTypography.button.copyWith(
                            fontSize: 11.sp,
                            color: AppPallete.black,
                          ),
                        ),
                      ),
                    ),
                    // column for the date and location
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "28 jan 2025",
                          style: AppTypography.subtitle.copyWith(
                            fontSize: 11.sp,
                            color: AppPallete.white.withAlpha(180),
                          ),
                        ),
                        Gap(5.h),
                        Text(
                          "Somolu, Lagos",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppPallete.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
