import 'package:my_finance/core/styles/app_assets.dart';
import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_icon.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeUserHeader extends StatelessWidget {
  const WelcomeUserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 24.r,
          backgroundImage: const AssetImage(AppAssets.profile),
        ),
        const WidthSpace(11),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Welcome back',
              style: AppTextStyles.grey12w500,
            ),
            Text(
              'Mohamed Saqr',
              style: AppTextStyles.black16w600.copyWith(fontSize: 18),
            )
          ],
        ),
        const Spacer(),
        CustomIcon(
          icon: Icons.notifications,
          iconColor: AppColors.primary,
          onPressed: () {},
        ),
      ],
    );
  }
}
