import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/CRM/Service_Status/view/serviceReportScreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/Branch Controller/crmController.dart';
import 'Service_Status_Facility.dart';
import 'Service_Status_Sale.dart';

class ServiceStatusTabbarGM extends StatefulWidget {
  const ServiceStatusTabbarGM({Key? key}) : super(key: key);

  @override
  _ServiceStatusTabbarGMState createState() => _ServiceStatusTabbarGMState();
}

class _ServiceStatusTabbarGMState extends State<ServiceStatusTabbarGM> {
  String selectedCategory = "Facility"; // Default category

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: whiteEBEB)),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              height: 100,
              // padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: blue96E3,
                image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/blueBgBox.png",
                    ),
                    fit: BoxFit.fitWidth),
                borderRadius: BorderRadius.circular(80),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(height: 10),
                  Text(
                    "Service  Overview",
                    style: GoogleFonts.balooBhaijaan2(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: whiteFFFF),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 300,
                        decoration: BoxDecoration(
                          color: whiteFAFA,
                          borderRadius: BorderRadius.circular(
                              10), // Updated border radius
                          image: const DecorationImage(
                            image: AssetImage("assets/images/whiteBgBox.png"),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GradientText(
                              text: "138",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF0596FD),
                                  Color(0xFF007FE6),
                                  Color(0xFF0075E1),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            Text_Widget(
                              text: "Total",
                              fontSize: 12,
                              fontweight: FontWeight.w500,
                              color: blue017A,
                            ),
                            SizedBox(
                              height: 2,
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT10,
                      Container(
                        width: 300,
                        decoration: BoxDecoration(
                          color: whiteFAFA,
                          borderRadius: BorderRadius.circular(
                              10), // Updated border radius
                          image: const DecorationImage(
                            image: AssetImage("assets/images/whiteBgBox.png"),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GradientText(
                              text: "100",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFF00CF75),
                                  Color(0xFF00BC5E),
                                  Color(0xFF009E2D),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            Text_Widget(
                              text: "Completed",
                              fontSize: 12,
                              fontweight: FontWeight.w500,
                              color: green01AD,
                            ),
                            SizedBox(
                              height: 2,
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT10,
                      Container(
                        width: 300,
                        decoration: BoxDecoration(
                          color: whiteFAFA,
                          borderRadius: BorderRadius.circular(
                              10), // Updated border radius
                          image: const DecorationImage(
                            image: AssetImage("assets/images/whiteBgBox.png"),
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GradientText(
                              text: "38",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFF8BA00),
                                  Color(0xFFF6A900),
                                  Color(0xFFF29200),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            Text_Widget(
                              text: "Pending",
                              fontSize: 12,
                              fontweight: FontWeight.w500,
                              color: yellowF49D,
                            ),
                            SizedBox(
                              height: 2,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT15,
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomToggle(
                      categories: const ['Facility', 'Sales'],
                      selectedCategory: selectedCategory,
                      selectedContainerColor: Colors.blue,
                      onCategorySelected: (category) {
                        setState(() {
                          selectedCategory =
                              category; // Update the selected category
                        });
                      },
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: grey),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 4), // Shadow position
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon:
                              Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText: "Search Customer Name, Product",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: () {
                        Provider.of<CRMController>(context, listen: false)
                            .selectFromDate(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month,
                                color: black5454, size: 24),
                            const SizedBox(width: 5),
                            Text(
                              "From Date",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: black1111,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: () {
                        Provider.of<CRMController>(context, listen: false)
                            .selectToDate(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month,
                                color: black5454, size: 24),
                            const SizedBox(width: 5),
                            Text(
                              "To Date",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: black1111,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    flex: 1,
                    child: InkWell(
                      onTap: () {
                        provider.showServiceReportScreen();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 15),
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/icons/report.png", scale: 5),
                            const SizedBox(width: 5),
                            Text_Widget(
                              text: 'Service Report',
                              fontSize: 15,
                              fontweight: FontWeight.w500,
                              color: whiteF4F4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: selectedCategory == "Facility"
                  ? ServiceStatusFacilityGM() // Facility view
                  : ServiceStatusSaleGM(), // Sales view
            ),
          ],
        ),
      ),
    );
  }
}

class CustomToggle extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Color selectedContainerColor;

  const CustomToggle({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.selectedContainerColor = const Color(0xFF0095E5),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.map((category) {
          final isSelected = selectedCategory == category;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                onCategorySelected(
                    category); // Notify parent to update the category
              },
              child: Container(
                decoration: BoxDecoration(
                  color:
                      isSelected ? selectedContainerColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[700],
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
