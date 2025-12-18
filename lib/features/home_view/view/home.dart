import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/shared/custom_appbar.dart';
import 'package:open_fashion/features/home_view/widgets/home_banner.dart';
import 'package:open_fashion/features/home_view/widgets/home_info.dart';
import 'package:open_fashion/features/home_view/widgets/product_item.dart';
import '../../../shared/color.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppbar(isBlac: true),
      body: Stack(
        children: [
          Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: SvgPicture.asset("assets/texts/10.svg")),
          Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: SvgPicture.asset("assets/texts/October.svg")),
          Positioned(
              top: 85,
              left: 0,
              right: 0,
              child: SvgPicture.asset("assets/texts/Collection.svg")),
          SingleChildScrollView(
            child: Column(
              children: [
                Gap(110),
                ProductItem(),
                Gap(40),
                HomeBanner(),
                Gap(40),
                HomeInfo(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
