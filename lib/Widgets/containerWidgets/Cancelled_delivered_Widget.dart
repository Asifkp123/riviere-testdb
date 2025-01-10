import 'package:flutter/material.dart';
import '../../Constants/SizedBox.dart';
import '../../Constants/myColors.dart';
import '../textWidget/texts_Widget.dart';

class cancelled_Delivered_Widget extends StatelessWidget {
  final String status;
  const cancelled_Delivered_Widget({
    super.key,
    required this.status
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 13,vertical: 6),
      decoration: BoxDecoration(
        color: status =="Cancelled"? redDE6E6:greenFCE6,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
              color: status == 'Cancelled'
                  ? orange8000
                  : status == 'Delivered'
                  ? greenA140
                  : greenA140),
          sizedBoxWT3,

        ],
      ),
    );
  }
}
