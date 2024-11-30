import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../Transfer.dart';
import 'StockTransferApprovedScreen_ForDriver.dart';
import 'StockTransferPendingScreen_ForDriver.dart';

class StockTransferScreenForDriver extends StatelessWidget {
  const StockTransferScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SearchBar_Widget(
                      length: width / 1.58,
                      label: "Search",
                    ),
                    InkWell(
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
                  ],
                ),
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
    );
  }
}
