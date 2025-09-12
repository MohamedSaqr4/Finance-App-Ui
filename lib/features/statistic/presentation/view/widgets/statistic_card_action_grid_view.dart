import 'package:my_finance/features/home/presentation/view/widgets/action_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class StatisticCardActionGridView extends StatelessWidget {
  StatisticCardActionGridView({super.key});

  final List<Map<String, dynamic>> actions = [
    {
      'title': '15000 Eg',
      'subtitle': 'Income',
      'icon': FontAwesomeIcons.download,
    },
    {
      'title': '3000 EG',
      'subtitle': 'Outcome',
      'icon': FontAwesomeIcons.upload,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8.sp,
        crossAxisSpacing: 16.sp,
        childAspectRatio: 156 / 140, // (width / height)
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return ActionCard(
          title: action['title'],
          subtitle: action['subtitle'],
          icon: action['icon'],
          onTap: () {},
        );
      },
    );
  }
}
