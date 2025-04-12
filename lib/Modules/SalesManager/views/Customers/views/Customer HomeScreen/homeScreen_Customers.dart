import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/customerAddEnquiryScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../widgets/CustomCustomersTabBar.dart';
import '../../widgets/searchWidgetWithAutoComplete.dart';
import 'Customer Details/active_CustomerDeatails.dart';
import 'active_Customers.dart';
import 'inactive_Customers.dart';

class CustomersHomeScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedregion;
   CustomersHomeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedregion});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,value1,child) {
        return Scaffold(
            backgroundColor: whiteF4F4,
            appBar: const Appbar_Widget(
              title: "Customers",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            body: Consumer<SalesManagerMainProvider>(
              builder: (context1,salesVal,child) {
                return Consumer<MainProvider>(builder: (context, value, child) {
                  String selectedCategory = value.selectedCustomerCategory;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          sizedBoxHT10,
                          CustomCustomerTabBar(
                            categories:  [
                              "Active Customers",
                              "Inactive Customers"
                            ],
                            selectedCategory: selectedCategory,
                            onCategorySelected: (category) {
                              value.setCustomerCategory(category);
                            },
                            onTabIndexChanged: (index) {
                              value.setPageIndex;
                            },
                          ),
                          sizedBoxHT15,

                       // Autocomplete................
                          CustomerSearchBarForSalesManagerCustomers(
                            customersList: salesVal.customersListSalesManager,
                            label: "Search Customer",
                            textColor: grey9B9B,
                            onCustomerSelected: (customer) {
                              // Navigate to customer details page when selected
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ActiveCustomerDetails(
                                    customerName: customer.customerName ?? '',
                                    customerMobileNumber: customer.customerMobileNumber ?? '',
                                    customerBuildingName: customer.customerBuildingName ?? '',
                                    customerRoute: customer.customerRoute ?? '',
                                    customerFloor: customer.customerFloorNumber ?? '',
                                    customerRoomNumber: customer.customerRoomNumber ?? '',
                                    customerWhatsAppNumber: customer.customerWhatsappNumber ?? '',
                                    customerEmail: customer.customerEmail ?? '',
                                    customerStreetName: customer.customerStreetName ?? '',
                                    customerMainRoade: customer.customerMainRoad ?? '',
                                    customerLocation: customer.customerLocation ?? '',
                                    customerId: "",
                                  ),
                                ),
                              );
                            },
                          ),

                          sizedBoxHT15,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Customers",
                                fontSize: 14,
                                fontweight: wt500,
                              ),
                              GestureDetector(
                                onTap: () {
                                  value1.resetCustomerTabSelection();
                                  callNext(CustomerAddEnquiryScreenForSalesManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion),
                                      context);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 5),
                                  decoration: BoxDecoration(
                                      color: blue3F9D,
                                      borderRadius: BorderRadius.circular(30)),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.add_circle_outline_outlined,
                                        color: whiteFFFF,
                                        size: 16,
                                      ),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: 'Add Customer',
                                        fontSize: 14,
                                        fontweight: wt500,
                                        color: whiteFFFF,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT15,
                          _getContentForSelectedCategory(selectedCategory, context),
                        ],
                      ),
                    ),
                  );
                });
              }
            ));
      }
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "Active Customers":
        return activeCustomers(context);
      case "Inactive Customers":
        return inactiveCustomers(context);
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
