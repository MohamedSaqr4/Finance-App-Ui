import 'package:my_finance/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? borderColor;
  final Color? iconColor;
  final double? borderRedius;
  const CustomBackButton({
    Key? key,
    this.onTap,
    this.borderColor,
    this.iconColor,
    this.borderRedius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 41.h,
      width: 41.w,
      decoration: BoxDecoration(
        border: Border.all(
          color: borderColor ?? const Color(0xffE8ECF4),
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(borderRedius ?? 12.r),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRedius ?? 12.r),
        onTap: onTap,
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(right: 2.w),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: iconColor ?? AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
