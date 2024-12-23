
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class LoadingAndUnloadingDropdownContainerSM extends StatelessWidget {
  final String imageIcon_1;
  final String data1;
  final Color bgColor;
  final String ? productName;
  final bool isLoading;
  final String quantityHint;
  final TextEditingController? controller;
  final Function(String)? onChanged;


  const LoadingAndUnloadingDropdownContainerSM({super.key,
    required this.data1,
    required this.imageIcon_1,
    required this.bgColor,
    this.productName,
    required this.isLoading,
    this.quantityHint = '0',
    this.controller,
    this.onChanged,
  });



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: blue8ED0),
      ),
      child: Row(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 10,
                 backgroundColor: bgColor,
                child: Center(
                    child:  isLoading
                        ? const Icon(
                      Icons.arrow_upward,
                      size: 13,
                    )
                        : const Icon(
                      Icons.arrow_downward,
                      size: 13,
                    ), ),
              ),
              sizedBoxWT5,
              Text_Widget(
                text: productName ?? "200 ml",
                fontSize: font16,
                fontweight: wt600,
                color: black1111,
              ),
            ],
          ),
        const Spacer(),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: whiteF7F7,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
               Image.asset(imageIcon_1,scale: 3.5,),
                sizedBoxWT5,
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: quantityHint,
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      style: const TextStyle(fontSize: 14,),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
