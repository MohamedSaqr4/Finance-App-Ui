import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:my_finance/core/styles/app_colors.dart';
import 'package:my_finance/core/widgets/spacer.dart';
import 'package:my_finance/features/home/presentation/view/widgets/item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemCardCarousel extends StatefulWidget {
  const ItemCardCarousel({super.key});

  @override
  State<ItemCardCarousel> createState() => _ItemCardCarouselState();
}

class _ItemCardCarouselState extends State<ItemCardCarousel> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                activeIndex = index;
              });
            },
            scrollPhysics: const BouncingScrollPhysics(),
            height: 263.h,
            padEnds: false,
            viewportFraction: 0.7,
            enlargeCenterPage: true,
            enlargeFactor: 0.25,
          ),
          items: const [
            ItemCard(
              cardName: 'Visa Gold',
              balance: '12,500 EGP',
              cardNumber: '**** 1234',
              expiryDate: '10/26',
              cardColor: AppColors.primary,
            ),
            ItemCard(
              cardName: 'MasterCard',
              balance: '8,750 EGP',
              cardNumber: '**** 5678',
              expiryDate: '06/25',
              cardColor: Colors.teal,
            ),
            ItemCard(
              cardName: 'X Card',
              balance: '20,100 EGP',
              cardNumber: '**** 9012',
              expiryDate: '11/27',
              cardColor: Colors.indigo,
            ),
          ],
        ),
        const HeightSpace(16),
        DotsIndicator(
          dotsCount: 3,
          position: activeIndex.toDouble(),
          decorator: DotsDecorator(
            size: const Size.square(9.0),
            activeSize: const Size(18.0, 9.0),
            activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0)),
          ),
        )
      ],
    );
  }
}
