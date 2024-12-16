// ignore: file_names
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../roomClipper.dart';
import '../../../homeScreen.dart/views/phoneOrderScreen/view/salesDetailseScreen_ForDrivers.dart';

class SalesmanAssignedOrderDetails extends StatelessWidget {
  final bool isCancelled;
  const SalesmanAssignedOrderDetails({super.key, required this.isCancelled});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Column(
        children: [
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.layers_outlined, color: blue3F9D),
                    Text(
                      "Floor 01",
                      style: TextStyle(
                        fontSize: font14,
                        fontWeight: FontWeight.w500,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Image.asset(
                      "assets/icons/waterBottleIcon.png",
                      color: blue3F9D,
                    ),
                    sizedBoxWT8,
                    Text(
                      "30",
                      style: TextStyle(
                        fontSize: font14,
                        fontWeight: FontWeight.w500,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SalesDetailsScreen_salesman(),
                        ));
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        isCancelled
                            ? Text_Widget(
                                text: "Cancelled Reason",
                                fontSize: font10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              )
                            : const SizedBox(),
                        isCancelled
                            ? Text_Widget(
                                text:
                                    "The product failed quality checks before dispatch.",
                                fontSize: font10,
                                fontweight: FontWeight.w400,
                                color: redF0303,
                              )
                            : const SizedBox(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              //  constraints: BoxConstraints(maxWidth: width/1.8,),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    CupertinoIcons.person,
                                    color: blue3F9D,
                                    size: 13,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 3, bottom: 3, left: 5),
                                    child: Text_Widget(
                                      text: isCancelled
                                          ? 'Normal Customer'
                                          : 'Residency Customer',
                                      fontSize: font11,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 24,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Text_Widget(
                                      text: 'Demo Building Name',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ),
                                  sizedBoxWT5,
                                  // isCancelled ? const SizedBox(): Container(
                                  //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                  //   decoration: BoxDecoration(
                                  //     color: const Color(0x1AFF3B30),
                                  //     borderRadius: BorderRadius.circular(20),
                                  //   ),
                                  //   child: Text_Widget(
                                  //     text: 'Overdue : 2 Month',
                                  //     fontSize: font10,
                                  //     color: red3B30,
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                            isCancelled
                                ? const SizedBox()
                                : const Stack(
                                    children: [
                                      SizedBox(
                                        width: 30,
                                        child: Icon(
                                          Icons.circle,
                                          size: 14,
                                          color: greenCF08,
                                        ),
                                      ),
                                      Positioned(
                                        right: 0,
                                        child: Icon(
                                          Icons.remove_circle,
                                          size: 14,
                                          color: red30000,
                                        ),
                                      ),
                                    ],
                                  ),
                          ],
                        ),
                        const CustomerCardWidget(),
                      ],
                    ),
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
