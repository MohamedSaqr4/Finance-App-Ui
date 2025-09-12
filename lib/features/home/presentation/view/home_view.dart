import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/home/presentation/view/widgets/card_action_grid_view.dart';
import 'package:my_finance/features/home/presentation/view/widgets/item_card_carousel.dart';
import 'package:my_finance/features/home/presentation/view/widgets/welcome_user_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeightSpace(19),
                const WelcomeUserHeader(),
                const HeightSpace(24),
                const ItemCardCarousel(),
                const HeightSpace(24),
                HomeCardActionGridView(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
