import 'package:my_finance/core/styles/app_assets.dart';
import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ItemCard extends StatelessWidget {
  final String? cardName;
  final String? balance;
  final String? cardNumber;
  final String? expiryDate;
  final Color? cardColor;
  final double? height;
  final double? width;

  const ItemCard({
    super.key,
    this.cardName,
    this.balance,
    this.cardNumber,
    this.expiryDate,
    this.cardColor,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: height ?? 263.h,
          width: width ?? 207.w,
          decoration: BoxDecoration(
            color: cardColor ?? AppColors.primary,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        Positioned(
          left: 0,
          bottom: 0,
          child: SvgPicture.asset(
            AppAssets.layer1,
            height: 150.h,
            width: 150.w,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          left: 0,
          bottom: -8,
          child: SvgPicture.asset(
            AppAssets.layer2,
            height: 220.h,
            width: 200.w,
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          top: 24.h,
          left: 24.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cardName ?? 'Card Name',
                style: AppTextStyles.grey12w500.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              HeightSpace(57.h),
              Text(
                'Balance',
                style: AppTextStyles.grey12w500.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.white,
                ),
              ),
              const HeightSpace(8),
              Text(
                balance ?? '0.00 EGP',
                style: AppTextStyles.darkGrey14w600.copyWith(
                  fontSize: 24.sp,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 24.w,
          bottom: 24.h,
          child: Text(
            cardNumber ?? '**** 0000',
            style: AppTextStyles.grey12w500.copyWith(
              fontSize: 16.sp,
              color: AppColors.white,
            ),
          ),
        ),
        Positioned(
          right: 24.w,
          bottom: 24.h,
          child: Text(
            expiryDate ?? 'MM/YY',
            style: AppTextStyles.grey12w500.copyWith(
              fontSize: 12.sp,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
