import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import '../../../shared/custom_text.dart';
class CheckoutBtn extends StatelessWidget {
  const CheckoutBtn({super.key, required this.onTab, required this.isSvgg, required this.title});

  final Function()? onTab;
  final String title ;
  final bool  isSvgg ;


  @override
  Widget build(BuildContext context) {
    bool isSvg = isSvgg;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: GestureDetector(
            onTap: onTab,
            child: Container(
              height: 56,
              width: double.infinity,

              decoration: BoxDecoration(
                  color: Colors.black
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  isSvg
                      ? SvgPicture.asset("assets/svgs/shopping bag.svg")
                      : SizedBox.shrink(),
                  Gap(15),
                  CustomText(text: title.toUpperCase(),color: Colors.white,fontSize: 20,)
                ],
              ),
            ),
          ),
        ),
        Gap(20),
      ],
    );
  }
}
