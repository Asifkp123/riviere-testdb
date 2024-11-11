import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../Driver/StockTransferApprovedScreen_ForDriver.dart';
// import '../../../Driver/StockTransferPendingScreen_ForDriver.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InventoryWarehouse extends StatelessWidget {
  const InventoryWarehouse({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2, child: Column(), // Number of tabs
      // child: Scaffold(
      //   backgroundColor: whiteF7F7,
      //   appBar: AppBar(
      //     backgroundColor: blue8ED0, // Customize the AppBar color
      //     title: const Text('Inventory Warehouse'),
      //     bottom: PreferredSize(
      //       preferredSize: Size.fromHeight(50),
      //       child: Consumer<MainProvider>(
      //           builder: (context, value, child) {
      //             return TabBar(
      //               onTap: (index) {
      //                 value.updateString(index == 0 ? 'Pending' : 'Approved');
      //               },
      //               indicatorColor: blue8ED0,
      //               tabs: const [
      //                 Tab(
      //                   text: 'Pending',
      //                   icon: Icon(Icons.pending),
      //                 ),
      //                 Tab(
      //                   text: 'Approved',
      //                   icon: Icon(Icons.check_circle),
      //                 ),
      //               ],
      //             );
      //           }
      //       ),
      //     ),
      //   ),
      //   body: Consumer<MainProvider>(
      //       builder: (context, value, child) {
      //         return SingleChildScrollView(
      //           child: Column(
      //             children: [
      //               Container(
      //                 height: height, 
      //                 child: TabBarView(
      //                   children: [
      //                     value.currentItem == 'Pending'
      //                         ? const StockTransferPendingScreenForDriver()
      //                         : const StockTransferApprovedScreenForDriver(),
      //                   ],
      //                 ),
      //               ),
      //             ],
      //           ),
      //         );
      //       }
      //   ),
      // ),
    );
  }
}


