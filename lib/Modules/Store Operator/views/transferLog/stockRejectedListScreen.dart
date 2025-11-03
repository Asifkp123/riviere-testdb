import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Provider/DbProviderForStoreOperator.dart';

class Stockrejectedlistscreen extends StatelessWidget {
  const Stockrejectedlistscreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<DbProviderForStoreOperator>(
          builder: (context, value, child) {
          return
            value.isLoadingRejected?
            Center(
              child: SizedBox(
                  height: 50,width: 60,
                  child: Center(child:  CircularProgressIndicator())),
            ):
            SingleChildScrollView(
            child: Column(
              children: [
                if (value.loadedOnlyRejectedList.isNotEmpty)
                  ListView.builder(
                    itemCount: value.loadedOnlyRejectedList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final transfer = value.loadedOnlyRejectedList[index];
                      return Container(

                        margin: EdgeInsets.symmetric(vertical: 12),
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(13),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (transfer.executiveName != null && transfer.executiveName!.isNotEmpty)
                                        Text_Widget(
                                          text: "Executive Name: ${transfer.executiveName}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        )
                                      else
                                        Text_Widget(
                                          text: "Route No: ${transfer.transferToRoute != null && transfer.transferToRoute!.isNotEmpty ? transfer.transferToRoute : 'N/A'}",
                                          fontSize: font16,
                                          fontweight: wt500,
                                        ),

                                      Text_Widget(
                                        text: value.formatDate(transfer.addedDate ?? 'No Date'),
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
                                        text: transfer.transferStatus?? 'No Status',
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: greenB315,
                                      ),
                                      Text_Widget(
                                        text: value.formatTime(transfer.addedDate ?? 'No Time'),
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
                              title: 'Loaded',
                              filledCount: transfer.fiveGallonBottle ?? 0,
                              emptyCount: transfer.emptyFiveGallonBottle ?? 0,
                              items: [
                                // Map five gallon bottle info
                                {
                                  'label': 'Five Gallon Bottle',
                                  'count': (transfer.fiveGallonBottle ?? 0).toString(),
                                },
                                {
                                  'label': 'Empty Five Gallon Bottle',
                                  'count': (transfer.emptyFiveGallonBottle ?? 0).toString(),
                                },
                                // Convert otherProducts list to the correct format
                                if (transfer.otherProducts != null)
                                  ...List.generate(transfer.otherProducts!.length, (index) {
                                    var product = transfer.otherProducts![index];
                                    return {
                                      'label': product['productName'] ?? 'Product ${index + 1}',
                                      'count': (product['quantity'] ?? 0).toString(),
                                    };
                                  }),
                              ],
                              icon: CupertinoIcons.arrow_up_circle_fill,
                              color: greenA140,
                              backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            ),
          );
        }
      ),
    );
  }
}
