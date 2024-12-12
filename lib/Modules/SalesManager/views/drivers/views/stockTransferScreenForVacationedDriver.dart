import 'package:flutter/material.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/stockTransferPendingScreenForVacationedDriver.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../Driver/views/stockTransferScreen/StockTransferApprovedScreen_ForDriver.dart';

class Stocktransferscreenforvacationeddriver extends StatelessWidget {
  const Stocktransferscreenforvacationeddriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(title: "Stock Transfer"),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            children: [
              const SearchBar_Widget(
                label: "Search",
                textColor: grey9B9B,
              ),
              sizedBoxHT15,
              Expanded(
                child: ListView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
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
                          StockTransferPendingScreenForVacationedDriver(
                            warehouseinnerCardBackground:
                                Color.fromARGB(204, 251, 255, 193),
                            routinnerCardBackground:
                                Color.fromARGB(255, 219, 243, 255),
                            routBackground: whiteFFFF,
                            warehouseBackground: whiteFFFF,
                          ),
                          StockTransferApprovedScreenForDriver(
                            warehouseinnerCardBackground:
                                Color.fromARGB(204, 251, 255, 193),
                            routinnerCardBackground:
                                Color.fromARGB(255, 219, 243, 255),
                            routBackground: whiteFFFF,
                            warehouseBackground: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
