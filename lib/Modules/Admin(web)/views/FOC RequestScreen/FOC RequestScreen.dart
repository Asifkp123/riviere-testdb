import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/FOC%20RequestScreen/ApprovedFOCRequestsScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/FOC%20RequestScreen/pendingFOCRequestScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class FOCRequestScreen extends StatelessWidget {
  String addedBy;
  String addedByid;
  String addedBynum;

  FOCRequestScreen({super.key,required this.addedBy,required this.addedByid,required this.addedBynum});
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> customerNames = [
    'Muhammed Irfan',
    'Omar Khalid',
    'Zainab Ali',
  ];
  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final provider2 = Provider.of<AdminProvider>(context);


    final dateProvider = Provider.of<AdminProviderTwo>(context);
    int totalCustomers = customerNames.length;
    int customersInDubai = customerNames.length;
    int customersInAbuDhabi = 0;
    int customersInAlAin = 0;
    int customersInSharjah = 0;
    int customersInAjman = 0;
    provider.selectedCity == 'All'
        ? provider.customersCount = totalCustomers
        : provider.selectedCity == 'Dubai'
            ? provider.customersCount = customersInDubai
            : provider.selectedCity == 'Abu Dhabi'
                ? provider.customersCount = customersInAbuDhabi
                : provider.selectedCity == 'Al Ain'
                    ? provider.customersCount = customersInAlAin
                    : provider.selectedCity == 'Sharjah'
                        ? provider.customersCount = customersInSharjah
                        : provider.selectedCity == 'Ajman'
                            ? provider.customersCount = customersInAjman
                            : null;
    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 4), // changes position of shadow
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text_Widget(
                    text: "FOC Request",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 4), // changes position of shadow
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FilterButtons(),
                  Consumer<AdminProvider>(
                    builder: (context, val, child) {
                      return Row(
                        children: [
                          // FROM Date Picker
                          InkWell(
                            onTap: () {
                              val.selectFromDateFOC(context); // <-- Use From Date Picker
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    val.fromFOCDate != null
                                        ? DateFormat('dd/MM/yyyy').format(val.fromFOCDate!)
                                        : 'From Date',
                                    style: const TextStyle(fontSize: 15),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(width: 5),
                                  Icon(Icons.calendar_month, color: grey5454, size: 24),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT10,

                          // TO Date Picker
                          InkWell(
                            onTap: () {
                              val.selectToDateFOC(context); // <-- Use To Date Picker
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white,
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                children: [
                              Text(
                              val.toFOCDate != null
                              ? DateFormat('dd/MM/yyyy').format(val.toFOCDate!)
                                  : 'To Date',

                                    style: const TextStyle(fontSize: 15),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(width: 5),
                                  Icon(Icons.calendar_month, color: grey5454, size: 24),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxWT10,
                          Consumer<AdminProvider>(
                              builder: (context1, value1, child) {
                                return Container(
                                  width: 210,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    border: Border.all(color: grey9B9B),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x1A000000),
                                        offset: Offset(0, 4),
                                        blurRadius: 10,
                                        spreadRadius: -2,
                                      ),
                                      BoxShadow(
                                        color: Color(0x33000000),
                                        offset: Offset(0, 4),
                                        blurRadius: 10,
                                        spreadRadius: -2,
                                      ),
                                    ],
                                  ),
                                  child: TextField(
                                    controller: value1.searchControllerFOC,
                                    onChanged: (value) {
                                      print('Search input changed: $value');
                                      value1.searchFOCList(value); // Call search function on text change
                                    },
                                    // textAlign: TextAlign.start,
                                    // textAlignVertical: TextAlignVertical.center,
                                    decoration: InputDecoration(
                                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                                      hintText: "Search here",

                                      hintStyle: TextStyle(color: grey5454,fontSize: 16,fontWeight: wt400),
                                      border: InputBorder.none,
                                      prefixIcon: const Icon(Icons.search, color: black1111),
                                    ),
                                  ),
                                );
                              }
                          ),
                          sizedBoxWT10,
                          // Reset Button
                          GestureDetector(
                            onTap: () {
                              print("Tapped on the reset button ");
                              val.resetFoc();

                            },
                            child: Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                border: Border.all(color: grey5454),
                                borderRadius: BorderRadius.circular(30),
                                color: whiteFFFF,
                              ),
                              child: Center(
                                  child: Icon(
                                    Icons.replay,
                                    color: black0000,
                                    size: 30,
                                  )),
                            ),
                          ),
                          // Download Button
                          sizedBoxWT10,
                          InkWell(

                              onTap: () {
                                print("Fddddddddddddd");
                                provider.selectedCategory == 'Pending'
                                    ? provider2.downloadFilteredPendingFOCAsExcel()
                                    : provider2.downloadFilteredApprovedFOCAsExcel();
                              },


                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                              decoration: BoxDecoration(
                                  color: blue3F9D, borderRadius: BorderRadius.circular(27)),
                              child: Row(
                                children: [
                                  Image.asset('assets/icons/excel.png',
                                      scale: 4, color: whiteFFFF),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: 'Download',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                ],
              ),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: grey, width: .3)),
              child: Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: whiteEBEB)),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: _buildHeaderItems(double.infinity),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  if (provider.selectedCategory == 'Pending')

                    Pendingfocrequestscreen(addedByName: addedBy,addedbyid: addedByid,addedByphone: addedBynum,)
                  else
                    Approvedfocrequestsscreen(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  List<Widget> _buildHeaderItems(double width) {
    final List<Map<String, String>> items = [
      {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
      {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
      {'icon': 'assets/icons/call.png', 'text': 'Phone'},
      {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
      {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
      {'icon': 'assets/images/bed.png', 'text': 'Room'},
      {'icon': 'assets/images/location.png', 'text': 'Region'},
      {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
      {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
      {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
      {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
    ];

    return items
        .expand((item) => [
              Row(
                children: [
                  Image.asset(item['icon']!, width: 25),
                  sizedBoxWT5,
                  Text(item['text']!,
                      style: GoogleFonts.poppins(
                          textStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w400)))),
                  sizedBoxWT20,
                ],
              ),
            ])
        .toList();
  }
}

class FilterButtons extends StatelessWidget {
  FilterButtons({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Pending',
    'Approved',
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final provider =
    Provider.of<AdminProvider>(context);
    return Row(
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedCategory(category);
              provider.setSelectedCategoryfordate(category);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: filterProvider.selectedCategory == category
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color: filterProvider.selectedCategory == category
                    ? blue3F9D
                    : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      category,
                      style: TextStyle(
                        color: filterProvider.selectedCategory == category
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    filterProvider.selectedCategory == category
                        ? Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(15)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            child: Center(
                              child: Text(
                                filterProvider.selectedCategory =="Pending"?
                                provider.filteradminPendingFocDetailsList.length.toString():
                                provider.filteradminApprovedFocDetailsList.length.toString(),
                                style: TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ),
                          )
                        : SizedBox()
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
