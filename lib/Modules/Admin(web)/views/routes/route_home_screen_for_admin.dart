import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/databaseFuctionsController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/filter_buttons_for_admin.dart';

class RouteHomeScreenForAdmin extends StatelessWidget {
  RouteHomeScreenForAdmin({super.key});
  final CollectionReference Routes =
      FirebaseFirestore.instance.collection('Routes');
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final selectedCategory = Provider.of<AdminController>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Container(
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.1),
              offset: const Offset(0, 10),
              blurRadius: 10,
              spreadRadius: -10,
            ),
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.2),
              offset: const Offset(0, 20),
              blurRadius: 20,
              spreadRadius: -20,
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Routs',
                    fontSize: 22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                  Container(
                    width: width / 8.53,
                    height: 44,
                    padding: const EdgeInsets.fromLTRB(15, 10, 18, 10),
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
                    child: const TextField(
                      textAlign: TextAlign.start,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                        hintText: "Search here",
                        hintStyle: TextStyle(color: grey5454),
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search, color: black1111),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(1, 4),
                      blurRadius: 15,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FilterButtonsForAdmin(
                        unSelectedColor: whiteFFFF,
                        borderColor: grey9B9B,
                        unSelectedTextColor: grey5454,
                        items: [
                          FilterItem(name: 'All', count: 15),
                          FilterItem(name: 'Abu Dhabi', count: 10),
                          FilterItem(name: 'Sharjah', count: 5),
                          FilterItem(name: 'Ajman', count: 5),
                          FilterItem(name: 'Al Ain', count: 5),
                        ],
                        onItemSelected: (item) {
                          selectedCategory.setSelectedCity(item.name);
                        },
                      ),
                    ),
                    sizedBoxWT5,
                    SizedBox(
                      width: width / 9.21,
                      child: CustomAutocomplete(
                        height: 44,
                        title: "",
                        hintText: "Select Routes",
                        options: generateRoutes(),
                        onSelected: (String selection) {},
                        borderRadius: 30,
                        borderColor: grey9B9B,
                        showShadow: true,
                        showTitle: false,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Expanded(
                child: SingleChildScrollView(
                  child: Center(
                    child: getContentForSelectedCategory(
                      context,
                      selectedCategory.selectedCity,
                      width,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(
      BuildContext context, String category, double width) {
    switch (category) {
      case "All":
        return abuDhabiContent(context);
      case "Abu Dhabi":
        return abuDhabiContent(context);
      case "Dubai":
        return const Text('Dubai');
      case "Sharjah":
        return const Text('Sharjah');
      case "Ajman":
        return const Text('Ajman');
      case "Al Ain":
        return const Text('Al Ain');
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

Widget abuDhabiContent(BuildContext context) {
  final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
  final adminprovider = Provider.of<DatabaseFunctionController>(context);

  var width = MediaQuery.of(context).size.width;
  final CollectionReference Routes =
      FirebaseFirestore.instance.collection('Routes');
  List<Map<String, dynamic>> routeData = [
    {
      'routeNumber': '105',
      'location': 'Dubai',
      'buildings': '569',
      'customers': '1526',
      'team': {
        'driver': 'Sanul Abid',
        'salesman1': 'Amina Farooq',
        'salesman2': 'Zainab Malik',
        'salesExecutive1': 'Omar Khan',
        'salesExecutive2': 'Fatima Noor',
        'salesExecutive3': 'Yusuf Ali',
      }
    },
    {
      'routeNumber': '105',
      'location': 'Dubai',
      'buildings': '569',
      'customers': '1526',
      'team': {
        'driver': 'Sanul Abid',
        'salesman1': 'Amina Farooq',
        'salesman2': 'Zainab Malik',
        'salesExecutive1': 'Omar Khan',
        'salesExecutive2': 'Fatima Noor',
        'salesExecutive3': 'Yusuf Ali',
      }
    },
    {
      'routeNumber': '105',
      'location': 'Dubai',
      'buildings': '569',
      'customers': '1526',
      'team': {
        'driver': 'Sanul Abid',
        'salesman1': 'Amina Farooq',
        'salesman2': 'Zainab Malik',
        'salesExecutive1': 'Omar Khan',
        'salesExecutive2': 'Fatima Noor',
        'salesExecutive3': 'Yusuf Ali',
      }
    },
  ];

  return StreamBuilder(
    stream: Routes.orderBy('route').snapshots(),
    builder: (context, AsyncSnapshot snapshot) {
      if (snapshot.hasData) {
        return Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final DocumentSnapshot routeSnap = snapshot.data.docs[index];
                var route = routeData[index];
                return InkWell(
                  onTap: () {
                    provider.showRouteScreen();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  _buildInfoItem(
                                    icon: 'assets/icons/routeIcon.png',
                                    label: 'Rout ${routeSnap['route']}',
                                    width: width,
                                  ),
                                  _buildInfoItem(
                                    icon: 'assets/images/location.png',
                                    label: route['location'],
                                    width: width,
                                  ),
                                  _buildInfoItem(
                                    icon: 'assets/icons/buildingblackicon.png',
                                    label: 'Buildings',
                                    value: route['buildings'],
                                    width: width,
                                  ),
                                  _buildInfoItem(
                                    icon: 'assets/icons/personWithCircle.png',
                                    label: 'Customers',
                                    value: route['customers'],
                                    width: width,
                                  ),
                                  Spacer(),
                                  IconButton(
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: Text('Delete Route'),
                                              content: Text(
                                                  'Are you sure you want to delete this route?'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    adminprovider.deleteRoute(
                                                        routeSnap.id);
                                                    // Handle the deletion logic here
                                                    print(
                                                        'Route deleted'); // For demonstration, print a message
                                                    Navigator.of(context)
                                                        .pop(); // Close the dialog
                                                  },
                                                  child: Text('Delete'),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.of(context)
                                                        .pop(); // Close the dialog
                                                  },
                                                  child: Text('Cancel'),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      icon: Icon(Icons.delete))
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text_Widget(text: 'Driver', fontSize: 12),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: Container(
                                          height: 33,
                                          decoration: BoxDecoration(
                                              color: whiteFAFA,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8, top: 6, bottom: 6),
                                            child: Text_Widget(
                                              text: 'Driver Name',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: black0000,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT20,
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: 'Salesman 1', fontSize: 12),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: Container(
                                          height: 33,
                                          decoration: BoxDecoration(
                                              color: whiteFAFA,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8, top: 6, bottom: 6),
                                            child: Text_Widget(
                                              text: 'Salesman Name',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: black0000,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: 'Salesman 2', fontSize: 12),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: Container(
                                          height: 33,
                                          decoration: BoxDecoration(
                                              color: whiteFAFA,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8, top: 6, bottom: 6),
                                            child: Text_Widget(
                                              text: 'Salesman Name',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: black0000,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT20,
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: 'Sales Executive 1',
                                          fontSize: 12),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: Container(
                                          height: 33,
                                          decoration: BoxDecoration(
                                              color: whiteFAFA,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 10, top: 6, bottom: 6),
                                            child: Text_Widget(
                                              text: 'SalesExecutive Name',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: black0000,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: 'Sales Executive 2',
                                          fontSize: 12),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: Container(
                                          height: 33,
                                          decoration: BoxDecoration(
                                              color: whiteFAFA,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8, top: 6, bottom: 6),
                                            child: Text_Widget(
                                              text: 'Sales Executive Name',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: black0000,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT20,
                                Expanded(
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: 'Sales Executive 3',
                                          fontSize: 12),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: Container(
                                          height: 33,
                                          decoration: BoxDecoration(
                                              color: whiteFAFA,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 8, top: 6, bottom: 6),
                                            child: Text_Widget(
                                              text: 'Sales Executive b Name',
                                              fontSize: 14,
                                              fontweight: wt500,
                                              color: black0000,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )

                          // Team information
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      }

      return Container();
    },
  );
}

Widget _buildInfoItem({
  required String icon,
  required String label,
  String? value,
  required double width,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 20),
    child: Row(
      children: [
        Image.asset(
          icon,
          height: width / 64,
          width: width / 64,
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (value != null) ...[
          const SizedBox(width: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: whiteFAFA,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

TableRow _buildTableRow(
  String label1,
  String value1,
  String label2,
  String value2,
) {
  TextStyle labelStyle = GoogleFonts.poppins(
      textStyle: const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.black54,
  ));
  TextStyle valueStyle = GoogleFonts.poppins(
      textStyle: const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.black,
  ));

  return TableRow(
    children: [
      Expanded(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(label1, style: labelStyle),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                height: 33,
                decoration: BoxDecoration(
                    color: whiteFAFA, borderRadius: BorderRadius.circular(18)),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
                  child: Text(value1, style: valueStyle),
                ),
              ),
            ),
          ],
        ),
      ),
      sizedBoxWT3,
      Expanded(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(label2, style: labelStyle),
            ),
            Container(
              height: 33,
              decoration: BoxDecoration(
                  color: whiteFAFA, borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.only(left: 8, top: 6, bottom: 6),
                child: Text(value2, style: valueStyle),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
