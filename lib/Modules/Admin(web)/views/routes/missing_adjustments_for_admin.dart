import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class MissingAdjustmentsForAdmin extends StatelessWidget {
  const MissingAdjustmentsForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    final mainPro = Provider.of<AdminProvider>(context, listen: false);
    return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Consumer<AdminProvider>(builder: (context, value, child) {
            String selectedCategory =
                value.selectedRouteCategoryForMissingOrExcessAdjust;

            double dateContainerWidth =
                selectedCategory == 'Excess' ? width / 4 : width / 10.14;

            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(context, width),
                  sizedBoxHT20,
                  Container(
                    padding: EdgeInsets.all(width / 80),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: whiteFFFF,
                      border: Border.all(color: whiteEBEB),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: SizedBox(
                                width: width / 2.31,
                                child: CustomToggleSwitchForRoute(
                                  selectedContainerColor: blue8ED0,
                                  categories: const ['Missing', 'Excess'],
                                  selectedCategory: selectedCategory,
                                  onCategorySelected: (category) {
                                    value
                                        .setRouteCategoryForMissingOrExcessAdjust(
                                            category);
                                  },
                                  onToggleIndexChanged: (index) {
                                    value.setPageIndex;
                                  },
                                ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InkWell(
                                  onTap: () => mainPro.selectFromDate(context),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: dateContainerWidth,
                                    padding: EdgeInsets.all(width / 160),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(
                                            width / 106.66),
                                        border: Border.all(color: whiteEBEB)),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: width / 53.33,
                                        ),
                                        sizedBoxWT8,
                                        Flexible(
                                          child: mainPro.selectedFromDateMA !=
                                                  null
                                              ? Text(
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(mainPro
                                                          .selectedFromDateMA!),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 91.42,
                                                  ),
                                                )
                                              : Text("From Date",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: grey5454,
                                                    fontWeight: wt400,
                                                    fontSize: width / 91.42,
                                                  )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () => mainPro.selectToDate(context),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: dateContainerWidth,
                                    padding: EdgeInsets.all(width / 160),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(
                                            width / 106.66),
                                        border: Border.all(color: whiteEBEB)),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: width / 53.33,
                                        ),
                                        sizedBoxWT8,
                                        Flexible(
                                          child: mainPro.selectedToDateMA !=
                                                  null
                                              ? Text(
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(mainPro
                                                          .selectedToDateMA!),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 91.42,
                                                  ),
                                                )
                                              : Text("To Date",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: grey5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: width / 91.42,
                                                  )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT20,
                        _getContentForSelectedCategoryForMissingOrExcess(
                            value.selectedRouteCategoryForMissingOrExcessAdjust,
                            context),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ));
  }

  Widget _buildHeader(BuildContext context, double width) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        InkWell(
          onTap: () => provider.backToRoutScreen(),
          child: Icon(Icons.arrow_back_ios_new, size: width / 53.33),
        ),
        sizedBoxWT5,
        Text_Widget(
          text: 'Missing Adjustments',
          fontSize: width / 71.11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}

Widget _getContentForSelectedCategoryForMissingOrExcess(
    String category, BuildContext context) {
  switch (category) {
    case "Missing":
      return missingViewScreen(context);
    case "Excess":
      return excessViewScreen(context);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

Widget missingViewScreen(BuildContext context) {
  final provider = Provider.of<SalesManagerHomeScreenProvider>(context);
  var width = MediaQuery.of(context).size.width;
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  return Column(
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/user-group.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("4",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("Customers",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
            sizedBoxWT10,
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/web/icons/emptyGallonBottleNew.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("8",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("5 Gallon Bottles",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      sizedBoxHT10,
      Consumer2<AdminProvider,DashboardScreenProviderForAdmin>(builder: (context, adPro,dsPro, child) {
        return ListView.builder(
          itemCount: adPro.missingProductsListAdmin.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            var item=adPro.missingProductsListAdmin[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: EdgeInsets.all(width / 80),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width / 106.66),
                  border: Border.all(color: whiteEBEB),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/location.png',
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          child: Text_Widget(
                                            text: dsPro.selectedRegionForAdjustments.toString(),
                                            fontSize: width / 91.42,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Text_Widget(
                                      text: 'Arif Khan',
                                      fontSize: width / 91.42,
                                      fontweight: wt500,
                                      color: grey5454,
                                    )
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/icons/routeIcon.png',
                                          width: width / 53.33,
                                          height: width / 53.33,
                                          color: black1111,
                                        ),
                                        sizedBoxWT5,
                                        Flexible(
                                          // Added Flexible
                                          child: Text_Widget(
                                            text: dsPro.selectedRouteForAgreements.toString(),
                                            fontSize: width / 91.42,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text:   "${item.productsList.fold(0.0, (innerSum, p) =>
                                    innerSum + (p.quantity != 0 ? p.quantity * p.price : 0.0)
                                    )} AED",
                                    fontSize: width / 91.42,
                                    fontweight: wt500,
                                    color: red3B30,
                                  ),
                                  sizedBoxHT20,
                                  Text_Widget(
                                  text:  outputDateFormat.format(item.addedDate),
                                    fontSize: width / 91.42,
                                    color: grey5454,
                                    fontweight: wt500,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT20,
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          ListView.builder(
                              shrinkWrap: true,
                              itemCount: item.productsList.length,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context58, int index2) {
                                ProductsForSalesManagerModel item2=item.productsList[index2];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(item2.productName,
                                          style: GoogleFonts.poppins(
                                            color: black1111,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          )),
                                      SizedBox(
                                        width: width / 3.8,
                                        child: Consumer<AdminProvider>(
                                            builder: (context1, value1, child) {
                                              return Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      value1.decrementMissing(item2);
                                                    },
                                                    child: const CircleAvatar(
                                                      radius: 14,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.minus,
                                                        color: blue2C3F,
                                                        size: 17,
                                                      ),
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: item2.quantity.toString(),
                                                    // text: value1.valuesMissingCount[index].toString(),
                                                    fontSize: 17,
                                                    fontweight: wt500,
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      value1.incrementMissing(item2);
                                                    },
                                                    child: const CircleAvatar(
                                                      radius: 14,
                                                      backgroundColor: blueF3FF,
                                                      child: Icon(
                                                        CupertinoIcons.plus,
                                                        color: blue2C3F,
                                                        size: 17,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                      ),
                                    ],
                                  ),
                                );
                              }
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: width / 256,
                                    horizontal: width / 67.36,
                                  ),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(45.71),
                                      border: Border.all(
                                          color: grey5454, width: 0.6)),
                                  child: Center(
                                      child: Text_Widget(
                                    text: 'Reject',
                                    fontSize: width / 91.42,
                                    fontweight: wt600,
                                    color: red3B30,
                                  )),
                                ),
                              ),
                              SizedBox(width: width / 128),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: width / 256,
                                    horizontal: width / 67.36,
                                  ),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(45.71),
                                      border: Border.all(
                                          color: grey5454, width: 0.6)),
                                  child: Center(
                                      child: Text_Widget(
                                    text: 'Approve',
                                    fontSize: width / 91.42,
                                    fontweight: wt600,
                                    color: greenC759,
                                  )),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      })
    ],
  );
}

Widget excessViewScreen(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  List<String> routeHeads = [
    "Route 105",
    "Route 106",
    "Route 107",
  ];
  return Column(
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/user-group.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("4",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("Customers",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
            sizedBoxWT10,
            Container(
              width: width / 4.95,
              padding: EdgeInsets.all(width / 91.42),
              decoration: BoxDecoration(
                  color: blueDAEE,
                  borderRadius: BorderRadius.circular(width / 128)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/web/icons/emptyGallonBottleNew.png",
                    width: width / 38.78,
                    height: width / 38.78,
                    color: blue008E,
                  ),
                  sizedBoxWT10,
                  Flexible(
                    // Added Flexible
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("8",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: width / 80,
                            )),
                        Text("5 Gallon Bottles",
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: grey5454,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 142.22,
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      sizedBoxHT10,
      ListView.builder(
        itemCount: routeHeads.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: whiteEBEB),
                color: whiteFFFF,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/images/routeimg.png",
                        scale: 3.3,
                        color: black0000,
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Text(
                        routeHeads[index],
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text("23/08/2025",
                      style: GoogleFonts.poppins(
                        color: grey5454,
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      )),
                  SizedBox(
                    height: 8,
                  ),
                  Divider(
                    height: 0.04,
                    color: grey9B9B.withOpacity(0.4),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Filled Five Gallon Bottle",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text("2",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                            )),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      )
    ],
  );
}
