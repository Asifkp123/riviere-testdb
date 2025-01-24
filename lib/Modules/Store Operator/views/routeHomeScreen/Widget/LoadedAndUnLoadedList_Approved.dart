import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class LoadedAndUnLoadedList_Approved extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 1,
     physics: ScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          margin: const EdgeInsets.only(bottom: 8), // Add spacing if needed
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Route 106",
                          fontSize: font16,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: '08/12/2024',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text_Widget(
                          text: 'Approved',
                          fontSize: font14,
                          fontweight: wt500,
                          color: greenB315,
                        ),
                        Text_Widget(
                          text: '11:30 AM',
                          fontSize: font14,
                          fontweight: wt500,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              StockTransferContainer_Widget(
                title: 'UnLoaded',
                filledCount: 10,
                emptyCount: 0,
                items: [],
                icon: CupertinoIcons.arrow_down_circle_fill,
                color: grey5454,
                backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
              ),
              StockTransferContainer_Widget(
                title: 'Loaded',
                filledCount: 10,
                emptyCount: 0,
                items: [],
                icon: CupertinoIcons.arrow_up_circle_fill,
                color: greenA140,
                backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
              ),
            ],
          ),
        );
      },
    );
  }
}
