import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/auth_footer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/custom_back_button.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/custom_text_field.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/divider_with_text.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/social_buttons_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool isPassword = true;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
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
                  CustomBackButton(
                      onTap: () => context.go(AppRoutes.onboarding)),
                  const HeightSpace(28),
                  SizedBox(
                    child: Text(
                      'Welcome back!\nAgain!',
                      style: AppTextStyles.heading,
                    ),
                  ),
                  const HeightSpace(32),
                  CustomTextFormField(
                    hintText: 'Enter your email',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      // Add more validation if needed
                      return null;
                    },
                  ),
                  const HeightSpace(15),
                  CustomTextFormField(
                    hintText: 'Enter your password',
                    isPassword: isPassword,
                    controller: passwordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                    suffixIcon: IconButton(
                      splashRadius: 20,
                      onPressed: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                      icon: isPassword
                          ? const Icon(
                              Icons.visibility_off_outlined,
                            )
                          : const Icon(Icons.visibility_outlined),
                    ),
                  ),
                  const HeightSpace(15),
                  Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                          onPressed: () =>
                              context.push(AppRoutes.forgotPassword),
                          child: Text('Forgot Password?',
                              style: AppTextStyles.darkGrey14w600))),
                  const HeightSpace(30),
                  CustomButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.push(
                            AppRoutes.mainNavigationView); // Example route
                      }
                    },
                    text: 'Login',
                  ),
                  const HeightSpace(35),
                  const DividerWithText(
                    text: 'Or Login with',
                  ),
                  const HeightSpace(22),
                  SocialButtonsRow(
                    onFacebookTap: () {},
                    onGoogleTap: () {},
                    onAppleTap: () {},
                  ),
                  const HeightSpace(155),
                  AuthFooter(
                    prefixText: 'Don\'t have an account?',
                    actionText: 'Register Now',
                    onTap: () {
                      context.replace(AppRoutes.register); // Example route
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
