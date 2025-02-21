import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_widget.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

class CustomerScreen extends StatelessWidget {
  CustomerScreen({super.key});
  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> mineralCompanies = [
    'Current Supplier',
    'Masafi',
    'Al Ain Water',
    'Oasis Water',
    'Mai Dubai',
    'MonViso Water',
    'Falcon Spring',
    'Al Bayan Water',
    'Aquafina (PepsiCo)',
    'Nestlé Pure Life',
    'Arwa Water',
  ];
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
      child: Column(
        children: [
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
                  text: "Offers",
                  fontSize: 22,
                  fontweight: wt500,
                ),
                Spacer(),
                Container(
                  width: 180,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                    // color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 1), // changes position of shadow
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      fillColor: whiteFFFF,
                      filled: true,
                      hintText: 'Search Here',
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Icon(Icons.search),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(30.0)),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT15,
                PrimaryButton_Widget(
                  width: 200,
                  text: 'Add Customer',
                  fontSize: 19,
                  fontweight: wt500,
                  onPressed: () {
                    callNext(AddCustomerScreen(), context);
                  },
                  height: 50,
                )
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
                SizedBox(
                  width: 400,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomAutocomplete(
                          showTitle: false,
                          title: "",
                          hintText: "Select Routes",
                          hintTextSize: 16,
                          options: generateRoutes(),
                          onSelected: (String selection) {},
                          borderRadius: 30,
                          borderColor: grey9B9B,
                          showShadow: true,
                        ),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: CustomDropdownWidget(
                          title: '',
                          showTitle: false,
                          borderColor: grey9B9B,
                          borderRadius: 30,
                          width: 200,
                          label: 'Enquiry By',
                          textColor: grey5454,
                          fontSize: 16,
                          fontWeight: wt400,
                          items: const [
                            'Sales Executives',
                            'Call Center',
                            'SalesMan',
                          ],
                          showShadow: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: whiteEBEB)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _buildHeaderItems(double.infinity),
            ),
          ),
          SizedBox(height: 16),
          if (provider.selectedCity == 'All' ||
              provider.selectedCity == 'Dubai')
            ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: provider.customersCount,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () {
                        provider.showCustomerDetailScreen();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: whiteEBEB)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(
                                          'assets/icons/personWithCircle.png',
                                          width: 25),
                                      sizedBoxWT10,
                                      Text(customerNames[index],
                                          style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                  color: black0000))),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                              'assets/icons/buildingblackicon.png',
                                              width: 25),
                                          sizedBoxWT10,
                                          Text('Shadiya Building',
                                              style: GoogleFonts.poppins(
                                                  textStyle: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight: wt600,
                                                      color: black1111))),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                              'assets/icons/mage_building-b.png',
                                              width: 25),
                                          sizedBoxWT3,
                                          Text('101',
                                              style: GoogleFonts.poppins(
                                                  textStyle: TextStyle(
                                                      fontSize: 14,
                                                      color: black1111))),
                                          sizedBoxWT10
                                        ],
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    children: _buildDetailsRow(),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(15)),
                                  padding: EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 10),
                                  child: Row(
                                    children: [
                                      Icon(
                                        size: 14,
                                        Icons.person_outline,
                                        color: blue3F9D,
                                      ),
                                      Text('  Residence Customer',
                                          style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                  fontSize: 11,
                                                  color: blue3F9D))),
                                    ],
                                  ),
                                ),
                                sizedBoxHT25,
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/mapButton.png',
                                      scale: 2.5,
                                    ),
                                    sizedBoxWT8,
                                    Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.5,
                                    ),
                                    sizedBoxWT8,
                                    Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.5,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                })
          else
            CircularProgressIndicator(),
        ],
      ),
    );
  }

  List<Widget> _buildDetailsRow() {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/call.png',
        'text': '055 748 3347',
        'isBlue': false
      },
      {
        'icon': 'assets/icons/emptyGallonBottleNew.png',
        'text': '2',
        'isBlue': false
      },
      {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
      {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
      {'icon': 'assets/images/location.png', 'text': 'Ajman', 'isBlue': true},
      {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
      {
        'icon': 'assets/icons/customer id.png',
        'text': '987654',
        'isBlue': false
      },
      {'icon': 'assets/icons/price.png', 'text': '6.5 AED', 'isBlue': false},
    ];

    return details
        .expand((detail) => [
              Image.asset(
                detail['icon'],
                width: 25,
                color: detail['isBlue'] ? blue8ED0 : null,
              ),
              sizedBoxWT5,
              Text(detail['text'],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: detail['isBlue'] ? blue8ED0 : black1111,
                    ),
                  )),
              sizedBoxWT10,
            ])
        .toList();
  }

  List<Widget> _buildHeaderItems(double width) {
    final List<Map<String, String>> items = [
      {'icon': 'assets/icons/personWithCircle.png', 'text': 'Customer'},
      {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
      {'icon': 'assets/icons/call.png', 'text': 'Phone'},
      {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
      {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
      {'icon': 'assets/images/bed.png', 'text': 'Room'},
      {'icon': 'assets/images/location.png', 'text': 'Region'},
      {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
      {'icon': 'assets/icons/mage_building-b.png', 'text': 'Building No'},
      {'icon': 'assets/icons/customer id.png', 'text': 'Customer ID'},
      {'icon': 'assets/icons/price.png', 'text': 'Price'},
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
                  sizedBoxWT5,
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

  final List<String> cities = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: cities.map((city) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedCity(city);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: filterProvider.selectedCity == city
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color: filterProvider.selectedCity == city
                    ? blue3F9D
                    : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      city,
                      style: TextStyle(
                        color: filterProvider.selectedCity == city
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    filterProvider.selectedCity == city
                        ? Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(15)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            child: Center(
                              child: Text(
                                filterProvider.customersCount.toString(),
                                style: TextStyle(color: Colors.white),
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

Widget buildTextField(
    String label, String hint, double? width, double? height, int? maxline) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ),
      SizedBox(
        height: 1,
      ),
      Container(
        width: width ?? double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: SizedBox(
          height: height ?? 30,
          child: TextField(
            maxLines: maxline ?? 1,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              // Handle the text input
              print('Input: $text');
            },
          ),
        ),
      ),
    ],
  );
}
