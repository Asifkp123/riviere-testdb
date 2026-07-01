import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';
import '../Controllers/activityLogsProvider.dart';
import '../Controllers/pendingTasksProvider.dart';
import '../views/ExistingCustomer_Details.dart';



  class SearchCustomerWidget extends StatefulWidget {
  const SearchCustomerWidget({Key? key}) : super(key: key);

  @override
  _SearchCustomerWidgetState createState() => _SearchCustomerWidgetState();
}

class _SearchCustomerWidgetState extends State<SearchCustomerWidget> {
  final FocusNode _focusNode = FocusNode();
  final FlCountryCodePicker countryPicker = const FlCountryCodePicker();
  CountryCode? _selectedCountryCode;

  @override
  void initState() {
    super.initState();
    // Request focus after the frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
    
    // Default to UAE (+971)
    _selectedCountryCode = const CountryCode(
      name: 'United Arab Emirates',
      code: 'AE',
      dialCode: '+971',
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }




  Future<void> handleSearch(
      BuildContext context,
      String searchText,
      CustomerCareWebMainProvider carePro,
      ActivityLogsProvider activityLogPro,
      CustomerDetailsProvider customerPro,
      SalesExecutiveProvider salesProvider,
      ) async {
    print("handleSearch called with input: $searchText");
    if (searchText.isNotEmpty) {
      print("Starting search process");
      carePro.tempCustomerMessageController.clear();
      carePro.messageSavedBool= false;
      carePro.messageController.clear();
      carePro.notifyListeners();

      try {
        var customers = await carePro.fetchCustomerDetailsNewStructure(
            searchText, 
            context,
            collectionName: "CUSTOMERS"
        );
        print(customers);
        print("Customers fetched#########################: $customers");
        if (customers != null && customers.isNotEmpty) {
          String? customerStatus = customers.first['CUSTOMER_STATUS']?.toString() ?? '-';
          String? region = customers.first['REGION']?.toString() ?? '-';
          String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';
          String? routeID = (customers.first['ROUTE_ID'] != null &&
              customers.first['ROUTE_ID'].toString().isNotEmpty)
              ? customers.first['ROUTE_ID'].toString()
              : customers.first['ROUTE_NUMBER']?.toString() ?? '-';
          String? routNumber = customers.first['ROUTE_NUMBER']?.toString() ?? '-';
          String? customerPrice = customers.first['CUSTOMER_PRICE']?.toString() ?? '-';


          // String? customerPrice = customers.first['CUSTOMER_PRICE']?.toString() ?? '0';
          int? customerDsrBottles = customers.first['DSR_BOTTLES'] ?? 0;
          // String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';

          await carePro.setCustomerID(
            customerStatus,
            cusID,
            context,
            region.isNotEmpty ? region : '-', // Simplified ternary
            routeID.isNotEmpty ? routeID : '-', // Simplified ternary
            routNumber.isNotEmpty ? routNumber : '-', // Simplified ternary
            customerPrice.isNotEmpty ? customerPrice : '0', // Simplified ternary
            (customerDsrBottles != null ?customerDsrBottles ?? 0 : 0),
          );
          final regionName = carePro.regionList.isNotEmpty
              ? carePro.regionList[0].regionName
              : region;
          print("Customer ID set: ${activityLogPro.selectedCustomerID}");
          print("Customer ID set: ${activityLogPro.selectedCustomerRouteId}");
          // carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
          carePro.fetchLast3ConsumptionHistory(activityLogPro.selectedCustomerID);
          carePro.fetchAllConsumptionHistory(activityLogPro.selectedCustomerID);
          carePro.getGreetingMessage();
          carePro.getAllProducts(region,customerPrice);
          // carePro.getCoupenProducts(region);

          activityLogPro.applyInitalActivityLogs("");
          activityLogPro.fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
          activityLogPro.getUserName();
          salesProvider.fetchPetBottlesAndAccessories(regionName);
          salesProvider.weeklyAverageConsumption(activityLogPro.selectedCustomerID);

          await customerPro.loadInHandProductData(activityLogPro.selectedCustomerID);
          print("Navigating to ExistingCustomer_Details");
          print(activityLogPro.selectedCustomerRegion);

          carePro.searchController.clear();

          callNext(
            ExistingCustomer_Details(
              customer: activityLogPro.selectedCustomerID,
              region: activityLogPro.selectedCustomerRegion,
              customers: customers,
              from: "Customer Care",

            ),
            context,
          );
        } else {
          print("No customers found or fetch failed");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text('No customers found for the provided data.'),
              duration: Duration(seconds: 3),
            ),
          );
        }
      } catch (error) {
        print("Error in handleSearch for homeScreen customer: $error");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Error: $error'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } else {
      print("Search input is empty");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please enter a valid phone number or customer ID.'),
          duration: Duration(seconds: 3),
        ),
      );
    }
    // Re-request focus after search

  }
  void _handleSearchClick(
      BuildContext context,
      String value,
      carePro,
      activityLogPro,
      customerPro,
      salesProvider,
      ) {
    if (value.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter Mobile number or ID"),
        ),
      );
      return;
    }

    String finalSearchText = value.trim();
    bool isPossiblePhone = !RegExp(r'[a-zA-Z]').hasMatch(finalSearchText);
    String cleanedNumber = finalSearchText.replaceAll(RegExp(r'\D'), '');

    if (isPossiblePhone) {
      String dialCode = _selectedCountryCode?.dialCode ?? "+971";
      String rawDialCode = dialCode.replaceAll('+', '');

      bool isPhone = false;
      if (cleanedNumber.startsWith(rawDialCode)) {
        // Starts with country code (e.g. 971). Phone number length including country code is typically 10 to 13 digits.
        isPhone = cleanedNumber.length >= 10 && cleanedNumber.length <= 13;
      } else {
        // Does not start with country code. Local phone number is typically 8 to 11 digits.
        isPhone = cleanedNumber.length >= 8 && cleanedNumber.length <= 11;
      }

      if (isPhone) {
        if (cleanedNumber.startsWith(rawDialCode)) {
          finalSearchText = '+' + cleanedNumber;
        } else {
          finalSearchText = dialCode + cleanedNumber;
        }
        print("Formatted search phone number: $finalSearchText");
      }
    }

    handleSearch(
      context,
      finalSearchText,
      carePro,
      activityLogPro,
      customerPro,
      salesProvider,
    );
  }
  Widget _buildTypeButton({
    required String label,
    required Color color,
    required VoidCallback onTap,
    required double height,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: color, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedType({
    required String label,
    required Color color,
    required VoidCallback onClose,
    required double height,
  }) {
    return Container(
      height: height,
      padding: const EdgeInsets.only(left: 14, right: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            splashRadius: 18,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Replace with your actual width and height calculations
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    // Replace with your actual color and font constants
    const Color whiteFFFF = Colors.white;
    const Color grey5454 = Colors.grey;
    const Color blue3F9D = Colors.blue;
    const double font10 = 10.0;
    const double font12 = 12.0;
    const double font16 = 16.0;
    const FontWeight wt400 = FontWeight.w400;
    const FontWeight wt500 = FontWeight.w500;
    const FontWeight wt800 = FontWeight.w800;
    const Widget sizedBoxWT3 = SizedBox(width: 3);

    return Consumer5<CustomerCareWebMainProvider, PendingTasksProvider, ActivityLogsProvider, CustomerDetailsProvider,SalesExecutiveProvider>(
      builder: (context, carePro, pendingTasksPro, activityLogPro,custPro,salesProvider, child) {
        return Container(
          height: height / 12,
          width: width / 2.2,
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
                  children: [



                    InkWell(
                      onTap: () async {
                        final code = await countryPicker.showPicker(context: context);
                        if (code != null) {
                          setState(() {
                            _selectedCountryCode = code;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                        child: Row(
                          children: [
                            if (_selectedCountryCode != null) ...[
                              _selectedCountryCode!.flagImage,
                              const SizedBox(width: 6),
                              Text(
                                _selectedCountryCode!.dialCode,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                            const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 20),
                          ],
                        ),
                      ),
                    ),

                    /// 🔍 TEXTFIELD
                    Expanded(
                      child: TextFormField(
                        controller: carePro.searchController,
                        focusNode: _focusNode,
                        style: TextStyle(
                          fontSize: font16,
                          fontWeight: wt800,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "Mobile / Customer ID",
                          hintStyle: TextStyle(
                            fontSize: font14,
                            color: grey5454,
                          ),
                          border: InputBorder.none,
                        ),
                        onFieldSubmitted: (value) {
                          _handleSearchClick(
                            context,
                            value,
                            carePro,
                            activityLogPro,
                            custPro,
                            salesProvider,
                          );
                        },
                      ),
                    ),

                    /// 🔎 SEARCH BUTTON
                    Consumer<CustomerDetailsProvider>(
                      builder: (context, customerPro, child) {
                        return InkWell(
                          onTap: () {
                            _handleSearchClick(
                              context,
                              carePro.searchController.text,
                              carePro,
                              activityLogPro,
                              customerPro,
                              salesProvider,
                            );
                          },
                          child: carePro.isLoadingCustomerData
                              ? const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                              : Container(
                            width: width / 12,
                          height: height / 18,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: blue7BD9,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "Search",
                                  fontSize: font14,
                                  fontweight: wt700,
                                  color: whiteFFFF,
                                ),
                                sizedBoxWT3,
                                const Icon(
                                  Icons.search,
                                  color: whiteFFFF,
                                  size: 15,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                )

          ),
        );
        //   Container(
        //   height: height / 12,
        //   width: width / 2.35,
        //   decoration: BoxDecoration(
        //     color: whiteFFFF,
        //     borderRadius: BorderRadius.circular(12),
        //   ),
        //   child: Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 10),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //       children: [
        //         Expanded(
        //           child: TextFormField(
        //
        //             controller: carePro.searchController,
        //             focusNode: _focusNode,
        //             style: TextStyle(fontSize: font16, fontWeight: wt800, color: Colors.black),
        //             decoration: InputDecoration(
        //               contentPadding: const EdgeInsets.symmetric(horizontal: 5),
        //               hintText: carePro.isTyping ? "" : "Mobile Number or CustomerID",
        //               hintStyle: TextStyle(
        //                 fontSize: font14,
        //                 fontWeight: wt500,
        //                 color: grey5454,
        //                 fontFamily: 'Poppins',
        //               ),
        //               border: InputBorder.none,
        //             ),
        //             onFieldSubmitted: (value) => handleSearch(context, value, carePro, activityLogPro, custPro,salesProvider),
        //           ),
        //         ),
        //         Consumer<CustomerDetailsProvider>(
        //           builder: (context, customerPro, child) {
        //             return InkWell(
        //               onTap: () => handleSearch(context, carePro.searchController.text, carePro, activityLogPro, customerPro,
        //                   salesProvider
        //
        //               ),
        //               child: carePro.isLoadingCustomerData
        //                   ? const CircularProgressIndicator(color: Colors.black)
        //                   : Container(
        //                 width: width / 12,
        //                 height: height / 18,
        //                 decoration: BoxDecoration(
        //                   color: blue7BD9,
        //                   borderRadius: BorderRadius.circular(15),
        //                 ),
        //                 child: Row(
        //                   mainAxisAlignment: MainAxisAlignment.center,
        //                   children: [
        //                     Text_Widget(
        //                       text: "Search",
        //                       fontSize: font14,
        //                       fontweight: wt700,
        //                       color: whiteFFFF,
        //                     ),
        //                     sizedBoxWT3,
        //                     const Icon(
        //                       Icons.search,
        //                       color: whiteFFFF,
        //                       size: 15,
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             );
        //           },
        //         ),
        //       ],
        //     ),
        //   ),
        // );
      },
    );
  }
}
