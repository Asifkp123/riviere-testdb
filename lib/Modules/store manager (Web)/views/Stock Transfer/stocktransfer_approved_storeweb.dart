import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/stocktransfer_pending_storeweb.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StocktransferApprovedStoreweb extends StatelessWidget {
  const StocktransferApprovedStoreweb({super.key});

  @override
  Widget build(BuildContext context) {final provider = Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Column(
        children: [
          sizedBoxHT15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const HorizontalCalendar(),
                ),
              ),
              sizedBoxWT10,
              Column(
                children: [
                  Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusFromDate(context);
                        },
                        child: Container(
                          width: width / 8.5,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: greyEBEB),
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                    Icons.calendar_month_outlined,
                                    color: Colors.black,
                                    size: width / 60),
                              ),
                              Text_Widget(
                                text: "From Date",
                                fontSize: width / 100,
                                fontweight: FontWeight.w500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  sizedBoxHT8,
                  Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          value.selectCusToDate(context);
                        },
                        child: Container(
                          width: width / 8.5,
                          height: height / 17,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: greyEBEB),
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                    Icons.calendar_month_outlined,
                                    color: Colors.black,
                                    size: width / 60),
                              ),
                              Text_Widget(
                                text: "To Date",
                                fontSize: width / 100,
                                fontweight: FontWeight.w500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          sizedBoxHT15,
          Column(
            children: [
              sizedBoxHT20,
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount: 2,
                  mainAxisExtent: 530,
                ),
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                shrinkWrap: true,
                itemBuilder: (_, index) => StockTransferCard(
                  routeNumber: '121',
                  date: '08/12/2024',
                  time: '10:00 AM',
                  onTap: () => provider.showApprovedTransferStatusScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _navigateToTransferStatus(BuildContext context) {
    callNext(TransferStatusStoreweb(), context);
  }
}


