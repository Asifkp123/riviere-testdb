import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../Providers/branch_manager_provider.dart';

class HeadCashierScreenBM extends StatelessWidget {
  const HeadCashierScreenBM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Consumer<BranchManagerProvider>(
      builder: (context1,value,child) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    width: width / 3.3,
                    height: height / 17,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFF9B9B9B).withOpacity(0.34),
                      ),
                    ),
                    child: Consumer<BranchManagerProvider>(
                      builder: (context, provider, child) {
                        return TextField(
                          onChanged: (value) {
                            provider.filterHeadCashiers(value);
                          },
                          controller: provider.searchControllerHead,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
                            suffixIcon: provider.filteredHeadCashierList.length != provider.headCashierList.length
                                ? IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                              onPressed: () {
                                provider.clearHeadSearch();
                              },
                            )
                                : null,
                            hintText: "Search Name, EMP ID",
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                            filled: true,
                            fillColor: Colors.transparent,
                            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              sizedBoxHT10,
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: whiteEBEB)),
                  child: SingleChildScrollView(
                    child:
                    value.isLoadingHead
                        ? Center(
                      child: CircularProgressIndicator(),
                    )
                        : value.filteredHeadCashierList.isEmpty
                        ? Center(
                      child: Text(
                        "No Head Cashiers Found",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    )
                        :
                    GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 24,
                          mainAxisSpacing: 24,
                          mainAxisExtent: 120),
                      shrinkWrap: true,
                      itemCount: value.filteredHeadCashierList.length,
                      //physics: NeverScrollableScrollPhysics(),
                
                      itemBuilder: (context, index) {
                        final item = value.filteredHeadCashierList[index];
                        String headCashierRegionId = item.staffRegionId ?? '';
                        double totalRegionAmount = 0.0;
                        //
                        // for (var cashier in value.cashierDataList) {
                        //   if (cashier.cashierRegionId == headCashierRegionId &&
                        //       headCashierRegionId.isNotEmpty) {
                        //     totalRegionAmount += cashier.totalCashReceived;
                        //     print('Matching cashierRegionId: ${cashier.cashierRegionId}');
                        //   }
                        // }
                        //
                        // print('Total amount for region $headCashierRegionId: $totalRegionAmount');
                
                
                        return InkWell(
                          onTap: () async{
                            DateTime day = DateTime.now();
                            DateTime startDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                             value.fetchHeadCashierRoutesByRegion(item.staffRegionId);
                             value.fetchSettlementCountForDate(startDate, endDate, item.staffRegionId);
                            value.clearSelectedCashier();
                            value.fetchAllCashiers(item.staffRegionId);
                            provider.showHeadCashierInfo(item);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: const [
                                BoxShadow(
                                  color: grey05opt0D,
                                  offset: Offset(0, 4),
                                  blurRadius: 4,
                                  spreadRadius: -4,
                                ),
                                BoxShadow(
                                  color: grey0125op0D, // Black/200 with 12.5% opacity
                                  offset: Offset(0, 16), // X: 0, Y: 16
                                  blurRadius: 32, // Blur
                                  spreadRadius: -4, // Spread
                                ),
                              ],
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: item.staffImage.isNotEmpty
                                      ? Image.network(
                                    'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${item.staffImage}',
                                    fit: BoxFit.fill,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        'assets/web/images/headCashier2.png',
                                        fit: BoxFit.fill,
                                      );
                                    },
                                  )
                                      : Image.asset(
                                    'assets/web/images/headCashier2.png',
                                    fit: BoxFit.fill,
                                  ),
                
                                ),
                                sizedBoxWT10,
                                Expanded(
                                  child: SizedBox(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: item.staffName,
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                            // CircleAvatar(
                                            //   radius: 12,
                                            //   backgroundColor: blue8ED0,
                                            //   child: Center(
                                            //       child: Icon(
                                            //     Icons.more_vert,
                                            //     color: whiteFFFF,
                                            //     size: 15,
                                            //   )),
                                            // )
                                          ],
                                        ),
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            Text_Widget(
                                              text: 'EMP ID : ',
                                              fontSize: font12,
                                              color: grey5454,
                                            ),
                                            Text_Widget(
                                              text: item.staffEmployeeId,
                                              fontSize: font12,
                                              color: grey5454,
                                            ),
                                          ],
                                        ),
                                        sizedBoxHT8,
                                        Row(
                                          // mainAxisAlignment:
                                          //     MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: 'PhoneNumber: ',
                                              fontSize: font12,
                                              color: grey5454,
                                            ),
                                            Text_Widget(
                                              text: item.staffPhoneNumber,
                                              fontSize: font12,
                                              color: grey5454,
                                            ),
                                            // Text_Widget(
                                            //   text: 'Today Closed Amount',
                                            //   fontSize: font12,
                                            //   color: grey5454,
                                            // ),
                                            // Text_Widget(
                                            //   text: 'AED ${totalRegionAmount.toStringAsFixed(2)}',
                                            //   fontSize: font15,
                                            //   color: blue3F9D,
                                            //   fontweight: wt500,
                                            // ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}
