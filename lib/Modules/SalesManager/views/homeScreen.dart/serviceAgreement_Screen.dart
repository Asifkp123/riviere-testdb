import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreements_TabBar_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';

class ServiceAgreementScreen extends StatelessWidget {
  const ServiceAgreementScreen({super.key});

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedDate) {
      dateProvider.updateDate(picked); // Update the date via provider
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<ServiceAgreementProviderForSalesMan>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<MainProvider>(context);

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Service Agreements",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SalesManagerServiceAgreementScreenTabBar(
                onCategorySelected: (category) {
                  categoryProvider.setSalesManagerCategory(category);
                  homeProvider.clearDate();
                },
                ServiceNew: 1,
                SerivceExtra: 6,
                ServiceReturn: 5,
                ServiceLost: 2,
                ServiceCancel: 3,
              ),
              SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                      width: width / 2.25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: const DropDownButton_Widget(
                        items: ["Route 109", 'Route 110', 'Route 112'],
                        label: 'Route 109',
                        textColor: black1111,
                      )),
                  Container(
                    width: width / 2.25,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: InkWell(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 15),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              color: grey5454,
                            ),
                            const SizedBox(width: 8),
                            // Display the selected date here
                            Text(
                              DateFormat('dd/MM/yyyy')
                                  .format(homeProvider.selectedDate),
                              style: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: width / 2.25,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/user-group.png",
                          scale: 3,
                          color: blue008E,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("4",
                                style: GoogleFonts.inter(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                )),
                            Text("Customers",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                )),
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: width / 2.25,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/waterbottle.png",
                          scale: 3.6,
                          color: blue008E,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("8",
                                style: GoogleFonts.inter(
                                  color: black1111,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                )),
                            Text("5 Gallon Bottles",
                                style: GoogleFonts.inter(
                                  color: grey5454,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 10,
                                )),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 16,
              ),
              Expanded(
                child: getContentForSelectedCategoryForSalesManager(
                    categoryProvider.selectedSalesManagerCategory, context),
              ),
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return SalesMAnagerNewServiceAgreement(context);
      case "Extra":
        return SalesMAnagerNewServiceAgreement2(context);
      case "Return":
        return SalesMAnagerNewServiceAgreement3(context);
      case "Lost":
        return SalesMAnagerNewServiceAgreement4(context);
      case "Cancel":
        return SalesMAnagerNewServiceAgreement5(context);
      default:
        return SalesMAnagerNewServiceAgreement6(context);
    }
  }
}

List<String> Servicename = [
  "Deposit",
  "Facilities",
  "Deposit",
];

Widget SalesMAnagerNewServiceAgreement(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4.7,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "2",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement2(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement3(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 3,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement4(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "40 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Lost",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        index == 0
                            ? RichText(
                                text: TextSpan(children: [
                                TextSpan(
                                    text: "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: redFF3B30,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: " - ",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: "40 AED",
                                    style: GoogleFonts.poppins(
                                      color: green34C7,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: " = ",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                                TextSpan(
                                    text: "0 AED",
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                    )),
                              ]))
                            : Row(
                                children: [
                                  Text_Widget(
                                      text: '1',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: Colors.black),
                                  const SizedBox(width: 10),
                                  const Text(" | ",
                                      style: TextStyle(color: Colors.grey)),
                                  const SizedBox(width: 5),
                                  Text_Widget(
                                      text: '-20 AED',
                                      fontSize: font14,
                                      fontweight: wt600,
                                      color: redFF3B30),
                                ],
                              ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement5(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return Amount",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement6(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "6.5 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '13 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4.7,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "2",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
