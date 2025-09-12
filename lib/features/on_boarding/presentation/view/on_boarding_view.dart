import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_assets.dart';
import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnBoardingview extends StatelessWidget {
  const OnBoardingview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(children: [
          Image.asset(
            AppAssets.onBoarding,
            height: 570.h,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          const HeightSpace(21),
          CustomButton(
            onPressed: () {
              context.push(AppRoutes.login);
            },
            text: 'Login',
          ),
          const HeightSpace(15),
          CustomButton(
            onPressed: () {
              context.push(AppRoutes.register);
            },
            buttonColor: AppColors.white,
            text: 'Register',
            textColor: AppColors.primary,
          ),
          const HeightSpace(46),
          Text(
            'Continue as a guest',
            style: AppTextStyles.darkBlue15w700
                .copyWith(decoration: TextDecoration.underline),
          ),
        ]),
      ),
    );
  }
}
