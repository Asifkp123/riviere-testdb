import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../model/modelClass.dart';
import 'cashier_edit_screen.dart';

class CashiersTabsubpage extends StatelessWidget {
  const CashiersTabsubpage({super.key,});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<HeadCashierMainProvider>(
      builder: (context1,value1,child) {
        return Container(
          height: height,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 100),
                blurRadius: 100,
                spreadRadius: -100,
                color: Colors.black.withOpacity(0.1),
              ),
              BoxShadow(
                offset: const Offset(0, 400),
                blurRadius: 400,
                spreadRadius: -200,
                color: Colors.black.withOpacity(0.2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sizedBoxHT20,
              value1.filteredList.isEmpty?
                  Text("No head cashier"):
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 4,
                  crossAxisSpacing: 14,
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                ),
                physics: const NeverScrollableScrollPhysics(),
                itemCount: value1.filteredList.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  final StaffDetailsClass staff = value1.filteredList[index];

                  String staffId = staff.staffId ?? staff.staffEmployeeId ?? '';

                  double totalAmount = 0.0;
                  for (var cashier in value1.cashierDataList) {
                    if (cashier.cashierId == staffId) {
                      totalAmount = cashier.totalCashReceived;
                      break;
                    }
                  }
                  String formattedAmount = "AED ${totalAmount.toStringAsFixed(2)}";

                  return InkWell(
                    onTap: () {
                      value1.clearDropdownData();
                      final dummyCashier = CashierData(
                        cashierId: 'C001',
                        cashierName: 'John Doe',
                        cashierPhone: '+1234567890',
                        totalCashReceived: 1500.75,
                        transactions: [
                          {
                            'transactionId': 'T001',
                            'amount': 500.0,
                            'date': '2025-05-01',
                            'description': 'Cash deposit'
                          },
                          {
                            'transactionId': 'T002',
                            'amount': 1000.75,
                            'date': '2025-05-02',
                            'description': 'Payment received'
                          },
                        ],
                      );

                      provider.showHeadCashierInfo(staff,dummyCashier);
                    },
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 13.5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              staff.staffImage != null && staff.staffImage.isNotEmpty
                                  ? Image.network(
                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff.staffImage}",
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    "assets/person.png",
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  );
                                },

                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value: loadingProgress.expectedTotalBytes != null
                                          ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                          : null,
                                    ),
                                  );
                                },
                              )
                                  : Image.asset(
                                "assets/person.png",
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                              sizedBoxWT8,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                   Text_Widget(
                                    text: staff.staffName,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                  sizedBoxHT5,
                                   Text_Widget(
                                     text: "EMP ID : ${staff.staffEmployeeId}",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: grey5454,
                                  ),
                                  // sizedBoxHT5,
                                  // const Text_Widget(
                                  //   text: "Attended",
                                  //   fontSize: 14,
                                  //   fontweight: FontWeight.w400,
                                  //   color: grey5454,
                                  // ),
                                  sizedBoxHT5,
                                  const Text_Widget(
                                    text: "Today Closed Amount",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Align(
                          //   alignment: Alignment.topRight,
                          //   child: Column(
                          //     crossAxisAlignment: CrossAxisAlignment.end,
                          //     mainAxisSize: MainAxisSize.min,
                          //     children: [
                          //        CircleAvatar(
                          //         backgroundColor: blue8ED0,
                          //         radius: 17,
                          //         child: Icon(Icons.more_vert, color: Colors.white),
                          //       ),
                          //       sizedBoxHT12,
                          //       const Text_Widget(
                          //         text: "32 Salesman",
                          //         fontSize: 10,
                          //         fontweight: FontWeight.w500,
                          //         color: Colors.black,
                          //       ),
                          //       sizedBoxHT8,
                          //       const Text_Widget(
                          //         text: "AED 12532",
                          //         fontSize: 15,
                          //         fontweight: FontWeight.w500,
                          //         color: blue3F9D,
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return Dialog(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Container(
                                            width: 600,
                                            padding: const EdgeInsets.all(20),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    // Profile Image
                                                    ClipRRect(
                                                      borderRadius: BorderRadius.circular(10),
                                                      child: Image.network(
                                                        "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff.staffImage}",
                                                        width: 80,
                                                        height: 80,
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (context, error, stackTrace) {
                                                          return Container(
                                                            width: 80,
                                                            height: 80,
                                                            color: Colors.grey[300],
                                                            child: const Icon(
                                                              Icons.person,
                                                              size: 40,
                                                              color: Colors.grey,
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                    const SizedBox(width: 15),
                                                    // Name and Details
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                           Text(
                                                      staff.staffName,
                                                            style: TextStyle(
                                                              fontSize: 18,
                                                              fontWeight: FontWeight.bold,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                          const SizedBox(height: 5),
                                                           Text(
                                                             "EMP ID : ${staff.staffEmployeeId}",
                                                            style: TextStyle(
                                                              fontSize: 14,
                                                              color: Colors.black54,
                                                            ),
                                                          ),
                                                          const SizedBox(height: 5),
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: [
                                                              // const Text(
                                                              //   "Attended :",
                                                              //   style: TextStyle(
                                                              //     fontSize: 14,
                                                              //     color: Colors.black54,
                                                              //   ),
                                                              // ),
                                                              // const Text(
                                                              //   "32 Salesman",
                                                              //   style: TextStyle(
                                                              //     fontSize: 14,
                                                              //     color: Colors.black,
                                                              //       fontWeight: FontWeight.w400
                                                              //   ),
                                                              // ),
                                                            ],
                                                          ),
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: [
                                                              const Text(
                                                                "Today Closed Amount",
                                                                style: TextStyle(
                                                                  fontSize: 14,
                                                                  color: Colors.black54,
                                                                ),
                                                              ),
                                                              Text(
                                                                "AED 12523",
                                                                style: TextStyle(
                                                                  fontSize: 14,
                                                                  color: blue3F9D,
                                                                  fontWeight: FontWeight.w400
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 20),
                                                // Buttons
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                  children: [
                                                    // Expanded(
                                                    //   child: OutlinedButton(
                                                    //     onPressed: () {
                                                    //       Navigator.of(context).pop();
                                                    //     },
                                                    //     style: OutlinedButton.styleFrom(
                                                    //       side: BorderSide.none,
                                                    //       shape: RoundedRectangleBorder(
                                                    //         borderRadius: BorderRadius.circular(10),
                                                    //       ),
                                                    //       padding: const EdgeInsets.symmetric(vertical: 12),
                                                    //       shadowColor: Colors.black.withOpacity(0.2),
                                                    //       elevation: 4,
                                                    //       backgroundColor: Colors.white,
                                                    //     ),
                                                    //     child: const Text(
                                                    //       "Mark Vacation",
                                                    //       style: TextStyle(
                                                    //         fontSize: 14,
                                                    //         color: Colors.black,
                                                    //         fontWeight: FontWeight.w500,
                                                    //       ),
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    const SizedBox(width: 10),
                                                    Expanded(
                                                      child: OutlinedButton(
                                                        onPressed: () {
                                                          provider.showHeadCashierEditPagee(staff);
                                                          back(context);

                                                        },
                                                        style: OutlinedButton.styleFrom(
                                                          side: BorderSide.none,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(10),
                                                          ),
                                                          padding: const EdgeInsets.symmetric(vertical: 12),
                                                          shadowColor: Colors.black.withOpacity(0.2),
                                                          elevation: 4,
                                                          backgroundColor: Colors.white,
                                                        ),
                                                        child: const Text(
                                                          "Edit",
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                  child: CircleAvatar(
                                    backgroundColor: blue8ED0,
                                    radius: 17,
                                    child: const Icon(Icons.more_vert, color: Colors.white),
                                  ),
                                ),
                                // sizedBoxHT12,
                                // const Text_Widget(
                                //   text: "32 Salesman",
                                //   fontSize: 10,
                                //   fontweight: FontWeight.w500,
                                //   color: Colors.black,
                                // ),
                                sizedBoxHT8,
                                 Text_Widget(
                                  text: formattedAmount,
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      }
    );
  }
}
