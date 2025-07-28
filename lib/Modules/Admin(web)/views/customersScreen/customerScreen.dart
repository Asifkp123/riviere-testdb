import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Modules/Admin(web)/widgets/custom_dropdown_widget.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../controllers/admin_web_controller.dart';
import '../../controllers/pagination_provider.dart';

class CustomerScreen extends StatefulWidget {
  String adminName;
  String adminPhone;
  CustomerScreen({super.key,required this.adminName,required this.adminPhone});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final dbProvider = Provider.of<AdminProvider>(context, listen: false);
      dbProvider.getCustomers();
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final dbProvider = Provider.of<AdminProvider>(context);

    // dbProvider.getCustomers();
    // Update customer count based on filtered customers
    dbProvider.customersCount = dbProvider.filteredCustomers.length;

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
                  text: "Customers",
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
                  child: TextField(
                    controller: dbProvider.searchCustomerController,
                    onChanged: (value) {
                      dbProvider.searchCustomers(value);
                    },
                    decoration: InputDecoration(
                      fillColor: whiteFFFF,
                      filled: true,
                      hintText: 'Search customers...',
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Icon(Icons.search),
                      ),
                      suffixIcon: dbProvider.searchCustomerController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                dbProvider.clearSearch();
                                dbProvider.getCustomers();
                              },
                            )
                          : null,
                      border: const OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      disabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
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
                    // dbProvider.clearControllers(context);
                    callNext(AddCustomerScreen(adminName:widget.adminName,adminPhone: widget.adminPhone,), context);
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
                  width: 300,
                  child: Row(
                    children: [
                      Expanded(
                        child: Consumer<AdminProvider>(
                          builder: (context, dbProvider, child) {
                            final options = dbProvider.getRouteNumbersForRegion(dbProvider.selectedCity);
                            print("CustomAutocomplete options for region ${dbProvider.selectedCity}: $options");
                            return CustomAutocomplete(
                              key: ValueKey(dbProvider.selectedCity), // Force rebuild
                              showTitle: false,
                              title: "",
                              hintText: "Select Routes",
                              hintTextSize: 16,
                              options: options,

                              onChanged: (String selection) {
                                // When the text is cleared, reset to the full list
                                if (selection.isEmpty) {
                                  dbProvider.updateRoute('All'); // Reset the selected route
                                  dbProvider.filterCustomersByRoute('All');
                                  dbProvider.getCustomers();
                                  dbProvider.notifyListeners();// Reset the filtered customers
                                }
                              },
                              onSelected: (String selection) {
                                dbProvider.updateRoute(selection);
                                dbProvider.filterCustomersByRoute(selection);
                              },
                              borderRadius: 30,
                              borderColor: dbProvider.selectedCity == 'All'
                                  ? Colors.grey.withOpacity(0.5)
                                  : grey9B9B,
                              showShadow: true,
                              // enabled: dbProvider.selectedRegion != 'All',
                            );
                          },
                        ),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: Consumer<AdminProvider>(
                          builder: (context, dbProvider, child) {
                            return CustomDropdownWidget(
                              title: '',
                              showTitle: false,
                              borderColor: grey9B9B,
                              borderRadius: 30,
                              width: 350,
                              label: 'Added By',
                              textColor: grey5454,
                              fontSize: 14,
                              fontWeight: wt300,
                              items: dbProvider.jobRolesForCustomer,
                              showShadow: true,
                              onChanged: (value) {
                                dbProvider.filterCustomersByJobRole(value);
                              },
                            );
                          },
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
          Expanded(
            child:Consumer<PaginationProvider>(
                builder: (context, paginationProvider, child) {
                  final paginatedCustomers = paginationProvider.getPaginatedCustomers(dbProvider.filteredCustomers);
                  print('Paginated customers length: ${paginatedCustomers.length}');
                return ListView.builder(
                    shrinkWrap: true,
                    itemCount: paginatedCustomers.length,
                    itemBuilder: (context, index) {
                      final customer = paginatedCustomers[index];


                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          onTap: () {
                            provider.showCustomerDetailScreen(index);
                            // callNext(
                            //     CustomerDetailsForAdmin(
                            //       customer: customer,
                            //     ),
                            //     context);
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
                                          Text(customer.customerName,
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
                                              Text(customer.buildingName,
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
                                              Text(customer.buildingNumber,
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
                                      Row(children: _buildDetailsRow(customer)),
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
                                          Text(' ${customer.customerType}',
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
                    });
              }
            ),
          ),
          SizedBox(height: 16),
          Padding(
              padding: const EdgeInsets.only(top: 10),
              child: _buildPagination(context)
          ),
        ],
      ),
    );
  }

  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final dbProvider = Provider.of<AdminProvider>(context);
        final int totalItems = dbProvider.filteredCustomers.length;
        final int itemsPerPage = 30;
        final int totalPages = (totalItems / itemsPerPage).ceil();
        final int currentPage = paginationProvider.currentPage;

        print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');

        return Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width - 32,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPageButton(
                  icon: Icons.chevron_left,
                  onPressed: currentPage > 1
                      ? () {
                    print('Previous button pressed, currentPage: $currentPage');
                    paginationProvider.previousPage(totalItems: totalItems);
                  }
                      : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                      (index) {
                    int startPage = currentPage > 3 ? currentPage - 2 : 1;
                    if (startPage + 4 > totalPages) startPage = (totalPages - 4).clamp(1, totalPages);
                    final pageNumber = startPage + index;
                    return _buildPageButton(
                      text: pageNumber.toString(),
                      isSelected: pageNumber == currentPage,
                      onPressed: () {
                        print('Selecting page: $pageNumber');
                        paginationProvider.setPage(pageNumber, totalItems: totalItems);
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPage < totalPages
                      ? () {
                    print('Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
                    paginationProvider.nextPage(totalItems);
                  }
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    print('Building page button: text=$text, isSelected=$isSelected');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? blue3F9D : whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey9B9B),
          ),
          child: Center(
            child: text != null
                ? Text_Widget(
              text: text,
              fontSize: 16,
              fontweight: FontWeight.w500,
              color: isSelected ? whiteFFFF : black1111,
            )
                : Icon(
              icon,
              color: isSelected ? whiteFFFF : black1111,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String icon, String text, {bool isBlue = false}) {
    return Row(
      children: [
        Image.asset(icon, width: 25, color: isBlue ? blue8ED0 : null),
        sizedBoxWT5,
        Text(text,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isBlue ? blue8ED0 : black1111,
              ),
            )),
        sizedBoxWT10,
      ],
    );
  }

  Widget _buildCustomerDetails(CustomerDetails customer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDetailItem('assets/icons/call.png', customer.mobilenumber),
            _buildDetailItem('assets/icons/floor.png', customer.floor),
            _buildDetailItem('assets/images/bed.png', customer.roomNumber),
            _buildDetailItem('assets/images/location.png', customer.region,
                isBlue: true),
            _buildDetailItem(
                'assets/icons/routeIcon.png', customer.routeNumber),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDetailItem('assets/icons/emptyGallonBottleNew.png',
                'Weekly: ${customer.weeklyConsumption}'),
            _buildDetailItem(
                'assets/icons/price.png', '${customer.bottlePrice} AED'),
            _buildDetailItem(
                'assets/icons/customer id.png', customer.customerId),
          ],
        ),
        if (customer.landMark.isNotEmpty)
          Row(
            children: [
              _buildDetailItem('assets/icons/location.png',
                  'Landmark: ${customer.landMark}'),
            ],
          ),
        if (customer.remark.isNotEmpty)
          Row(
            children: [
              _buildDetailItem(
                  'assets/icons/note.png', 'Note: ${customer.remark}'),
            ],
          ),
      ],
    );
  }

  List<Widget> _buildDetailsRow(CustomerDetails customer) {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/call.png',
        'text': "${customer.mobilenumber}",
        'isBlue': false
      },
      {
        'icon': 'assets/icons/emptyGallonBottleNew.png',
        'text': "${customer.weeklyConsumption}",
        'isBlue': false
      },
      {
        'icon': 'assets/icons/floor.png',
        'text': "${customer.floor}",
        'isBlue': false
      },
      {
        'icon': 'assets/images/bed.png',
        'text': "${customer.roomNumber}",
        'isBlue': false
      },
      {
        'icon': 'assets/images/location.png',
        'text': "${customer.region}",
        'isBlue': true
      },
      {
        'icon': 'assets/icons/routeIcon.png',
        'text': "${customer.routeNumber}",
        'isBlue': false
      },
      {
        'icon': 'assets/icons/customer id.png',
        'text': "${customer.customerId}",
        'isBlue': false
      },
      {
        'icon': 'assets/icons/price.png',
        'text': '${customer.bottlePrice} AED',
        'isBlue': false
      },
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

  @override
  Widget build(BuildContext context) {
    // final filterProvider =
    //     Provider.of<DashboardScreenProviderForAdmin>(context);
    final dbProvider = Provider.of<AdminProvider>(context);
    // dbProvider.getCustomers();

    // Get regions from the database provider
    final regions = [
      'All',
      ...dbProvider.regionModelList.map((region) => region.regionName)
    ];

    return Row(
      children: regions.map((region) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              dbProvider.setSelectedCity(region);
              dbProvider.updateRegionForAddCustomer(
                  region); // Remove the if-else condition
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: dbProvider.selectedCity == region
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color:
                    dbProvider.selectedCity == region ? blue3F9D : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      region,
                      style: TextStyle(
                        color: dbProvider.selectedCity == region
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    dbProvider.selectedCity == region
                        ? Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(15)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            child: Center(
                              child: Text(
                                dbProvider.customersCount.toString(),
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
