import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DividerWithText extends StatelessWidget {
  const DividerWithText({
    super.key,
    this.text,
  });

  final String? text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Expanded(
          child: Divider(
            color: Color(0xffE8ECF4),
            thickness: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            text ?? '',
            style: AppTextStyles.darkGrey14w600,
          ),
        ),
        const Expanded(
          child: Divider(
            color: Color(0xffE8ECF4),
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
