import 'package:flutter/material.dart';

import '../../../shared/custom_text.dart';
import '../view/place_order.dart';

class ShippingInfo extends StatelessWidget {
  const ShippingInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: "Shipping Method".toUpperCase(),
          color: Colors.black38,
          fontSize: 16,
        ),
        customContainer("Pickup at store", Icons.keyboard_arrow_down, true),

      ],
    );
  }
}
