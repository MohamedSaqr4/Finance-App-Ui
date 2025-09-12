import 'package:my_finance/features/home/presentation/view/widgets/action_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeCardActionGridView extends StatelessWidget {
  HomeCardActionGridView({super.key});

  final List<Map<String, dynamic>> actions = [
    {
      'title': 'Send Money',
      'subtitle': 'Take acc to acc',
      'icon': FontAwesomeIcons.solidPaperPlane,
    },
    {
      'title': 'Pay the bill',
      'subtitle': 'Lorem ipsum',
      'icon': FontAwesomeIcons.wallet,
    },
    {
      'title': 'Request',
      'subtitle': 'Lorem ipsum',
      'icon': FontAwesomeIcons.solidPaperPlane,
    },
    {
      'title': 'Contact',
      'subtitle': 'Lorem ipsum',
      'icon': FontAwesomeIcons.users,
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
