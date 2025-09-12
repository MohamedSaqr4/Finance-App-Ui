import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_assets.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PasswordChangedView extends StatelessWidget {
  const PasswordChangedView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(
                    AppAssets.successIconSvg,
                    width: 100.w,
                    height: 100.h,
                  ),
                  SvgPicture.asset(
                    AppAssets.checkmarkIconSvg,
                    width: 47.w,
                    height: 36.5.h,
                  ),
                ],
              ),
              const HeightSpace(35),
              Text(
                'Password Changed!',
                style: AppTextStyles.heading,
              ),
              const HeightSpace(8),
              SizedBox(
                width: 246.w,
                height: 46.h,
                child: Text(
                  'Your password has been changed successfully',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.grey12w500.copyWith(
                    fontSize: 16,
                  ),
                ),
              ),
              const HeightSpace(40),
              CustomButton(
                text: 'Back to Login',
                onPressed: () {
                  context.go(AppRoutes.login);
                },
              )
            ],
          ),
        ),
      ),
    )));
  }
}
