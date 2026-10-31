import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/corporate_customer_detail_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../model/CorpurateCustomerListModel.dart';

Widget corporateCutomerList(BuildContext context) {
  final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
  return SingleChildScrollView(
    child: Column(
      children: [
        sizedBoxHT20,
        Consumer<HeadCashierMainProvider>(
          builder: (context,value,child) {
            return (value.isCorporateLoading || value.corporatesCustomerLoader)
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(color: Colors.blue),
                    ),
                  )
                : value.filteredCorporateCustomerList.isEmpty
                    ? const Center(
              child: SizedBox(
                  height:100,
                  width:150,child: Center(child: Text("No data found..."))),
            ):ListView.builder(
              itemCount: value.filteredCorporateCustomerList.length,
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemBuilder: (context, index) {
                var item = value.filteredCorporateCustomerList[index];
                var bottle = item.fiveGallonBottle.isNotEmpty ? item.fiveGallonBottle.first : null;
            
                return InkWell(onTap: () {//callNext(CorporateCustomer2DetailScreenForHeadCashier(customerId: item.id,), context);
                provider.showCorporateCustomer2Screen(item.id,item);
                value.poController.text=item.poNumber;
                value.getGrandTotal(item.customerId);
                print('Selected Customer ID: ${item.customerId}'); // Debugging line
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
                                bottle != null
                                    ? '${item.totalPrice.toStringAsFixed(2)} AED'
                                    : '0 AED',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black),
                              ),
                              Text(
                                bottle != null
                                    ? '${bottle.totalCount} Bottles'
                                    : '0 Bottles',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey),
                              ),
                               Text(
                                item.dueDate.isNotEmpty
                                    ? 'Due on ${item.dueDate}'
                                    : 'No Due Date',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.red),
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

Widget corporateCutomerListBm(BuildContext context) {
  final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
  return SingleChildScrollView(
    child: Column(
      children: [
        sizedBoxHT20,
        Consumer<HeadCashierMainProvider>(
          builder: (context,value,child) {
            return (value.isCorporateLoading || value.corporatesCustomerLoader)
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(color: Colors.blue),
                    ),
                  )
                : value.filteredCorporateCustomerList.isEmpty
                    ? const Center(
              child: SizedBox(
                  height:100,
                  width:150,child: Center(child: Text("No data found..."))),
            ):ListView.builder(
              itemCount: value.filteredCorporateCustomerList.length,
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemBuilder: (context, index) {
                var item = value.filteredCorporateCustomerList[index];
                var bottle = item.fiveGallonBottle.isNotEmpty ? item.fiveGallonBottle.first : null;

                return InkWell(onTap: () {
                // provider.showCorporateCustomer2Screen(item.id,item);
                  callNext(CorporateCustomer2DetailScreenForHeadCashierBM(customerId:item.customerId,customer:item,), context);
                value.getGrandTotal(item.customerId);
                print('Selected Customer ID: ${item.customerId}'); // Debugging line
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
                                bottle != null
                                    ? '${item.totalPrice.toStringAsFixed(2)} AED'
                                    : '0 AED',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black),
                              ),
                              Text(
                                bottle != null
                                    ? '${bottle.totalCount} Bottles'
                                    : '0 Bottles',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.grey),
                              ),
                               Text(
                                item.dueDate.isNotEmpty
                                    ? 'Due on ${item.dueDate}'
                                    : 'No Due Date',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.red),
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
