import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_assets.dart';
import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/custom_icon.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/profile/presentation/view/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeightSpace(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomIcon(icon: Icons.arrow_back, onPressed: () {}),
                    Text(
                      'My Profile',
                      style: AppTextStyles.black16w600.copyWith(fontSize: 16),
                    ),
                    CustomIcon(
                      icon: FontAwesomeIcons.penToSquare,
                      onPressed: () {},
                    )
                  ],
                ),
                const HeightSpace(39),
                Center(
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundImage: const AssetImage(AppAssets.profile),
                  ),
                ),
                const HeightSpace(9),
                const CustomTextField(
                    labelText: 'Full Name', initialValue: 'Mohamed Saqr'),
                const HeightSpace(16),
                const CustomTextField(
                  labelText: 'Email',
                  initialValue: 'Mohamedsaqr@gmail.com',
                ),
                const HeightSpace(16),
                const CustomTextField(
                    labelText: 'Phone Number', initialValue: '01225594870'),
                const HeightSpace(16),
                const CustomTextField(
                    labelText: 'Adress', initialValue: 'Zagazig,Egypt'),
                const HeightSpace(32),
                CustomButton(
                  text: 'Logout',
                  onPressed: () {
                    context.go(AppRoutes.login);
                  },
                  buttonColor: AppColors.red,
                  borderSideColor: AppColors.red,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
