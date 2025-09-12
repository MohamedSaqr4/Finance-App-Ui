import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/features/all_cards/presentation/view/all_cards_view.dart';
import 'package:my_finance/features/home/presentation/view/home_view.dart';
import 'package:my_finance/features/profile/presentation/view/profile_view.dart';
import 'package:my_finance/features/statistic/presentation/view/statistic_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MainNavigationViews extends StatefulWidget {
  const MainNavigationViews({super.key});

  @override
  State<MainNavigationViews> createState() => _MainNavigationViewsState();
}

class _MainNavigationViewsState extends State<MainNavigationViews> {
  int currentIndex = 0;
  List<Widget> views = [
    const HomeView(),
    const StatisticView(),
    const Center(child: Text('add sth')),
    const AllCardsView(),
    const ProfileView(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: views[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.gray,
        elevation: 0.0,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.house,
              size: 25.sp,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.chartSimple,
              size: 25.sp,
            ),
            label: 'statistics',
          ),
          BottomNavigationBarItem(
              icon: Container(
                height: 48.h,
                width: 48.w,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: AppColors.primary),
                child: Icon(
                  Icons.add,
                  color: AppColors.white,
                  size: 30.sp,
                ),
              ),
              label: ''),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.wallet,
              size: 25.sp,
            ),
            label: 'my card',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
              size: 30.sp,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
