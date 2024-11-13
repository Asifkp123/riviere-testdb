import 'package:flutter/material.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

class TransferpreviewchartWidget extends StatelessWidget {
  const TransferpreviewchartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 2.2,
      width: width / 1.1,
      margin: EdgeInsets.only(top: 16, left: 16, right: 16),
      decoration: BoxDecoration(
        color: whiteFFFF,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          physics: NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 8,
          crossAxisCount: 10,
          children: List.generate(100, (index) {
            Color backgroundColor;
            if (index < 60) {
              backgroundColor = blue8ED0;
            } else if (index < 74) {
              backgroundColor =
                  grey7C7C; // Replace with your desired pink color
            } else {
              backgroundColor =
                  greyE9E9; // Replace with your desired grey color
            }

            return Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      blurRadius: 15, color: Colors.black, spreadRadius: -9),
                  BoxShadow(
                      blurRadius: 5, color: Colors.white, spreadRadius: 7),
                  BoxShadow(
                      blurRadius: 10, color: Colors.black, spreadRadius: -10),
                ],
              ),
              child: CircleAvatar(
                radius: 2,
                backgroundColor: backgroundColor,
                child: Text(
                  (index + 1).toString(),
                  style: TextStyle(
                    color:
                        backgroundColor == greyE9E9 ? Colors.black : whiteFFFF,
                    fontSize: font10,
                    fontWeight: wt400,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
