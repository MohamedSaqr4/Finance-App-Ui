import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/custom_text_field.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/auth_footer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/custom_back_button.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/divider_with_text.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/social_buttons_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});
  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeightSpace(12),
                CustomBackButton(onTap: () => context.go(AppRoutes.onboarding)),
                const HeightSpace(28),
                SizedBox(
                  child: Text(
                    'Hello! Register to get started',
                    style: AppTextStyles.heading,
                  ),
                ),
                const HeightSpace(32),
                CustomTextFormField(
                  hintText: 'Username',
                  controller: userNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your username';
                    }
                    return null;
                  },
                ),
                const HeightSpace(15),
                CustomTextFormField(
                  hintText: 'email',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                const HeightSpace(15),
                CustomTextFormField(
                  hintText: 'Password',
                  controller: passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    } else if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const HeightSpace(15),
                CustomTextFormField(
                  hintText: 'Confirm Password',
                  controller: confirmPasswordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'confirm password';
                    } else if (value != passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const HeightSpace(30),
                CustomButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      context.push(AppRoutes.home);
                    }
                  },
                  text: 'Register',
                ),
                const HeightSpace(35),
                const DividerWithText(
                  text: 'Or Register with',
                ),
                const HeightSpace(20),
                SocialButtonsRow(
                    onFacebookTap: () {},
                    onGoogleTap: () {},
                    onAppleTap: () {}),
                const HeightSpace(155),
                AuthFooter(
                    prefixText: 'Already have an account?',
                    actionText: 'Login Now',
                    onTap: () {
                      context.replace(AppRoutes.login);
                    }),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
