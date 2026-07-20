import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/widgets/datePickerHeaderSection.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/Route/widgets/graphSection.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Controllers/dashboardScreenControllerForGM.dart';
import '../../../Widgets/pendingDetailsCardGM.dart';

class RouteDetailScreenForGM extends StatelessWidget {
  RouteDetailScreenForGM({super.key});
  GeneralProvider mainPro = GeneralProvider();

  List<String> routeNumbers = ["111", "123", "345", "349"];

  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final provider = Provider.of<DashboardScreenProviderForGM>(context);
        final generalValue = Provider.of<GeneralProvider>(context);
        var width = constraints.maxWidth;
        var height = constraints.maxHeight;
        return Container(
          margin: EdgeInsets.only(right: width / 90),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: whiteEBEB,
                spreadRadius: 7,
                blurRadius: 10,
                offset: Offset(0, 1),
              )
            ],
          ),
          child: Scaffold(
            backgroundColor: whiteFFFF,
            body: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
                child: Column(
                  children: [
                    sizedBoxHT16,
                    _buildRouteNavigation(provider),
                    _buildMainContent(context, constraints, provider,
                        generalValue, width, height),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRouteNavigation(DashboardScreenProviderForGM provider) {
    return Container(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 13),
        child: Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: CupertinoColors.inactiveGray.withOpacity(0.34))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  provider.backToPreviousScreen();
                },
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                          color:
                              CupertinoColors.inactiveGray.withOpacity(0.34)),
                      shape: BoxShape.circle),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: grey4F4F,
                    size: 16,
                  ),
                ),
              ),
              sizedBoxWT15,
              Text_Widget(
                text: "Route",
                fontSize: 18,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(
      BuildContext context,
      BoxConstraints constraints,
      DashboardScreenProviderForGM provider,
      GeneralProvider generalValue,
      double width,
      double height) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: whiteEBEB)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDatePickerSection(context, constraints, generalValue),
              constraints.maxWidth > 900
                  ? HorizontalGraphSection()
                  : VerticalGraphSection(),
              sizedBoxHT18,
              _buildGridButtons(provider, constraints),
              _buildAddSection("Sales Executives",
                  provider.showAddSalesExecutiveDetailScreen, width, height),
              _buildGridView(constraints, 2),
              _buildAddSection("Sales Man",
                  provider.showAddSalesManDetailScreen, width, height),
              _buildGridView(constraints, 2),
              _buildAddSection(
                  "Driver", provider.showAddDriverDetailScreen, width, height),
              _buildGridView(constraints, 2),
              _buildBuildingSection(provider, width, height),
              sizedBoxHT18,
              _buildBuildingContainers(context),
              sizedBoxHT18,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDatePickerSection(BuildContext context,
      BoxConstraints constraints, GeneralProvider generalValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: constraints.minWidth > 900
          ? Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Container(height: 110, child: HorizontalCalendar(staffRegionId: '',)),
                ),
                sizedBoxHT10,
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      _buildDatePicker(
                          context,
                          "From Date",
                          generalValue.selectedFromDateInSalesRout,
                          generalValue.fromeDatepickerForSalesRoute),
                      sizedBoxHT15,
                      _buildDatePicker(
                          context,
                          "To Date",
                          generalValue.selectedToDateInSalesRout,
                          generalValue.ToDatepickerForSalesRoute),
                    ],
                  ),
                ),
              ],
            )
          : ResponsiveDatePickerHeaderSection(),
    );
  }

  Widget _buildDatePicker(BuildContext context, String label,
      DateTime? selectedDate, Function(BuildContext) onTap) {
    return InkWell(
      onTap: () => onTap(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
        decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: CupertinoColors.inactiveGray.withOpacity(0.34),
                width: 1)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            selectedDate != null
                ? Text(DateFormat('dd/MM/yyyy').format(selectedDate))
                : Text(label,
                    style: GoogleFonts.poppins(
                        color: grey5454,
                        fontWeight: FontWeight.w400,
                        fontSize: 14)),
            const Icon(Icons.calendar_month, color: grey5454),
          ],
        ),
      ),
    );
  }

  Widget _buildGridButtons(
      DashboardScreenProviderForGM provider, BoxConstraints constraints) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: GridView(
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: constraints.maxWidth > 900
                ? 5
                : constraints.maxWidth > 550
                    ? 3
                    : 2,
            mainAxisExtent: 60,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10),
        children: [
          _buildGridButton(
              "118",
              "New Customer",
              "assets/web/icons/activeCustomers.png",
              provider.showNewCustomerScreen),
          _buildGridButton(
              "280", "Enquiries", "assets/web/icons/person3.png", () {}),
          _buildGridButton("402", "Service Agreement",
              "assets/images/notePad.png", provider.showServiceAgreementScreen),
          _buildGridButton(
              "78",
              "Missing Adjustment",
              "assets/images/playlist_add_check.png",
              provider.showMissingAdjustmentScreen),
          _buildGridButton(
              "1,200 AED",
              "Product Sales Report",
              "assets/web/icons/Product Sale.png",
              provider.showProductWiseSalesReportScreen),
        ],
      ),
    );
  }

  Widget _buildGridButton(
      String count, String label, String iconPath, Function onTap) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: CupertinoColors.inactiveGray.withOpacity(0.34),
                width: 1)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(iconPath, scale: 4),
            const SizedBox(width: 5),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(count,
                    style: GoogleFonts.inter(
                        color: black1111,
                        fontWeight: FontWeight.w600,
                        fontSize: 16)),
                Text(label,
                    style: GoogleFonts.inter(
                        color: grey5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 10)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddSection(
      String title, Function onTap, double width, double height) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: title,
            fontSize: 16,
            fontweight: FontWeight.w400,
            color: black1111,
          ),
          InkWell(
            onTap: () => onTap(),
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width / 106, vertical: height / 400),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width / 64),
                  border: Border.all(color: blue3F9D)),
              child: Row(
                children: [
                  Icon(CupertinoIcons.add_circled, color: blue3F9D, size: 17),
                  SizedBox(width: 5),
                  Text_Widget(
                    text: 'Add',
                    fontSize: 14,
                    fontweight: wt500,
                    color: blue3F9D,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGridView(BoxConstraints constraints, int itemCount) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: constraints.maxWidth > 900 ? 2 : 1,
          crossAxisSpacing: 20,
          mainAxisSpacing: 16,
          mainAxisExtent: 190),
      shrinkWrap: true,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return _buildGridItem();
      },
    );
  }

  Widget _buildGridItem() {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: whiteEEEE),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 90,
                  width: 90,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    image: DecorationImage(
                      image: AssetImage("assets/images/Ahsan.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Ahsan Abdullah",
                        fontSize: 14,
                        fontweight: FontWeight.w500,
                        color: black1111,
                      ),
                      SizedBox(width: 5),
                      _buildEmployeeDetails(),
                    ],
                  ),
                ),
                InkWell(
                    onTap: () {},
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: blueF3FF),
                      child: Row(
                        children: [
                          Icon(Icons.change_circle_outlined,
                              color: blue3F9D, size: 17),
                          SizedBox(width: 5),
                          Text_Widget(
                            text: 'Change',
                            fontSize: 14,
                            color: blue3F9D,
                          )
                        ],
                      ),
                    )),
              ],
            ),
            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildRouteNumbers(),
                      sizedBoxWT5,
                    ],
                  ),
                ),
                Row(
                  children: [
                    Image.asset('assets/whatsAppButton.png', scale: 2.8),
                    SizedBox(width: 5),
                    Image.asset('assets/callButton.png', scale: 2.8),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildEmployeeDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "EMP ID ",
                style: GoogleFonts.poppins(
                    fontSize: 10, color: grey5454, fontWeight: FontWeight.w400),
              ),
              TextSpan(
                text: "1030",
                style: GoogleFonts.poppins(
                    fontSize: 12, color: blue008E, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        SizedBox(width: 5),
        const Text_Widget(
          text: "055 7483347",
          fontSize: 10,
          fontweight: FontWeight.w400,
          color: grey5454,
        ),
        SizedBox(width: 5),
        const Text_Widget(
          text: "EID 784 9876 12345671",
          fontSize: 10,
          fontweight: FontWeight.w400,
          color: grey5454,
        ),
      ],
    );
  }

  Widget _buildRouteNumbers() {
    return routeNumbers.length > 1
        ? Container(
            padding:
                const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(26),
                  bottomRight: Radius.circular(26)),
              color: blueDBF3,
            ),
            child: Row(
              children: [
                const Text_Widget(
                  text: "In charge Route",
                  fontSize: 10,
                  fontweight: FontWeight.w400,
                  color: blue2C3F,
                ),
                sizedBoxWT5,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: routeNumbers.map((route) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text_Widget(
                              text: route,
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          )
        : Container(
            padding:
                const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(26),
                  bottomRight: Radius.circular(26)),
              color: blueDBF3,
            ),
            child: Row(
              children: [
                const Text_Widget(
                  text: "In charge Route",
                  fontSize: 10,
                  fontweight: FontWeight.w400,
                  color: blue2C3F,
                ),
                sizedBoxWT5,
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: routeNumbers[0],
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          );
  }

  Widget _buildBuildingSection(
      DashboardScreenProviderForGM provider, double width, double height) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
            child: Text_Widget(
          text: 'Buildings',
          fontSize: 16,
          fontweight: FontWeight.w400,
          color: black1111,
        )),
        sizedBoxWT8,
        InkWell(
          onTap: () {
            provider.showBuildSettingsDetailsScreen();
          },
          child: Padding(
            padding: const EdgeInsets.only(right: 23),
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width / 106, vertical: height / 400),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(width / 64),
                  border: Border.all(color: blue3F9D)),
              child: Row(
                children: [
                  Icon(CupertinoIcons.add_circled, color: blue3F9D, size: 17),
                  SizedBox(width: 5),
                  Text_Widget(
                    text: 'Building Settings',
                    fontSize: 14,
                    fontweight: wt500,
                    color: blue3F9D,
                  )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildBuildingContainers(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: PendingDetailsCardGM(
            showFloorToggleButton: true,
            showDeliveryButton: true,
            bottleCount: '100',
            locationName: '109 A - SHADIYA STC BUILDING',
            shareToDriveButtonName: 'Change Day or Route',
          ),
        ),
      ],
    );
  }
}
