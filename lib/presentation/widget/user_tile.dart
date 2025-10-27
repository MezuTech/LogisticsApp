import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class UserTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final double? space;
  final double? imgScale;
  const UserTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.space,
    this.imgScale,
  });

  @override
  Widget build(BuildContext context) {
    final isSvg = imageUrl.toLowerCase().endsWith('.svg');

    return Row(
      children: [
        CircleAvatar(
          radius: 22.5.r,

          backgroundColor: AppPallete.mutedGrey.withAlpha(100),
          // if image is svg, use SvgPicture, else use AssetImage
          backgroundImage: isSvg
              ? null
              : AssetImage(
                  imageUrl,
                ),
          child: isSvg
              ? Transform.scale(
                  scale: imgScale ?? 0.6.w,
                  child: SvgPicture.asset(
                    imageUrl,
                  ))
              : null,
        ),
        Gap(5.w),
        // user name and change profile text
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTypography.title
                  .copyWith(fontSize: 15.sp, color: AppPallete.white),
            ),
            Text(
              subtitle,
              style: AppTypography.subtitle.copyWith(
                fontSize: 10.sp,
                color: AppPallete.white.withAlpha(100),
              ),
            ),
            Gap(space ?? 0.h),
          ],
        )
      ],
    );
  }
}
