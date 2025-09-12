import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/custom_text_field.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/custom_back_button.dart';

class CreateNewPasswordView extends StatefulWidget {
  const CreateNewPasswordView({super.key});

  @override
  State<CreateNewPasswordView> createState() => _CreateNewPasswordViewState();
}

class _CreateNewPasswordViewState extends State<CreateNewPasswordView> {
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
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
                    'Create new password',
                    style: AppTextStyles.heading,
                  ),
                  const HeightSpace(10),
                  Text(
                    'Your new password must be unique from those previously used.',
                    style: AppTextStyles.grey12w500.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                  const HeightSpace(32),
                  CustomTextFormField(
                    hintText: 'New Password',
                    controller: newPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your new password';
                      }
                      return null; // Add more validation if needed
                    },
                  ),
                  const HeightSpace(15),
                  CustomTextFormField(
                    hintText: 'Confirm Password',
                    controller: confirmPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != newPasswordController.text) {
                        return 'Passwords do not match';
                      }
                      return null; // Add more validation if needed
                    },
                  ),
                  const HeightSpace(38),
                  CustomButton(
                    text: 'Reset Password',
                    onPressed: () {
                      context.push(AppRoutes.passwordChanged);
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
