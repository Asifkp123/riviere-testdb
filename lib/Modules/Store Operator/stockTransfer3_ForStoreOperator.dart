import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/TransferPreviewChart_Widget.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/petBottlesWidget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class stockTransfer3_ForStoreOperator extends StatelessWidget {
  const stockTransfer3_ForStoreOperator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: StockTransferContainer_Widget(
                    title: 'Loaded',
                    filledCount: 10,
                    emptyCount: 20,
                    backgroundColor: green80FFBA,
                    items: [
                      {'label': 'Cooler', 'count': '3'},
                      {'label': 'Dispenser', 'count': '4'},
                      {'label': 'Bottle Rak', 'count': '4'},
                      {'label': '330 ml Bottle', 'count': '100'},
                    ],
                    icon: CupertinoIcons.arrow_up_circle_fill,
                    color: greenA140,
                  ),
                ),
                sizedBoxHT5,
                // Transfer Preview text
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15, bottom: 15),
                      child: Text_Widget(
                        text: 'Transfer Preview',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                Capacuty100_Container(
                  backgroundColor: whiteFFFF,
                ),
                TransferpreviewchartWidget(),
                sizedBoxHT10,
                // Products
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, top: 5, bottom: 15),
                      child: Text_Widget(
                        text: 'Products',
                        fontSize: font16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.only(
                            top: 10,
                            left: 10,
                            right: 10,
                          ),
                          margin:
                              EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: height / 19,
                                width: width / 8,
                                margin: EdgeInsets.only(right: 10),
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: grey0D0D,
                                      blurRadius: 1,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                  color: whiteFFFF,
                                ),
                                child: Image(
                                  image: AssetImage('assets/dispenser_Img.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Text_Widget(
                                text: 'Dispenser',
                                fontSize: font14,
                              ),
                              Spacer(),
                              Text_Widget(
                                text: '2',
                                fontSize: font16,
                                fontweight: wt600,
                              )
                            ],
                          ));
                    }),
                sizedBoxHT3,
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10.0, left: 10, right: 10),
        child: PrimaryButton_Widget(
          text: 'Submit',
          onPressed: () {},
          width: width / 12,
          // height: height/18.5,
        ),
      ),
    );
  }
}
