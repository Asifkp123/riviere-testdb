
import 'package:flutter/material.dart';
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

  const LoadingAndUnloadingDropdownContainerSM({super.key,
    required this.data1,
    required this.imageIcon_1,
    required this.bgColor,
    this.productName,
    required this.isLoading,
  });



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: height / 18,
      width: width / 1.1,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: blue8ED0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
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
              height: height / 25,
              width: width / 3.6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: whiteF7F7,
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                   Image.asset(imageIcon_1,scale: 3.5,),
                    sizedBoxWT5,
                    Text_Widget(
                      text: data1,
                      fontSize: font16,
                      fontweight: wt600,
                      color: black1111,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
