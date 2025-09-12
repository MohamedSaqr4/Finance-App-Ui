import 'package:my_finance/core/styles/app_text_styles.dart';
import 'package:my_finance/core/widgets/custom_icon.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/statistic/presentation/view/widgets/dual_barchart.dart';
import 'package:my_finance/features/statistic/presentation/view/widgets/statistic_card_action_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatisticView extends StatelessWidget {
  const StatisticView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeightSpace(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomIcon(icon: Icons.arrow_back, onPressed: () {}),
                    Text(
                      'Reload',
                      style: AppTextStyles.black16w600.copyWith(fontSize: 16),
                    ),
                    CustomIcon(
                      icon: Icons.more_horiz,
                      onPressed: () {},
                    )
                  ],
                ),
                const HeightSpace(39),
                const DualBarChart(),
                const HeightSpace(16),
                StatisticCardActionGridView()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
