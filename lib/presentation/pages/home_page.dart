import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:aaj_express_app/presentation/widget/current_tracking.dart';
import 'package:aaj_express_app/presentation/widget/delivered_card.dart';
import 'package:aaj_express_app/presentation/widget/user_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.only(left: 10.h, right: 10.h, top: 10.h),
            child: Column(
              // big column
              children: [
                //row for user
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // profile container
                    Container(
                      padding: EdgeInsets.all(8.h),
                      width: 160.w,
                      height: 130.w,
                      decoration: BoxDecoration(
                        color: AppPallete.darkBackground,
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          UserTile(
                              title: "Hi, Eric!",
                              subtitle: "Change Profile",
                              imageUrl: "assets/images/profile.jpg"),
                          Gap(10.h),
                          UserTile(
                            title: "Location",
                            subtitle: "Gbagada Lagos",
                            imageUrl: "assets/images/location sharp orange.svg",
                            imgScale: 0.9.w,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        // Tracking container
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/tracking-search');
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.h),
                            width: 160.w,
                            height: 60.w,
                            decoration: BoxDecoration(
                              color: AppPallete.darkBackground,
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                            child: UserTile(
                              title: "Tracking",
                              subtitle: "Track by ID",
                              imageUrl: "assets/images/tracking.png",
                              imgScale: 0.3.w,
                            ),
                          ),
                        ),
                        Gap(6.h),
                        // order container
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/order');
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.h),
                            width: 160.w,
                            height: 60.w,
                            decoration: BoxDecoration(
                              color: AppPallete.darkBackground,
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                            child: UserTile(
                              title: "Order Us",
                              subtitle: "Cargo",
                              imageUrl: "assets/images/truck icon.svg",
                              imgScale: 1.2.w,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Gap(15.h),
                CurrentTracking(),

                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 18.h, horizontal: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recent Shippings",
                        style: AppTypography.title.copyWith(
                          fontSize: 13.sp,
                          color: AppPallete.white.withAlpha(200),
                        ),
                      ),
                      Text(
                        "See All",
                        style: AppTypography.title.copyWith(
                          fontSize: 13.sp,
                          color: AppPallete.white.withAlpha(200),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 300.h,
                  width: double.infinity,
                  child: ListView.builder(
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: DeliveredCard(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
