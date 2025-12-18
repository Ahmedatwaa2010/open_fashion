import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../shared/custom_text.dart';


class AddAddressMethode extends StatelessWidget {
  const AddAddressMethode({super.key, this.savedAddress, this.onTab});

  final VoidCallback? onTab;
  final Map<String, dynamic>? savedAddress;



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTab,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text:
                "${ savedAddress!["first"]} ${ savedAddress!["last"]}"
                    .toUpperCase(),
                fontSize: 18,
                color: Colors.black,
              ),
              const Gap(8),
              CustomText(
                text:  savedAddress!["address"].toUpperCase(),
                fontSize: 16,
                color: Colors.black54,
              ),
              const Gap(5),
              CustomText(
                text:  savedAddress!["city"],
                fontSize: 16,
                color: Colors.black54,
              ),
              const Gap(5),
              CustomText(
                text:  savedAddress!["phone"],
                fontSize: 16,
                color: Colors.black54,
              ),
            ],
          ),
          const Icon(
            Icons.keyboard_arrow_right,
            size: 30,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
