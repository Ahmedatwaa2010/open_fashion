import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:open_fashion/shared/custom_text.dart';

class CartWidget extends StatefulWidget {

  const CartWidget({super.key, required this.image, required this.name, required this.price, required this.descp, this.onChanged, required this.qty});
  final String image;
  final String name;
  final int price;
  final String descp;
  final Function? onChanged;
  final int qty;

  @override
  State<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends State<CartWidget> {
 late int number = 1;

 @override
  void initState() {
   number = 1 ;
   number = widget.qty;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(widget.image,width: 120,),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: widget.name.toUpperCase(),fontSize: 14,fontWeight: FontWeight.w400,leeterSpacing: 4,fontFamily: "TenorSans",),
              Gap(10),
              SizedBox(
                  width: size.width *0.5,

                  child: CustomText(text: widget.descp,fontSize: 11,fontWeight: FontWeight.w400,leeterSpacing: 4,fontFamily: "TenorSans",)),
              Gap(20),
              Row(
                children: [
                  qty((){
                    setState(() {
                      if(number > 1){
                        number--;
                        widget.onChanged!(number);
                      }
                    });
                  }, "assets/svgs/min.svg"),
                  Gap(15),
                  CustomText(text: number.toString(),),
                  Gap(15),
                  qty((){
                    setState(() {
                      number++;
                      widget.onChanged!(number);
                    });

                  }, "assets/svgs/plus.svg"),
                ],
              ),
              Gap(15),
              CustomText(text: "\$  ${widget.price}",color: Colors.red.shade200,fontSize: 20,)
            ],
          ),
        ),
      ],
    );
  }
}


Widget qty (onTab,image){
  return GestureDetector(
    onTap: onTab,
    child: Container(
      width: 30,
      height: 30,
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300)

      ),
      child: SvgPicture.asset(image),
    ),
  );
}
