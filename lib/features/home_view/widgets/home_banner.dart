import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/features/home_view/model/category_model.dart';
import 'package:open_fashion/shared/custom_text.dart';



class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            CustomText(
              text: "You May Also Like",
              fontSize: 30,
              fontWeight: FontWeight.w400,
              fontFamily: "TenorSans",
              color: Colors.white,
            ),
            Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100),
              child: Image.asset("assets/svgs/line.png"),
            ),
          ],
        ),
Gap(40),
        SizedBox(
          height: 340,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: CategoryModel.categorys.length,
              itemBuilder: (context, index) {
                final category = CategoryModel.categorys[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(category.image,
                          height: 300, width: 254),
                      Gap(10),
                      CustomText(
                        text: category.title,
                        fontFamily: "TenorSans",
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
