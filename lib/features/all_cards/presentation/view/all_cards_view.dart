import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_icon.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/home/presentation/view/widgets/item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllCardsView extends StatelessWidget {
  const AllCardsView({super.key});
  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                const HeightSpace(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomIcon(icon: Icons.arrow_back, onPressed: () {}),
                    Text(
                      'All Cards',
                      style: AppTextStyles.black16w600.copyWith(fontSize: 16),
                    ),
                    CustomIcon(
                      icon: Icons.more_horiz,
                      onPressed: () {},
                    )
                  ],
                ),
                const HeightSpace(16),
                ItemCard(
                  width: width,
                  cardName: 'Visa Gold',
                  balance: '12,500 EGP',
                  cardNumber: '**** 1234',
                  expiryDate: '10/26',
                  cardColor: AppColors.primary,
                ),
                const HeightSpace(24),
                ItemCard(
                  width: width,
                  cardName: 'MasterCard',
                  balance: '8,750 EGP',
                  cardNumber: '**** 5678',
                  expiryDate: '06/25',
                  cardColor: Colors.teal,
                ),
                const HeightSpace(24),
                ItemCard(
                  width: width,
                  cardName: 'X Card',
                  balance: '20,100 EGP',
                  cardNumber: '**** 9012',
                  expiryDate: '11/27',
                  cardColor: Colors.indigo,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
