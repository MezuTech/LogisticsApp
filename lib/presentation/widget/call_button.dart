import 'package:aaj_express_app/core/themes/app_pallete.dart';
import 'package:aaj_express_app/core/themes/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CallButton extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  const CallButton({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 45.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppPallete.primaryOrangeAccent,
        ),
        child: Center(
            child: Text(
          text,
          style: AppTypography.body.copyWith(
            fontWeight: FontWeight.w600,
          ),
        )),
      ),
    );
  }
}
