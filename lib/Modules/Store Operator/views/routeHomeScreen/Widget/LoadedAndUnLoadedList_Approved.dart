import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class LoadedAndUnLoadedList_Approved extends StatelessWidget {
  final List<Map<String, dynamic>> items = [
    {"label": "Mini Water Dispenser", "count": 3},
    {"label": "Bottle Rak", "count": 1},
    {"label": "330 ml x 24 Pcs", "count": 5},
  ];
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
              StockTransferContainer_WidgetClose(
                title: 'UnLoaded',
                filledCount: 10,
                emptyCount: 0,
                items: [],
                icon: CupertinoIcons.arrow_down_circle_fill,
                color: grey5454,
                backgroundColor: const Color.fromRGBO(255, 208, 202, 0.5),
                items2: [],
              ),

              StockTransferContainer_WidgetClose(
                title: 'Loaded',
                filledCount: 10,
                emptyCount: 0,
                items: [],
                icon: CupertinoIcons.arrow_up_circle_fill,
                color: greenA140,
                backgroundColor: const Color.fromRGBO(186, 255, 186, 0.5),
                items2: [],
              ),

            ],
          ),
        );
      },
    );
  }
}
class StockTransferContainer_WidgetClose extends StatelessWidget {
  final String? title;
  final Color? backgroundColor;
  final IconData? icon;
  final Color? color;

  final double? size;
  final int filledCount;
  final int emptyCount;
  final List<Map<String, String>> items;
  final List<Map<String, String>> items2;

  const StockTransferContainer_WidgetClose({
    super.key,
    this.title,
    this.backgroundColor,
    this.icon,
    this.color,
    this.size,
    required this.filledCount,
    required this.emptyCount,
    required this.items,
    required this.items2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor ?? Color.fromARGB(255, 204, 255, 204),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (title != null) // Check if title is not null
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text_Widget(
                      text: title!,
                      fontSize: font16,
                      fontweight: wt500,
                    ),
                    const Spacer(),
                    Icon(
                      icon,
                      color: color ?? grey5D5D,
                      size: size ?? 26,
                    ),
                  ],
                ),
                sizedBoxHT10,
              ],
            ),
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleFilled_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Filled',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                  Text_Widget(
                    text: filledCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: grey9B9B,
                    width: 1.0,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/bottleEmpty_Img.png',
                    scale: 4,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Empty',
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  Text_Widget(
                    text: emptyCount.toString(),
                    fontSize: font22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Wrap(
            spacing: 5, // Horizontal spacing between items
            runSpacing: 5, // Vertical spacing between rows
            children: items.map((item) {
              return Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: '${item['label']} ${item['count']}',
                  fontSize: font14,
                  fontweight: wt500,
                ),
              );
            }).toList(),
          ),
          sizedBoxHT3,
        ],
      ),
    );
  }
}
