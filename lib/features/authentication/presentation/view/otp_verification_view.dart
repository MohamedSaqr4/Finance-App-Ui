import 'package:my_finance/core/routes/app_routes.dart';
import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_button.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/auth_footer.dart';
import 'package:my_finance/features/authentication/presentation/view/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationView extends StatelessWidget {
  OtpVerificationView({super.key});
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeightSpace(12),
              CustomBackButton(onTap: () => context.pop()),
              const HeightSpace(32),
              Text(
                "OTP Verification",
                style: AppTextStyles.heading,
              ),
              const HeightSpace(10),
              Text(
                "Enter the verification code we just sent on your email address.",
                style: AppTextStyles.grey12w500.copyWith(
                  fontSize: 16.sp,
                ),
              ),
              const HeightSpace(32),
              PinCodeTextField(
                appContext: context,
                length: 4,
                animationType: AnimationType.fade,
                keyboardType: TextInputType.number,
                controller: otpController,
                textStyle: AppTextStyles.heading.copyWith(
                  fontSize: 22.sp,
                ),
                enableActiveFill:
                    true, //to can change the color of the field when it is selected
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8.r),
                  fieldHeight: 60.h,
                  fieldWidth: 70.w,
                  borderWidth: 1,
                  selectedColor:
                      AppColors.primary, //color of border when selected
                  selectedFillColor:
                      AppColors.white, //color of field when selected
                  activeColor: AppColors
                      .primary, // color of border when afinished typing
                  activeFillColor:
                      AppColors.white, // color of fill when finished typing
                  inactiveColor: const Color(
                      0xffE8ECF4), // color of border when not selected
                  inactiveFillColor: const Color(
                      0xffF7F8F9), // color of fill when not selected
                ),
              ),
              const HeightSpace(24),
              CustomButton(
                text: 'Verify',
                onPressed: () {
                  if (otpController.text.length < 4) {
                  } else {
                    context.push(AppRoutes.createNewPassword);
                  }
                  ; // Navigate to create new password view
                },
              ),
              const Spacer(),
              AuthFooter(
                  prefixText: 'Didn’t received code?',
                  actionText: 'Resend',
                  onTap: () {}),
              const HeightSpace(26)
            ],
          ),
        ),
      ),
    );
  }
}
