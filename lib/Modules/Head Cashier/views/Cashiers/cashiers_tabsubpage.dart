import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';
import '../../../Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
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
          padding: const EdgeInsets.all(5),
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
              sizedBoxHT10,
              value1.filteredList.isEmpty?
                  Text("No cashier"):
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 5, // Increased height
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
                      provider.showHeadCashierInfo(staff);
                    },
                    child: Container(
                      // Removed height: 130
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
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
                          Flexible(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                staff.staffImage != null && staff.staffImage.isNotEmpty
                                    ? Image.network(
                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${staff.staffImage}",
                                  width: 50,
                                  height: 50,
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
                                SizedBox(width: 8), // Assuming sizedBoxWT8 is SizedBox(width: 8)
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: staff.staffName,
                                        fontSize: 10, // Reduced for consistency
                                        fontweight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    sizedBoxHT5,
                                      Text_Widget(
                                        text: "EMP ID : ${staff.staffEmployeeId}",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                      sizedBoxHT5,
                                      Text_Widget(
                                        text: "Today Closed Amount",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            child: Align(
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
                                              width: MediaQuery.of(context).size.width * 0.8,
                                              padding: const EdgeInsets.all(18),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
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
                                                                const Text(
                                                                  "Today Closed Amount",
                                                                  style: TextStyle(
                                                                    fontSize: 14,
                                                                    color: Colors.black54,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  formattedAmount,
                                                                  style: TextStyle(
                                                                    fontSize: 14,
                                                                    color: blue3F9D,
                                                                    fontWeight: FontWeight.w400,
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
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                      const SizedBox(width: 10),
                                                      Expanded(
                                                        child: OutlinedButton(
                                                          onPressed: () {
                                                            provider.showHeadCashierEditPagee(staff);
                                                            Navigator.of(context).pop(); // Changed from back(context)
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
                                      radius: 14,
                                      child: const Icon(Icons.more_vert, color: Colors.white, size: 16),
                                    ),
                                  ),
                                  SizedBox(height: 4), // Reduced from sizedBoxHT8
                                  Text_Widget(
                                    text: formattedAmount,
                                    fontSize: 12,
                                    fontweight: FontWeight.w500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                          ),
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
