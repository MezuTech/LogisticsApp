import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class CurrentTrackingProp extends StatelessWidget {
  final String smallHeader;
  final String bodyText;
  final String iconUrl;
  final double? fontSize;
  final double? bodyFontSize;
  final double? iconWidth;
  final double? iconHeight;
  final double? gap;
  const CurrentTrackingProp({
    super.key,
    required this.smallHeader,
    required this.bodyText,
    required this.iconUrl,
    this.fontSize,
    this.bodyFontSize,
    this.iconWidth,
    this.iconHeight,
    this.gap,
  });

  @override
  Widget build(BuildContext context) {
    final isSVG = iconUrl.toLowerCase().endsWith('.svg');
    return SizedBox(
      width: 160.w,
      height: 45.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            smallHeader,
            style: AppTypography.subtitle.copyWith(
              fontSize: fontSize,
              color: AppPallete.white.withAlpha(100),
            ),
          ),
          Gap(5.h),
          Row(
            children: [
              isSVG
                  ? SvgPicture.asset(
                      iconUrl,
                      width: iconWidth ?? 15.w,
                      height: iconHeight ?? 15.h,
                    )
                  : Image.asset(
                      iconUrl,
                      width: iconWidth ?? 15.w,
                      height: iconHeight ?? 15.h,
                    ),
              Gap(gap ?? 5.w),
              Text(bodyText,
                  style: AppTypography.body.copyWith(
                    fontSize: bodyFontSize ?? 12.sp,
                    color: AppPallete.white,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
