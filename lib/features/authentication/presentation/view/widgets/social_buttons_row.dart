import 'package:my_finance/features/authentication/presentation/view/widgets/social_button.dart';
import 'package:flutter/material.dart';
import 'package:my_finance/core/styles/app_assets.dart';

class SocialButtonsRow extends StatelessWidget {
  const SocialButtonsRow(
      {super.key,
      required this.onFacebookTap,
      required this.onGoogleTap,
      required this.onAppleTap});

  final VoidCallback onFacebookTap;
  final VoidCallback onGoogleTap;
  final VoidCallback onAppleTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SocialButton(
          onTap: onFacebookTap,
          iconPath: AppAssets.facebookIconSvg,
        ),
        SocialButton(
          onTap: onGoogleTap,
          iconPath: AppAssets.googleIconSvg,
        ),
        SocialButton(
          onTap: onAppleTap,
          iconPath: AppAssets.appleIconSvg,
        ),
      ],
    );
  }
}
