import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/models/adminModels.dart';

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
                  return InkWell(
                    onTap: () {
                      provider.showHeadCashierInfo();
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
                                  sizedBoxHT5,
                                  const Text_Widget(
                                    text: "Attended",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT8,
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
                          Align(
                            alignment: Alignment.topRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const CircleAvatar(
                                  backgroundColor: blue8ED0,
                                  radius: 17,
                                  child: Icon(Icons.more_vert, color: Colors.white),
                                ),
                                sizedBoxHT12,
                                const Text_Widget(
                                  text: "32 Salesman",
                                  fontSize: 10,
                                  fontweight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                                sizedBoxHT8,
                                const Text_Widget(
                                  text: "AED 12532",
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: blue3F9D,
                                ),
                              ],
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
