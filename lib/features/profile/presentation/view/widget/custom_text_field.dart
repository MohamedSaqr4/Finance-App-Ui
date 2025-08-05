import 'package:ecommerce/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String? labelText;
  final String? initialValue;

  const CustomTextField({
    super.key,
    this.labelText,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller =
        TextEditingController(text: initialValue ?? '');

    return TextField(
      controller: controller,
      style: AppTextStyles.black16w600,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 16.h),
        labelText: labelText ?? '',
        labelStyle: AppTextStyles.grey12w500.copyWith(fontSize: 14.sp),
        
      ),
    );
  }
}
