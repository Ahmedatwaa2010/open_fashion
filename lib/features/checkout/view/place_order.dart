import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/features/checkout/view/add_card.dart';
import 'package:open_fashion/features/checkout/widgets/add_address_methode.dart';
import 'package:open_fashion/features/checkout/widgets/cart_widget.dart';
import 'package:open_fashion/features/checkout/widgets/checkout_btn.dart';
import 'package:open_fashion/features/checkout/widgets/header.dart';
import 'package:open_fashion/features/checkout/widgets/shipping_info.dart';
import 'package:open_fashion/shared/custom_appbar.dart';
import 'package:open_fashion/shared/custom_text.dart';
import '../widgets/dialog.dart';
import 'add_address.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.desc,
    required this.total,
    required this.qty,
    required this.price,
  });

  final String image;
  final String name;
  final String desc;
  final int total;
  final int qty;
  final int price;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  dynamic _savedData;
  dynamic _savedCard;
  late int selectedQty;

  @override
  void initState() {
    selectedQty = widget.qty;
    super.initState();
  }

  void _openAddress(BuildContext context) async {
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddAddress()),
    );

    if (addressData != null) {
      setState(() {
        _savedData = addressData;
      });
    }
  }

  void _editAddress() async {
    final newAddress = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddAddress(editData: _savedData)),
    );

    if (newAddress != null) {
      setState(() {
        _savedData = newAddress;
      });
    }
  }

  void _cardMethode() async {
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddCard()),
    );

    if (cardData != null) {
      setState(() {
        _savedCard = cardData;
      });
    }
  }

  void _editCardMethod() async {
    final updatedCard = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddCard(editData: _savedCard)),
    );

    if (updatedCard != null) {
      setState(() {
        _savedCard = updatedCard;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(isBlac: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Header(title: "Place order"),
              _savedCard != null && _savedData != null
                  ? SizedBox.shrink()
                  : CustomText(
                    text: "Shipping address".toUpperCase(),
                    color: Colors.black38,
                    fontSize: 16,
                  ),
              const Gap(12),
          
              ///  address method
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child:
                    _savedData != null
                        ? AddAddressMethode(
                          onTab: _editAddress,
                          savedAddress: _savedData,
                        )
                        : GestureDetector(
                          onTap: () => _openAddress(context),
                          child: customContainer(
                            "Add shipping address",
                            Icons.add,
                            false,
                          ),
                        ),
              ),
              const Gap(20),
              _savedCard != null && _savedData != null
                  ? SizedBox.shrink()
                  : ShippingInfo(),
          
              const Gap(20),
          
              /// payment method
              _savedCard != null && _savedData != null
                  ? SizedBox.shrink()
                  : CustomText(
                    text: "Payment method".toUpperCase(),
                    color: Colors.black38,
                    fontSize: 16,
                  ),


              Gap(10),
              _savedCard != null
                  ? Column(
                    children: [
                      Divider(color: Colors.grey.shade300),
                      const Gap(20),
                      GestureDetector(
                        onTap: _editCardMethod,
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              "assets/svgs/Mastercard.svg",
                              width: 40,
                            ),
                            const Gap(10),
                            const CustomText(
                              text: "Master Card ending",
                              color: Colors.black,
                            ),
                            const Gap(10),
                            CustomText(
                              text:
                                  "••••${_savedCard!['number'].toString().substring(_savedCard!['number'].length - 2)}",
                              color: Colors.black,
                            ),
                            const Spacer(),
                            SvgPicture.asset("assets/svgs/arrow.svg"),
                          ],
                        ),
                      ),
                      const Gap(20),
                      Divider(color: Colors.grey.shade300),
                    ],
                  )
                  : GestureDetector(
                    onTap: _cardMethode,
                    child: customContainer(
                      "select payment method",
                      Icons.keyboard_arrow_down,
                      false,
                    ),
                  ),
              Gap(10),
              _savedData != null && _savedCard != null
                  ? CartWidget(
                qty: selectedQty,
                image: widget.image,
                name: widget.name,
                price: widget.price,
                descp: widget.desc,
                onChanged: (qty) {
                  setState(() {
                    selectedQty = qty;
                  });
                },
              )
                  : SizedBox.shrink(),

              Gap(40),


              /// total && button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const CustomText(
                      text: "Total",
                      fontSize: 25,
                      color: Colors.black,
                    ),
                    CustomText(
                      text: " \$ ${widget.price * selectedQty}",
                      fontSize: 21,
                      color: Colors.redAccent,
                    ),
                  ],
                ),
              ),
              const Gap(20),
              CheckoutBtn(onTab: () {
                showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return Dialog(
                        child: CustomDialog(),
                      );
                    }
                );
              }, isSvgg: true, title: "Place order"),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customContainer(title, icon, isfree) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 20),
    child: Container(
      height: 60,
      decoration: BoxDecoration(
        color: Color(0xffF9F9F9),
        borderRadius: BorderRadius.circular(44),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: title,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xff555555),
            ),
            Spacer(),
            isfree
                ? CustomText(
                  text: "FREE",
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff555555),
                )
                : SizedBox.shrink(),
            Gap(20),
            Icon(icon, color: Colors.grey.shade700),
          ],
        ),
      ),
    ),
  );
}
