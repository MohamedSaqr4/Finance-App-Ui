import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;

  const ActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        height: 140.h,
        width: 156.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: const Color(0xffE3E9ED), width: 1.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: 48.h,
              width: 48.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: const Color(0xffECF1F6),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: 20,
                color: AppColors.primary,
              ),
            ),
            Text(
              title,
              style: AppTextStyles.black16w600,
              textAlign: TextAlign.center,
            ),
            Text(
              subtitle,
              style: AppTextStyles.grey12w500,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
