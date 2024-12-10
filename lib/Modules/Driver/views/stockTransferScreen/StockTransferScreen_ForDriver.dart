import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../Transfer.dart';
import 'StockTransferApprovedScreen_ForDriver.dart';
import 'StockTransferPendingScreen_ForDriver.dart';

class stockTransferScreenForDriver extends StatelessWidget {
  const stockTransferScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Column(
              children: [
                Row(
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
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Transfer()),
                          );
                        },
                        child: PrimaryButtonWithIcon_Widget(
                          onPressed: () {},
                          text: 'Transfer',
                        ),
                      ),
                    ),
                  ],
                ),
                // TabBar Section
                Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    tabAlignment: TabAlignment.start,
                    isScrollable: true,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey,
                    labelStyle: TextStyle(
                      fontSize: font22,
                      fontWeight: FontWeight.w500,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: font14,
                      fontWeight: FontWeight.w400,
                    ),
                    dividerColor: Colors.transparent,
                    indicator: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: blue8ED0,
                          width: 3,
                        ),
                      ),
                    ),
                    tabs: const [
                      Tab(text: 'Pending'),
                      Tab(text: 'Approved'),
                    ],
                  ),
                ),
                sizedBoxHT20,
                // TabBarView Section
                SizedBox(
                  height: height * 0.7,
                  child: TabBarView(
                    children: [
                      StockTransferPendingScreenForDriver(),
                      StockTransferApprovedScreenForDriver(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
