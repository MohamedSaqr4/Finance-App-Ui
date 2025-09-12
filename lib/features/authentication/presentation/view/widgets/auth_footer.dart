import 'package:flutter/material.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/styles/app_colors.dart';

class AuthFooter extends StatelessWidget {
  final String prefixText;
  final String actionText;
  final VoidCallback onTap;

  const AuthFooter({
    super.key,
    required this.prefixText,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          prefixText,
          style: AppTextStyles.subtitle.copyWith(color: AppColors.primary),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(
            actionText,
            style: AppTextStyles.darkBlue15w700,
          ),
        ),
      ],
    );
  }
}
