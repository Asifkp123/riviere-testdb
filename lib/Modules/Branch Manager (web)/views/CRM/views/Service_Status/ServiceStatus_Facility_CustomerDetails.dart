import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Customer Care (Web)/Widgets/Customerdetails_Viewmore.dart';
import '../../widgets/customerDetailsView.dart';

class ServiceStatusFacilityCustomerDetails extends StatelessWidget {
  String categoryName, categoryIcon;
  Color categoryColor, categoryNameTextColor;

  ServiceStatusFacilityCustomerDetails(
      {super.key,
      required this.categoryName,
      required this.categoryColor,
      required this.categoryIcon,
      required this.categoryNameTextColor
      });

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  back(context);
                },
                child: Container(
                  height: 80,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteFFFF,
                    border: Border.all(color: whiteEBEB),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 4), // Changes position of shadow
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/web/icons/navigate.png",
                      ),
                      Text_Widget(
                        text: "Customer Details",
                        fontSize: 21,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: whiteEBEB),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'RD20012304',
                          fontSize: font16,
                          fontweight: wt500,
                          color: violet3F9D,
                        ),
                        Container(
                          width: 100,
                          height: 20,
                          decoration: BoxDecoration(
                            color: categoryColor, // Dynamic color
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  categoryIcon,
                                  height: 16,
                                ), // Corrected the path
                                const SizedBox(width: 5),
                                Text_Widget(
                                  text: categoryName, // Corrected text
                                  fontSize: font12,
                                  fontweight: wt500,
                                  color:
                                      categoryNameTextColor, // Dynamic text color
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT8,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(19),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/water.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Overheating",
                                color: blue8ED0,
                                fontweight: FontWeight.w600,
                                fontSize: 16,
                              ),
                              Text_Widget(
                                text: "Mini Water Dispenser",
                                color: Colors.black,
                                fontweight: FontWeight.w500,
                                fontSize: 10,
                              ),
                              const SizedBox(height: 4),
                              Text_Widget(
                                text:
                                    "I Received A Water Gallon That Is Leaking, Causing Inconvenience.",
                                fontSize: 12,
                                fontweight: wt400,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '12-08-2024   12:40 PM',
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: whiteEBEB),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: CustomerdetailsView(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
