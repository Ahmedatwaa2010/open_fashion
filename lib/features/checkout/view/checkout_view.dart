import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/features/checkout/view/place_order.dart';
import 'package:open_fashion/features/checkout/widgets/cart_widget.dart';
import 'package:open_fashion/features/checkout/widgets/checkout_btn.dart';
import 'package:open_fashion/features/checkout/widgets/header.dart';
import 'package:open_fashion/shared/custom_appbar.dart';
import 'package:open_fashion/shared/custom_text.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({
    super.key,
    required this.image,
    required this.descreption,
    required this.price,
    required this.name,
  });
  final String image;
  final String descreption;
  final int price;
  final String name;

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  int selectedQty=1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(isBlac: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Header(title: "CHECK OUT"),
            Gap(20),
            CartWidget(
              qty: selectedQty,
              image: widget.image,
              name: widget.name,
              price: widget.price,
              descp: widget.descreption,
              onChanged: (v){
                setState(() {
                  selectedQty = v;
                });
              },
            ),
            promo(),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: "Est. Total".toUpperCase(),
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                  ),
                  CustomText(
                    text: "${widget.price * selectedQty}",
                    color: Colors.red.shade300,
                    fontSize: 21,
                  ),
                ],
              ),
            ),
            Gap(20),
            CheckoutBtn(
              isSvgg: true,
              title: "Checkout",
              onTab:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlaceOrder(
                        image: widget.image,
                        name: widget.name,
                        desc: widget.descreption,
                        qty: selectedQty,
                        price: widget.price,
                        total: widget.price * selectedQty,
                      ),
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget promo() {
  return Column(
    children: [
      Gap(20),
      Divider(),
      Gap(20),
      Row(
        children: [
          SvgPicture.asset("assets/svgs/promo.svg", width: 28),
          Gap(20),
          CustomText(text: "ADD Promo Code", color: Colors.black),
        ],
      ),
      Gap(20),
      Divider(),
      Gap(20),
      Row(
        children: [
          SvgPicture.asset("assets/svgs/delivery.svg", width: 25),
          Gap(20),
          CustomText(text: "Delivery", color: Colors.black),
          Spacer(),
          CustomText(text: "FREE", color: Colors.black),
          Gap(5),
        ],
      ),
      Gap(10),
      Divider(),
    ],
  );
}
