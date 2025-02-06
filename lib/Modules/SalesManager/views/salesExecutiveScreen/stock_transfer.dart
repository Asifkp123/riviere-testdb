// import 'package:flutter/material.dart';
// import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/stock_transfer_view.dart';
//
// import '../../../../Constants/SizedBox.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../../../Widgets/searchBar_Widget.dart';
// import '../drivers/views/stock_transferview.dart';
// class StockTransferexecutive extends StatelessWidget {
//   const StockTransferexecutive({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(title: "Stock Transfer",fontSize: 16),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//           child: Column(
//             children: [
//               const SearchBar_Widget(label: "Search",textColor: grey9B9B,),
//               sizedBoxHT15,
//               // StockTransferViewexecutive()
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/StockTransferApproved_ScreenSalesManager.dart';
import '../../Widgets/StockTransferPending_ScreenSalesManager.dart';
import '../../controllers/salesExecutiveScreenController.dart';

class StockTransferexecutive_SalesManager extends StatelessWidget {
  const StockTransferexecutive_SalesManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: "Stock Transfer", fontSize: 16),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: SearchBar_Widget(
                label: "Search",
                textColor: grey9B9B,
              ),
            ),
            sizedBoxHT10,
            Consumer<SalesExecutiveScreenProvider>(
                builder: (context, value, child) {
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
            Consumer<SalesExecutiveScreenProvider>(
                builder: (context, value, child) {
              return value.currentStockTransferTab == 'Pending'
                  ? const StockTransferPending_Screen_SalesManager()
                  : const StockTransferApproved_Screen_SalesManager();
            }),
          ],
        ),
      ),
    );
  }
}
