import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/shared/custom_text.dart';
class Header extends StatelessWidget {
  const Header({super.key, required this.title,  });
  final String title ;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(50),
        CustomText(text: title.toUpperCase(),  fontFamily: "TenorSans", fontSize: 22, fontWeight: FontWeight.w400,leeterSpacing: 4,),
        Gap(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 120),
          child: Image.asset("assets/svgs/line.png",color: Colors.black,),
        ),
        Gap(20)

      ],
    );
  }
}
