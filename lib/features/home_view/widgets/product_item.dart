import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/features/checkout/view/checkout_view.dart';
import 'package:open_fashion/features/home_view/model/product_model.dart';
import 'package:open_fashion/shared/custom_text.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Image.asset("assets/cover/cover1.png"),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: ProductModel.products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 0,
            childAspectRatio: 0.60,
            crossAxisSpacing: 15,
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) {
            final item = ProductModel.products[index];
            return GestureDetector(
              onTap:  () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CheckoutView(
                    image: item.image,
                    descreption: item.description,
                    price: item.price,
                    name: item.name,
                  ),
                ),
              );
            },
            child: Column(
                children: [
                  Image.asset(item.image, width: 165, height: 220),
                  Gap(10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          text: item.name,
                          fontFamily: "TenorSans",
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),
                      CustomText(
                          text: item.description,
                          color: Color(0xffF9F9F9),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          fontFamily: "TenorSans"),
                      CustomText(
                          text: item.price.toString(),
                          color: Color(0xffDD8560),
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          fontFamily: "TenorSans"),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
