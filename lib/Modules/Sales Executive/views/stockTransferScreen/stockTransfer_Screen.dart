import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransferApproved_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransferPending_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/transfer_for_salesexecutives.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../homeScreen/view/informationScreen/information_Screen.dart';

class StockTransferScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   StockTransferScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    CustomAlertDialogNewScreen alertDialog = CustomAlertDialogNewScreen();
    alertDialog.show(
      context: context,
      message: "This section will commence only after the successful completion of all tasks and functionalities related to the Store module, ensuring that all required processes are fully implemented and operational",
    );
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 45,
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: SearchBar_Widget(
                        length: width / 1.58,
                        label: "Search",
                      ),
                    ),
                    sizedBoxWT8,
                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          callNext(TransferForSalesExecutives(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                        },
                        child: PrimaryButtonWithIcon_Widget(
                          onPressed: () {},
                          fontSize: 12,
                          text: 'Transfer',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
                            fontSize: value.currentStockTransferTab == 'Pending'
                                ? font22
                                : font14,
                            fontweight: wt500,
                          ),
                          onTap: () {
                            value.updateStockTransferTab('Pending');
                          },
                        ),
                        if (value.currentStockTransferTab == 'Pending')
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
                              fontSize:
                                  value.currentStockTransferTab == 'Approved'
                                      ? font22
                                      : font14),
                          onTap: () {
                            value.updateStockTransferTab('Approved');
                          },
                        ),
                        if (value.currentStockTransferTab == 'Approved')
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
            Consumer<MainProvider>(builder: (context56, value, child) {
              return value.currentStockTransferTab == 'Pending'
                  ? const StockTransferPending_Screen()
                  : const StockTransferApproved_Screen();
            }),
          ],
        ),
      ),
    );
  }
}
