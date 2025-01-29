import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/sale_executive_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/StatisticsView/salesman_for_Route.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import '../add_sales_executive.dart';
import '../Addsalesman_FoRoute.dart';
import '../BuildingSettings.dart';
import '../add_driver_for_route.dart';
import 'driver_for_route.dart';

class RouteDetailsScreen extends StatelessWidget {
  const RouteDetailsScreen({super.key});

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Route',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            sliver: SliverList(
              delegate: SliverChildListDelegate([

                _buildOptimizedSection(
                  child: _buildCalendarContainer(),
                  bottomPadding: 10,
                ),
                _buildOptimizedSection(
                  child: _buildTodayOverviewTitle(),
                  bottomPadding: 10,
                ),
                _buildOptimizedSection(
                  child: _buildStatusLegend(),
                  bottomPadding: 10,
                ),
                _buildOptimizedSection(
                  child: _buildProgressBarsColumn(context),
                  bottomPadding: 10,
                ),
                _buildOptimizedSection(
                  child: _buildRowContainers(),
                  bottomPadding: 20,
                ),
                _buildSectionWithHeader(
                  title: 'Sales Executives',
                  onAddTap: () => callNext(AddSalesExecutive(), context),
                  child: _buildSalesExecutiveContent(context),
                ),
                _buildSectionWithHeader(
                  title: 'Salesman',
                  onAddTap: () => callNext(AddSalesmanScreen(), context),
                  child: _buildSalesmanContent(context),
                ),
                _buildSectionWithHeader(
                  title: 'Driver',
                  onAddTap: () => callNext(AddDriverForRoute(), context),
                  child: _buildDriverContent(context),
                ),
                sizedBoxHT10,
                _buildBuildingTitleHeader(
                    title: 'Buildings',
                    onTap: () { callNext(const BuildingSettings(), context); }
                ),
                sizedBoxHT20,
                _buildBuildingContainers(context),
                sizedBoxHT10,
              ]),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildProgressBarsColumn(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, provider, _) {
        return Column(
          children: List.generate(
            4,
                (index) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildProgressBarItem(
                  MediaQuery.of(context).size.width,
                  index,
                  provider
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptimizedSection({
    required Widget child,
    double bottomPadding = 10,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: child,
    );
  }

  Widget _buildSectionWithHeader({
    required String title,
    required VoidCallback onAddTap,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildOptimizedSection(
          child: _buildTitleHeader(
            title: title,
            onTap: onAddTap,
            backgroundColor: blue3F9D,
          ),
          bottomPadding: 20,
        ),
        child,
      ],
    );
  }

  Widget _buildSalesExecutiveContent(BuildContext context) {
    List<List<String>> routeNumbersList = [
      ["102", "110", "111"],
      ["202", "210", "211"],
      ["302", "310", "311"],

    ];
    List<String> personNames = [
      'Arif Khan',
      'Meera Patel',
      'John Doe',

    ];
    return _buildOptimizedSection(
      child:
          ListView.builder(
            itemCount: personNames.length,
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),

                child: InkWell(
                  onTap: () {
                    callNext(SaleExecutiveForRoute(personName: personNames[index], routeNumber: routeNumbersList[index]), context);
                  },
                  child: Container(
                    child:  _buildContainersCard(
                      context,
                      routeNumbers:routeNumbersList[index],
                      personImage: 'assets/images/personimg.png',
                      personName:personNames[index],
                    ),
                  ),
                ));

          },),

    );
  }

  Widget _buildSalesmanContent(BuildContext context) {
    List<String> personImage = [
      'assets/images/Rahman.png',
      "assets/images/rashid.png"
    ];
    List<String> personName = ["Rahman", "Rashid"];
    List<String> personRoute = ["109-A", "109-B"];

    return Column(
      children: [
        ListView.builder(
          itemCount: personName.length, // Use the length of your lists
          shrinkWrap: true,
          physics: const ScrollPhysics(),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                callNext( SalesManForRoute(personName: personName[index], personImage: personImage[index], personRoute: [personRoute[index]]), context);
              },
              child: Container(
                child: _buildOptimizedSection(
                  child: _buildContainersCard(
                    context,
                    routeNumbers: [personRoute[index]], // Pass as a list
                    personImage: personImage[index],
                    personName: personName[index],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }


  Widget _buildDriverContent(BuildContext context) {
    // Separate lists for route numbers and person names
    List<String> routeNumbers = ["109", "110", "111", "112",];
    List<String> personNames = [
      "Ahsan Abdullah",
      "Bilal Ahmed",
      "Faisal Khan",
      "Hassan Ali",

    ];

    return ListView.builder(
      itemCount: routeNumbers.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            callNext(DriverForRoute(personName: personNames[index], routeNumber: [routeNumbers[index]],), context);
          },
          child: Container(
            child: _buildOptimizedSection(
              child: _buildContainersCard(
                context,
                routeNumbers: [routeNumbers[index]],
                personImage: 'assets/images/Ahsan.png',
                personName: personNames[index],
              ),
            ),
          ),
        );
      },
    );
  }


  Widget _buildCalendarContainer() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const HorizontalCalendar(),
    );
  }

  Widget _buildTodayOverviewTitle() {
    return Text(
      "Today's Overview",
      style: GoogleFonts.inter(
        color: black1111,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      ),
    );
  }

  void showChangeRouteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return _buildOptimizedRouteChangeDialog(dialogContext);
      },
    );
  }

  AlertDialog _buildOptimizedRouteChangeDialog(BuildContext context) {
    return AlertDialog(
      backgroundColor: whiteF4F4,
      insetPadding: const EdgeInsets.symmetric(horizontal: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Container(
        width: 400,
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text_Widget(
              text: 'Change Route',
              fontSize: font14,
              fontweight: wt600,
              color: black1111,
            ),
            // Existing dialog content remains the same
            const DropDownButton_Widget(
              items: ['Fujaira','Deira','Jumeirah',' Al Barsha','Dubai'],
              label: 'Dubai',
              title: 'Region',
              textColor: black1111,
            ),
            const DropDownButton_Widget(
              items: ['Fujaira','Deira','Jumeirah',' Al Barsha','Dubai'],
              label: 'Dubai',
              title: 'Change to',
              textColor: black1111,
            ),
            const DropDownButton_Widget(
              items: ['Section A','Section B'],
              label: 'Section A',
              title: 'Building Section',
              textColor: black1111,
            ),

            sizedBoxHT10,
            Row(
              children: [
                Expanded(
                  child: SecondaryButton_Widget(text: 'Cancel', onPressed: (){
                   back(context);
                  }),
                ),
                sizedBoxWT5,
                Expanded(
                  child: PrimaryButton_Widget(text: 'Send Requests', onPressed: (){
                    back(context);
                  }),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatusLegend() {
    return Row(
      children: [
        _buildStatusItem(Colors.white, "Total"),
        sizedBoxWT10,
        _buildStatusItem(green34C7, "Delivered"),
        sizedBoxWT10,
        _buildStatusItem(blue32AD, "Pending"),
        sizedBoxWT10,
        _buildStatusItem(redFF3B30, "Cancelled"),
      ],
    );
  }

  Widget _buildStatusItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 12,
          width: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: color == Colors.white
                ? Border.all(color: black0000.withOpacity(0.04), width: 1)
                : null,
          ),
        ),
        const SizedBox(width: 3),
        Text(
          label,
          style: GoogleFonts.inter(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        )
      ],
    );
  }

  Widget _buildContainersCard(BuildContext context, {
        required List<String> routeNumbers,
        required String personImage,
        required String personName,
      }) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 70,
                width: width / 4.9,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  image: DecorationImage(
                    image: AssetImage(personImage),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              sizedBoxWT5,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: personName,
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                        GestureDetector(
                          onTap: (){
                            showChangeRouteDialog(context);
                          },
                          child: Container(
                            width: 97,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: blueDBF3,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.change_circle_outlined,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                                sizedBoxWT3,
                                Text_Widget(
                                  text: 'Change',
                                  fontSize: 14,
                                  fontweight: wt500,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "EMP ID ",
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "1030",
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: blue008E,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxWT3,
                              const Text_Widget(
                                text: "055 7483347",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              sizedBoxWT3,
                              const Text_Widget(
                                text: "EID 784 9876 12345671",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT20,
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Image.asset(
                                'assets/mapButton.png',
                                scale: 2.8,
                              ),
                              sizedBoxWT5,
                              Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 2.8,
                              ),
                              sizedBoxWT5,
                              Image.asset(
                                'assets/callButton.png',
                                scale: 2.8,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
              ),

            ],
          ),

          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              routeNumbers.length > 1
                  ? Container(
                padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(26),
                    bottomRight: Radius.circular(26),
                  ),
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
                        children: [
                          ...routeNumbers.map((route) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              )
                  : Container(
                padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(26),
                    bottomRight: Radius.circular(26),
                  ),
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
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
              ),
              sizedBoxWT5,
            ],
          )

        ],
      ),
    );
  }

  Widget _buildTitleHeader({
    required String title,
    required VoidCallback onTap,

    required Color backgroundColor,

  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            color: black1111,
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
        ),
        InkWell(
          onTap: onTap,
          child: Container(
            width: 80,
            padding: const EdgeInsets.only(top: 4,  bottom: 4,),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: blue3F9D, width: 1),
              color: Colors.transparent,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_circle_outline, color: blue3F9D,size: 18,),
                const SizedBox(width: 3),
                Text_Widget(text: 'Add', fontSize: 14, fontweight: wt500,color: blue3F9D,),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBuildingContainers(BuildContext context) {

    final List<String> bottleCounts = ['100', '200', '150'];
    final List<String> locationNames = [
      '109 A - SHADIYA STC BUILDING',
      '210 B - RASHID TOWER',
      '305 C - HADIYA PLAZA'
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: bottleCounts.length,
      itemBuilder: (context, index) => PendingDetailsCardWidget(
        showFloorToggleButton: true,
        showDeliveryButton: true,
        bottleCount: bottleCounts[index],
        locationName: locationNames[index],
        shareToDriveButtonName: 'Change Day or Route',
      ),
      separatorBuilder: (context, index) => sizedBoxHT10, // Add the SizedBox as a separator
    );
  }

  Widget _buildRowContainers() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
            decoration: BoxDecoration(
              color: blueEEF8,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/agreement.png',
                  scale: 4,
                  color: blue8ED0,
                ),
                sizedBoxWT10,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text_Widget(
                        text: '8',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      Text_Widget(
                        text: 'Service Agreements',
                        fontSize: 10,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        sizedBoxWT10,
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
            decoration: BoxDecoration(
              color: blueEEF8,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/playlist_add_check.png',
                  scale: 4,
                  color: blue8ED0,
                ),
                sizedBoxWT10,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text_Widget(
                        text: '1',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      Text_Widget(
                        text: 'Lost Adjustments',
                        fontSize: 10,
                        fontweight: wt500,
                        color: grey5454,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBarItem(double width, int index, MainProvider provider) {
    final progressBarItem = provider.progressBarsForRoute[index];
    List<String> percentText = ['60','182','560','40'];

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: blueEEF8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
              width: width/5,
              child: _buildItemIcon(index)),
          const SizedBox(width: 5),
          Expanded(child: _buildProgressBar(width, progressBarItem)),
          const SizedBox(width: 5),
          _buildTotalCountContainer(percentText[index]),
        ],
      ),
    );
  }

  Widget _buildItemIcon(int index) {
    final iconDetails = [
      (
      "assets/images/buildings.png",
      "Buildings",
      4.0,
      blue8ED0
      ),
      (
      "assets/images/user-group.png",
      "Customers",
      3.8,
      blue8ED0
      ),
      (
      "assets/images/waterbottle.png",
      "Bottles",
      4.0,
      blue8ED0
      ),
      (
      "assets/images/orderbox.png",
      "Phone Orders",
      4.0,
      blue8ED0
      )
    ];

    final details = iconDetails[index];
    final color = details.$4;

    return Column(
      children: [
        Image.asset(
          details.$1,
          scale: details.$3,
          color: color,
        ),
        Text(
          details.$2,
          style: GoogleFonts.poppins(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 10,
          ),
        )
      ],
    );
  }

  Widget _buildProgressBar(double width, dynamic progressBarItem) {
    return Stack(
      children: [
        Container(
          width: width / 1.5,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.grey[300],
          ),
        ),
        Row(
          children: [
            _buildProgressSection(
              progressBarItem.percentage1.toInt(),
              green34C7,
              isLeftRounded: progressBarItem.percentage2 == 0 && progressBarItem.percentage3 == 0,
            ),
            _buildProgressSection(
              progressBarItem.percentage2.toInt(),
              Colors.red.shade400,
            ),
            _buildProgressSection(
              progressBarItem.percentage3.toInt(),
              blue32AD,
              isRightRounded: progressBarItem.percentage1 == 0 && progressBarItem.percentage2 == 0,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressSection(
      int percentage,
      Color color,
      {bool isLeftRounded = false,
        bool isRightRounded = false}
      ) {
    return Expanded(
      flex: percentage,
      child: Container(
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(isLeftRounded ? 4 : 0),
            right: Radius.circular(isRightRounded ? 4 : 0),
          ),
        ),
        child: percentage != 0
            ? Padding(
          padding: const EdgeInsets.only(left: 3),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              percentage.toString(),
              style: GoogleFonts.inter(
                color: whiteFFFF,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        )
            : const SizedBox(),
      ),
    );
  }

  Widget _buildTotalCountContainer(String percentageText) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: whiteFFFF,
      ),
      child: Text(
        percentageText,
        style: GoogleFonts.inter(
          color: black1111,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildBuildingTitleHeader({
    required String title,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            color: black1111,
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
        ),
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.only(top: 4, right: 8, bottom: 4, left: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: blueDBF3,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                  Image.asset('assets/images/buildingSettings.png',scale: 4,color: blue3F9D,),
                const SizedBox(width: 3),
                Text_Widget(text: 'Building Settings', fontSize: 14, fontweight: wt500,color: blue3F9D,),
              ],
            ),
          ),
        ),
      ],
    );
  }

}
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/sale_executive_for_route.dart';
// import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/StatisticsView/salesman_for_Route.dart';
// import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
// import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
// import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import '../../../../../Constants/fontSize.dart';
// import '../../../../../Constants/fontWeights.dart';
// import '../../../../../Providers/MainProvider.dart';
// import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
// import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
// import '../../SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
// import '../add_sales_executive.dart';
// import '../Addsalesman_FoRoute.dart';
// import '../BuildingSettings.dart';
// import '../add_driver_for_route.dart';
// import 'driver_for_route.dart';
//
// class RouteDetailsScreen extends StatelessWidget {
//   const RouteDetailsScreen({super.key});
//
//   @override
//
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: const Appbar_Widget(
//         title: 'Route',
//         fontSize: 16,
//         fontWeight: FontWeight.w600,
//       ),
//       body: CustomScrollView(
//         slivers: [
//           SliverPadding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             sliver: SliverList(
//               delegate: SliverChildListDelegate([
//
//                 _buildOptimizedSection(
//                   child: _buildCalendarContainer(),
//                   bottomPadding: 10,
//                 ),
//                 _buildOptimizedSection(
//                   child: _buildTodayOverviewTitle(),
//                   bottomPadding: 10,
//                 ),
//                 _buildOptimizedSection(
//                   child: _buildStatusLegend(),
//                   bottomPadding: 10,
//                 ),
//                 _buildOptimizedSection(
//                   child: _buildProgressBarsColumn(context),
//                   bottomPadding: 10,
//                 ),
//                 _buildOptimizedSection(
//                   child: _buildRowContainers(),
//                   bottomPadding: 20,
//                 ),
//                 _buildSectionWithHeader(
//                   title: 'Sales Executives',
//                   onAddTap: () => callNext(AddSalesExecutive(), context),
//                   child: _buildSalesExecutiveContent(context),
//                 ),
//                 _buildSectionWithHeader(
//                   title: 'Salesman',
//                   onAddTap: () => callNext(AddSalesmanScreen(), context),
//                   child: _buildSalesmanContent(context),
//                 ),
//                 _buildSectionWithHeader(
//                   title: 'Driver',
//                   onAddTap: () => callNext(AddDriverForRoute(), context),
//                   child: _buildDriverContent(context),
//                 ),
//                 sizedBoxHT10,
//                 _buildBuildingTitleHeader(
//                     title: 'Buildings',
//                     onTap: () { callNext(const BuildingSettings(), context); }
//                 ),
//                 sizedBoxHT20,
//                 _buildBuildingContainers(context),
//                 sizedBoxHT10,
//               ]),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _buildProgressBarsColumn(BuildContext context) {
//     return Consumer<MainProvider>(
//       builder: (context, provider, _) {
//         return Column(
//           children: List.generate(
//             4,
//                 (index) => Padding(
//               padding: const EdgeInsets.only(bottom: 10),
//               child: _buildProgressBarItem(
//                   MediaQuery.of(context).size.width,
//                   index,
//                   provider
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildOptimizedSection({
//     required Widget child,
//     double bottomPadding = 10,
//   }) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: bottomPadding),
//       child: child,
//     );
//   }
//
//   Widget _buildSectionWithHeader({
//     required String title,
//     required VoidCallback onAddTap,
//     required Widget child,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildOptimizedSection(
//           child: _buildTitleHeader(
//             title: title,
//             onTap: onAddTap,
//             backgroundColor: blue3F9D,
//           ),
//           bottomPadding: 20,
//         ),
//         child,
//       ],
//     );
//   }
//
//   Widget _buildSalesExecutiveContent(BuildContext context) {
//     return InkWell(
//       onTap: () => callNext(const SaleExecutiveForRoute(), context),
//       child: _buildOptimizedSection(
//         child: _buildContainersCard(
//           context,
//           routeNumbers: ["102", "110", "111", '112'],
//           personImage: 'assets/images/personimg.png',
//           personName: 'Arif Khan',
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSalesmanContent(BuildContext context) {
//     return Column(
//       children: [
//         InkWell(
//           onTap: () => callNext(const SalesManForRoute(), context),
//           child: _buildOptimizedSection(
//             child: _buildContainersCard(
//               context,
//               routeNumbers: ["109-A"],
//               personImage: 'assets/images/Rahman.png',
//               personName: 'Rahman Ali',
//             ),
//           ),
//         ),
//         _buildOptimizedSection(
//           child: _buildContainersCard(
//             context,
//             routeNumbers: ["109-B"],
//             personImage: 'assets/images/rashid.png',
//             personName: 'Rashid Rasheed',
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDriverContent(BuildContext context) {
//     return InkWell(
//       onTap: () => callNext(DriverForRoute(), context),
//       child: _buildOptimizedSection(
//         child: _buildContainersCard(
//           context,
//           routeNumbers: ["109"],
//           personImage: 'assets/images/Ahsan.png',
//           personName: 'Ahsan Abdullah',
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarContainer() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: const HorizontalCalendar(),
//     );
//   }
//
//   Widget _buildTodayOverviewTitle() {
//     return Text(
//       "Today's Overview",
//       style: GoogleFonts.inter(
//         color: black1111,
//         fontWeight: FontWeight.w500,
//         fontSize: 14,
//       ),
//     );
//   }
//
//   void showChangeRouteDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext dialogContext) {
//         return _buildOptimizedRouteChangeDialog(dialogContext);
//       },
//     );
//   }
//
//   AlertDialog _buildOptimizedRouteChangeDialog(BuildContext context) {
//     return AlertDialog(
//       backgroundColor: whiteF4F4,
//       insetPadding: const EdgeInsets.symmetric(horizontal: 10),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       content: Container(
//         width: 400,
//         padding: const EdgeInsets.symmetric(vertical: 1),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text_Widget(
//               text: 'Change Route',
//               fontSize: font14,
//               fontweight: wt600,
//               color: black1111,
//             ),
//             // Existing dialog content remains the same
//             const DropDownButton_Widget(
//               items: ['Fujaira','Deira','Jumeirah',' Al Barsha','Dubai'],
//               label: 'Dubai',
//               title: 'Region',
//               textColor: black1111,
//             ),
//             const DropDownButton_Widget(
//               items: ['Fujaira','Deira','Jumeirah',' Al Barsha','Dubai'],
//               label: 'Dubai',
//               title: 'Change to',
//               textColor: black1111,
//             ),
//             const DropDownButton_Widget(
//               items: ['Section A','Section B'],
//               label: 'Section A',
//               title: 'Building Section',
//               textColor: black1111,
//             ),
//
//             sizedBoxHT10,
//             Row(
//               children: [
//                 Expanded(
//                   child: SecondaryButton_Widget(text: 'Cancel', onPressed: (){
//                    back(context);
//                   }),
//                 ),
//                 sizedBoxWT5,
//                 Expanded(
//                   child: PrimaryButton_Widget(text: 'Send Requests', onPressed: (){
//                     back(context);
//                   }),
//                 )
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStatusLegend() {
//     return Row(
//       children: [
//         _buildStatusItem(Colors.white, "Total"),
//         sizedBoxWT10,
//         _buildStatusItem(green34C7, "Delivered"),
//         sizedBoxWT10,
//         _buildStatusItem(blue32AD, "Pending"),
//         sizedBoxWT10,
//         _buildStatusItem(redFF3B30, "Cancelled"),
//       ],
//     );
//   }
//
//   Widget _buildStatusItem(Color color, String label) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           height: 12,
//           width: 12,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: color,
//             border: color == Colors.white
//                 ? Border.all(color: black0000.withOpacity(0.04), width: 1)
//                 : null,
//           ),
//         ),
//         const SizedBox(width: 3),
//         Text(
//           label,
//           style: GoogleFonts.inter(
//             color: grey5454,
//             fontWeight: FontWeight.w500,
//             fontSize: 12,
//           ),
//         )
//       ],
//     );
//   }
//
//   Widget _buildContainersCard(BuildContext context, {
//         required List<String> routeNumbers,
//         required String personImage,
//         required String personName,
//       }) {
//     final width = MediaQuery.of(context).size.width;
//
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 height: 70,
//                 width: width / 4.9,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(17),
//                   image: DecorationImage(
//                     image: AssetImage(personImage),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               sizedBoxWT5,
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text_Widget(
//                           text: personName,
//                           fontSize: 14,
//                           fontweight: FontWeight.w500,
//                           color: black1111,
//                         ),
//                         GestureDetector(
//                           onTap: (){
//                             showChangeRouteDialog(context);
//                           },
//                           child: Container(
//                             width: 97,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 8, vertical: 4),
//                             decoration: BoxDecoration(
//                               color: blueDBF3,
//                               borderRadius: BorderRadius.circular(30),
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 const Icon(
//                                   Icons.change_circle_outlined,
//                                   color: blue3F9D,
//                                   size: 18,
//                                 ),
//                                 sizedBoxWT3,
//                                 Text_Widget(
//                                   text: 'Change',
//                                   fontSize: 14,
//                                   fontweight: wt500,
//                                   color: blue3F9D,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Row(
//                       // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               RichText(
//                                 text: TextSpan(
//                                   children: [
//                                     TextSpan(
//                                       text: "EMP ID ",
//                                       style: GoogleFonts.poppins(
//                                         fontSize: 10,
//                                         color: grey5454,
//                                         fontWeight: FontWeight.w400,
//                                       ),
//                                     ),
//                                     TextSpan(
//                                       text: "1030",
//                                       style: GoogleFonts.poppins(
//                                         fontSize: 12,
//                                         color: blue008E,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               sizedBoxWT3,
//                               const Text_Widget(
//                                 text: "055 7483347",
//                                 fontSize: 10,
//                                 fontweight: FontWeight.w400,
//                                 color: grey5454,
//                               ),
//                               sizedBoxWT3,
//                               const Text_Widget(
//                                 text: "EID 784 9876 12345671",
//                                 fontSize: 10,
//                                 fontweight: FontWeight.w400,
//                                 color: grey5454,
//                               ),
//                             ],
//                           ),
//                         ),
//                         sizedBoxHT20,
//                         Expanded(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Image.asset(
//                                 'assets/mapButton.png',
//                                 scale: 2.8,
//                               ),
//                               sizedBoxWT5,
//                               Image.asset(
//                                 'assets/whatsAppButton.png',
//                                 scale: 2.8,
//                               ),
//                               sizedBoxWT5,
//                               Image.asset(
//                                 'assets/callButton.png',
//                                 scale: 2.8,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//
//                   ],
//                 ),
//               ),
//
//             ],
//           ),
//
//           sizedBoxHT10,
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               routeNumbers.length > 1
//                   ? Container(
//                 padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
//                 decoration: const BoxDecoration(
//                   borderRadius: BorderRadius.only(
//                     topRight: Radius.circular(26),
//                     bottomRight: Radius.circular(26),
//                   ),
//                   color: blueDBF3,
//                 ),
//                 child: Row(
//                   children: [
//                     const Text_Widget(
//                       text: "In charge Route",
//                       fontSize: 10,
//                       fontweight: FontWeight.w400,
//                       color: blue2C3F,
//                     ),
//                     sizedBoxWT5,
//
//                     SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Row(
//                         children: [
//                           ...routeNumbers.map((route) {
//                             return Padding(
//                               padding: const EdgeInsets.only(left: 5),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                                 decoration: BoxDecoration(
//                                   color: whiteFFFF,
//                                   borderRadius: BorderRadius.circular(18),
//                                 ),
//                                 child: Center(
//                                   child: Text_Widget(
//                                     text: route,
//                                     fontSize: 12,
//                                     fontweight: FontWeight.w400,
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//                   : Container(
//                 padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
//                 decoration: const BoxDecoration(
//                   borderRadius: BorderRadius.only(
//                     topRight: Radius.circular(26),
//                     bottomRight: Radius.circular(26),
//                   ),
//                   color: blueDBF3,
//                 ),
//                 child: Row(
//                   children: [
//                     const Text_Widget(
//                       text: "In charge Route",
//                       fontSize: 10,
//                       fontweight: FontWeight.w400,
//                       color: blue2C3F,
//                     ),
//                     sizedBoxWT5,
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Center(
//                         child: Text_Widget(
//                           text: routeNumbers[0],
//                           fontSize: 12,
//                           fontweight: FontWeight.w400,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               sizedBoxWT5,
//             ],
//           )
//
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTitleHeader({
//     required String title,
//     required VoidCallback onTap,
//
//     required Color backgroundColor,
//
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: GoogleFonts.inter(
//             color: black1111,
//             fontWeight: FontWeight.w400,
//             fontSize: 16,
//           ),
//         ),
//         InkWell(
//           onTap: onTap,
//           child: Container(
//             width: 80,
//             padding: const EdgeInsets.only(top: 4,  bottom: 4,),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(30),
//               border: Border.all(color: blue3F9D, width: 1),
//               color: Colors.transparent,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(Icons.add_circle_outline, color: blue3F9D,size: 18,),
//                 const SizedBox(width: 3),
//                 Text_Widget(text: 'Add', fontSize: 14, fontweight: wt500,color: blue3F9D,),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildBuildingContainers(BuildContext context) {
//     return Column(
//       children: List.generate(
//         3,
//             (index) => const Padding(
//           padding: EdgeInsets.only(bottom: 10),
//           child: PendingDetailsCardWidget(
//             showFloorToggleButton: true,
//             showDeliveryButton: true,
//             bottleCount: '100',
//             locationName: '109 A - SHADIYA STC BUILDING',
//             shareToDriveButtonName: 'Change Day or Route',
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildRowContainers() {
//     return Row(
//       children: [
//         Expanded(
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
//             decoration: BoxDecoration(
//               color: blueEEF8,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Row(
//               children: [
//                 Image.asset(
//                   'assets/images/agreement.png',
//                   scale: 4,
//                   color: blue8ED0,
//                 ),
//                 sizedBoxWT10,
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text_Widget(
//                         text: '8',
//                         fontSize: 16,
//                         fontweight: wt600,
//                         color: black1111,
//                       ),
//                       Text_Widget(
//                         text: 'Service Agreements',
//                         fontSize: 10,
//                         fontweight: wt500,
//                         color: grey5454,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         sizedBoxWT10,
//         Expanded(
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
//             decoration: BoxDecoration(
//               color: blueEEF8,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Row(
//               children: [
//                 Image.asset(
//                   'assets/images/playlist_add_check.png',
//                   scale: 4,
//                   color: blue8ED0,
//                 ),
//                 sizedBoxWT10,
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text_Widget(
//                         text: '1',
//                         fontSize: 16,
//                         fontweight: wt600,
//                         color: black1111,
//                       ),
//                       Text_Widget(
//                         text: 'Lost Adjustments',
//                         fontSize: 10,
//                         fontweight: wt500,
//                         color: grey5454,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//
//
//   Widget _buildProgressBarItem(double width, int index, MainProvider provider) {
//     final progressBarItem = provider.progressBarsForRoute[index];
//     List<String> percentText = ['60','182','560','40'];
//
//     return Container(
//       width: width,
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(6),
//         color: blueEEF8,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(
//               width: width/5,
//               child: _buildItemIcon(index)),
//           const SizedBox(width: 5),
//           Expanded(child: _buildProgressBar(width, progressBarItem)),
//           const SizedBox(width: 5),
//           _buildTotalCountContainer(percentText[index]),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildItemIcon(int index) {
//     final iconDetails = [
//       (
//       "assets/images/buildings.png",
//       "Buildings",
//       4.0,
//       blue8ED0
//       ),
//       (
//       "assets/images/user-group.png",
//       "Customers",
//       3.8,
//       blue8ED0
//       ),
//       (
//       "assets/images/waterbottle.png",
//       "Bottles",
//       4.0,
//       blue8ED0
//       ),
//       (
//       "assets/images/orderbox.png",
//       "Phone Orders",
//       4.0,
//       blue8ED0
//       )
//     ];
//
//     final details = iconDetails[index];
//     final color = details.$4;
//
//     return Column(
//       children: [
//         Image.asset(
//           details.$1,
//           scale: details.$3,
//           color: color,
//         ),
//         Text(
//           details.$2,
//           style: GoogleFonts.poppins(
//             color: grey5454,
//             fontWeight: FontWeight.w500,
//             fontSize: 10,
//           ),
//         )
//       ],
//     );
//   }
//
//   Widget _buildProgressBar(double width, dynamic progressBarItem) {
//     return Stack(
//       children: [
//         Container(
//           width: width / 1.5,
//           height: 22,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(4),
//             color: Colors.grey[300],
//           ),
//         ),
//         Row(
//           children: [
//             _buildProgressSection(
//               progressBarItem.percentage1.toInt(),
//               green34C7,
//               isLeftRounded: progressBarItem.percentage2 == 0 && progressBarItem.percentage3 == 0,
//             ),
//             _buildProgressSection(
//               progressBarItem.percentage2.toInt(),
//               Colors.red.shade400,
//             ),
//             _buildProgressSection(
//               progressBarItem.percentage3.toInt(),
//               blue32AD,
//               isRightRounded: progressBarItem.percentage1 == 0 && progressBarItem.percentage2 == 0,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildProgressSection(
//       int percentage,
//       Color color,
//       {bool isLeftRounded = false,
//         bool isRightRounded = false}
//       ) {
//     return Expanded(
//       flex: percentage,
//       child: Container(
//         height: 22,
//         decoration: BoxDecoration(
//           color: color,
//           borderRadius: BorderRadius.horizontal(
//             left: Radius.circular(isLeftRounded ? 4 : 0),
//             right: Radius.circular(isRightRounded ? 4 : 0),
//           ),
//         ),
//         child: percentage != 0
//             ? Padding(
//           padding: const EdgeInsets.only(left: 3),
//           child: Align(
//             alignment: Alignment.centerLeft,
//             child: Text(
//               percentage.toString(),
//               style: GoogleFonts.inter(
//                 color: whiteFFFF,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         )
//             : const SizedBox(),
//       ),
//     );
//   }
//
//   Widget _buildTotalCountContainer(String percentageText) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(5),
//         color: whiteFFFF,
//       ),
//       child: Text(
//         percentageText,
//         style: GoogleFonts.inter(
//           color: black1111,
//           fontWeight: FontWeight.w500,
//           fontSize: 12,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBuildingTitleHeader({
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: GoogleFonts.inter(
//             color: black1111,
//             fontWeight: FontWeight.w400,
//             fontSize: 16,
//           ),
//         ),
//         InkWell(
//           onTap: onTap,
//           child: Container(
//             padding: const EdgeInsets.only(top: 4, right: 8, bottom: 4, left: 8),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(30),
//               color: blueDBF3,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                   Image.asset('assets/images/buildingSettings.png',scale: 4,color: blue3F9D,),
//                 const SizedBox(width: 3),
//                 Text_Widget(text: 'Building Settings', fontSize: 14, fontweight: wt500,color: blue3F9D,),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
// }