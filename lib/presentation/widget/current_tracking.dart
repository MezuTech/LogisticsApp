import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:aaj_express_app/presentation/widget/current_tracking_prop.dart';
import 'package:aaj_express_app/presentation/widget/map_sider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CurrentTracking extends StatelessWidget {
  const CurrentTracking({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
        width: double.infinity,
        height: 173.h,
        decoration: BoxDecoration(
          color: AppPallete.darkBackground,
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
      Align(alignment: Alignment.centerRight, child: MapSider()),
      Container(
        width: 170.w,
        height: 173.h,
        decoration: BoxDecoration(
          color: AppPallete.darkBackground,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child:
            // main tracking row
            Row(
          children: [
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    bottomLeft: Radius.circular(20.r),
                  ),
                  onTap: () {
                    Navigator.of(context).pushNamed("/track");
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 10.h,
                      top: 10.h,
                      bottom: 10.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Current Tracking",
                            style: AppTypography.title.copyWith(
                              fontSize: 13.sp,
                              color: AppPallete.white.withAlpha(180),
                            )),
                        Gap(7.h),
                        Text("#WE6K-78RFE4",
                            style: AppTypography.title.copyWith(
                              fontSize: 20.sp,
                              color: AppPallete.white,
                            )),
                        Gap(5.h),
                        CurrentTrackingProp(
                            smallHeader: "Current location",
                            fontSize: 11.5.sp,
                            bodyText: "Gbagada Lagos",
                            iconUrl: "assets/images/location info.svg"),
                        Gap(5.h),
                        CurrentTrackingProp(
                            smallHeader: "Status",
                            fontSize: 11.5.sp,
                            bodyText: "in transit",
                            iconHeight: 12.h,
                            gap: 10.w,
                            iconUrl: "assets/images/transit.svg"),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      Positioned(
        height: 173.h,
        left: 165.w,
        child: Container(
          height: double.infinity,
          width: 45.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              stops: [
                0.1,
                0.2,
                0.3,
                0.5,
                0.6,
                0.7,
                0.8,
                0.9,
                0.95,
              ],
              colors: [
                AppPallete.darkBackground,
                AppPallete.darkBackground.withAlpha(230),
                AppPallete.darkBackground.withAlpha(195),
                AppPallete.darkBackground.withAlpha(180),
                AppPallete.darkBackground.withAlpha(165),
                AppPallete.darkBackground.withAlpha(145),
                AppPallete.darkBackground.withAlpha(130),
                AppPallete.darkBackground.withAlpha(95),
                AppPallete.darkBackground.withAlpha(50),
              ],
            ),
          ),
        ),
      ),
    ]);
  }
}
