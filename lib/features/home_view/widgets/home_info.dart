import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:ionicons/ionicons.dart';

import 'package:open_fashion/shared/custom_text.dart';

class HomeInfo extends StatelessWidget {
  const HomeInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      color: Colors.white,
      child: Column(
        children: [
          Gap(50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Ionicons.logo_instagram,weight: 24,),
              Gap(20),
              Icon(Ionicons.logo_twitter,weight: 24,),
              Gap(20),
              Icon(Ionicons.logo_youtube,weight: 30,),




            ],
          ),
          Gap(30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 120),
            child: Image.asset("assets/svgs/line.png",color: Colors.black,),
          ),
          CustomText(text: "support@openui.design\n"
              "      +60 825 876\n"
              "08:00 - 22:00 - Everyday",fontWeight: FontWeight.w400,fontFamily: "TenorSans",fontSize: 19,),
          Gap(30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 120),
            child: Image.asset("assets/svgs/line.png",color: Colors.black,),
          ),
          Gap(30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 51),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "About",fontWeight: FontWeight.w400,fontFamily: "TenorSans",fontSize: 19,),
                CustomText(text: "Contact",fontWeight: FontWeight.w400,fontFamily: "TenorSans",fontSize: 19,),
                CustomText(text: "Blog",fontWeight: FontWeight.w400,fontFamily: "TenorSans",fontSize: 19,)


              ],
            ),
          ),
          Spacer(),
          Container(
            width: double.infinity,
            height: 60,
            color: Colors.grey.shade300,
            child: Center(child: CustomText(text: "Copyright© OpenUI All Rights Reserved.",fontWeight: FontWeight.w400,fontFamily: "TenorSans",fontSize: 14,)),
          )
        ],
      ),
    );
  }
}
