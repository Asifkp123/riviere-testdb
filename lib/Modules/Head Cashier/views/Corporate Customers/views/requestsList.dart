import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/HeadCashierMainProvider.dart';

Widget RequestsList(BuildContext context) {
  final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
  List<String> name = [
    'Tech Innovations Inc.',
    'Future Solutions LLC',
    'Global Dynamics Corp.'
  ];
  return SingleChildScrollView(
    child: Column(
      children: [
        sizedBoxHT20,
        Consumer<HeadCashierMainProvider>(
            builder: (context,value,child) {
              return value.requestLoader?CircularProgressIndicator(color: Colors.blue,): value.filterCorporateCustomerRequestDetails.isEmpty?Center(
                child: SizedBox(
                    height:100,
                    width:150,child: Center(child: Text("No data found..."))),
              ):ListView.builder(
                itemCount: value.filterCorporateCustomerRequestDetails.length,
                shrinkWrap: true,
                physics: ScrollPhysics(),
                itemBuilder: (context, index) {
                  var item = value.filterCorporateCustomerRequestDetails[index];
                  final requestCustomer=value.filterCorporateCustomerRequestDetails[index];
                  double? bottlePrice = 0.0;
                  if (item.customerPrice != null && item.requiredBottles != null) {
                    bottlePrice = (item.customerPrice * item.requiredBottles) as double?;
                  }
                  return InkWell(
                    onTap: () {
                      provider.showCorporateRequestsDetail(requestCustomer);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x19000000),
                              offset: Offset(0, 4),
                              blurRadius: 4,
                              spreadRadius: -1,
                            ),
                            BoxShadow(
                              color: Color(0x33000000),
                              offset: Offset(0, 8),
                              blurRadius: 16,
                              spreadRadius: -1,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Image.asset('assets/images/user 2.png', scale: 2),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.customerName,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),
                                Text(
                                  item.customerPhone,
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  bottlePrice != 0.0
                                      ? '${bottlePrice?.toStringAsFixed(2)} AED'
                                      : '0.00 AED',
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),
                                Text(
                                  item.requiredBottles !=''
                                      ? '${item.requiredBottles.toStringAsFixed(0)} Bottles'
                                      : '0 Bottles',
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.grey),
                                ),

                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
        )
      ],
    ),
  );
}
