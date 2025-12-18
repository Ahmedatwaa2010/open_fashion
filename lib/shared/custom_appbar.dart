import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/shared/color.dart';
class CustomAppbar extends StatelessWidget implements PreferredSizeWidget
{
  const CustomAppbar({super.key, required this.isBlac});
  final bool isBlac;
  @override
  Size get preferredSize => Size.fromHeight(100);
@override
  Widget build(BuildContext context) {
   bool  isblack = isBlac;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: AppBar(
        scrolledUnderElevation : 0,
        backgroundColor: isblack ?  AppColors.primary : Colors.white,
        leading: SvgPicture.asset("assets/svgs/Menu.svg",color: isblack ? Colors.white  : AppColors.primary,),
        leadingWidth: 20,
        title: SvgPicture.asset("assets/logo/logo-bg.svg",width:78.08494567871094 ,height: 40,color: isblack ? Colors.white  : AppColors.primary,),
        centerTitle: true,
        actionsPadding:
        EdgeInsetsGeometry.all(10),
        actions: [
          SvgPicture.asset("assets/svgs/Search.svg",color: isblack ? Colors.white  : AppColors.primary,),
          Gap(15),
          SvgPicture.asset("assets/svgs/shopping bag.svg",color: isblack ? Colors.white  : AppColors.primary,),
        ],
      ),
    );
  }
}