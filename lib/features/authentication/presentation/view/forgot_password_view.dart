import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/auth_footer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/custom_back_button.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/custom_text_field.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final TextEditingController emailController = TextEditingController();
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
                  CustomBackButton(onTap: () => context.pop()),
                  const HeightSpace(28),
                  Text(
                    'Forgot Password?',
                    style: AppTextStyles.heading,
                  ),
                  const HeightSpace(10),
                  SizedBox(
                    child: Text(
                      'Don\'t worry! It occurs. Please enter the email address linked with your account.',
                      style: AppTextStyles.grey12w500.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                  const HeightSpace(32),
                  CustomTextFormField(
                    hintText: 'Enter Your email',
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
                  const HeightSpace(38),
                  CustomButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.push(AppRoutes
                            .otpVerification); // Navigate to create new password view
                      }
                    },
                    text: 'Send Code',
                  ),
                  const HeightSpace(361),
                  AuthFooter(
                    prefixText: 'Remembered password?',
                    actionText: 'Login Now',
                    onTap: () {
                      context.pop(); // Example route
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
