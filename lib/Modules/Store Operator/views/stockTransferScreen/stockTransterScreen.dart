import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/stockTranscferWithContinue2_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferPending.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferScreen_StoreOprator extends StatelessWidget {
  const StockTransferScreen_StoreOprator({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT16,
            Consumer<MainProvider>(builder: (context, value, child) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 8.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        InkWell(
                          child: Text_Widget(
                            text: 'Pending',
                            fontSize: value.currentItem == 'Pending'
                                ? font22
                                : font14,
                            fontweight: wt500,
                          ),
                          onTap: () {
                            value.updateString('Pending');
                          },
                        ),
                        if (value.currentItem == 'Pending')
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            height: 3,
                            width: 90,
                            color: blue8ED0,
                          ),
                      ],
                    ),
                    sizedBoxWT20,
                    Column(
                      children: [
                        InkWell(
                          child: Text_Widget(
                              text: 'Approved',
                              fontweight: wt500,
                              fontSize: value.currentItem == 'Approved'
                                  ? font22
                                  : font14),
                          onTap: () {
                            value.updateString('Approved');
                          },
                        ),
                        if (value.currentItem == 'Approved')
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            height: 3,
                            width: 110,
                            color: blue8ED0,
                          ),
                      ],
                    ),
                  ],
                ),
              );
            }),
            sizedBoxHT20,
            Consumer<MainProvider>(builder: (context, value, child) {
              return value.currentItem == 'Pending'
                  ? const StockTransferPending_storeOperator()
                  : const StockTransferApproved_storeOperator();
            }),
            Padding(
              padding: const EdgeInsets.only(
                  top: 10, bottom: 8, right: 16, left: 16),
              child: PrimaryButton_Widget(
                  text: 'Transfer',
                  backgroundColor: blue3F9D,
                  width: width / 1.1,
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              stockTranscferWithContinue2_ForStoreOperator(),
                        ));
                  }),
            )
          ],
        ),
      ),
    );
  }
}
