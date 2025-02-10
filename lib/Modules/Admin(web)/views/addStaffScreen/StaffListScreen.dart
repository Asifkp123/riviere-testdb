import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/tabScreens.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/tabbars.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'AddStaffScreen.dart';

class StaffListPage extends StatelessWidget {
  StaffListPage({super.key});
  List<String> employeeTypes = [
    'Select Job Role',
    'Sales Executive',
    'Salesman',
    'Driver',
    'Store Operator',
    'CC Agent',
    'Cashier',
    'Head Cashier',
    'Finance Manager',
    'Service Technician',
    'Sales Manager',
    'CC Manager',
    'Store Manager',
    'Branch Manager',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    final adminValue = Provider.of<AdminController>(context);


    int totalNotifications = adminValue.addStaffDetailsList.length;
    int staffsOfSalesExecutive = 90;
    int staffsOfDriver = 220;
    int staffsOfStoreOperator = 120;
    int staffsOfCCAgent = 110;
    int staffsOfCashier = 96;
    int staffsOfHeadCashier = 105;
    int staffsOfFinanceManager = 320;
    int staffsOfServiceTechnician = 123;
    int staffsOfSalesManager = 231;
    int staffsOfCCManager = 221;
    int staffsOfStoreManager = 111;
    int staffsOfBranchManager = 123;
    switch (provider.selectedEmployee) {
      case 'All':
        provider.employeeCount = totalNotifications;
        break;
      case 'Sales Executive':
        provider.employeeCount = staffsOfSalesExecutive;
        break;
      case 'Driver':
        provider.employeeCount = staffsOfDriver;
        break;
      case 'Store Operator':
        provider.employeeCount = staffsOfStoreOperator;
        break;
      case 'CC Agent':
        provider.employeeCount = staffsOfCCAgent;
        break;
      case 'Cashier':
        provider.employeeCount = staffsOfCashier;
        break;
      case 'Head Cashier':
        provider.employeeCount = staffsOfHeadCashier;
        break;
      case 'Finance Manager':
        provider.employeeCount = staffsOfFinanceManager;
        break;
      case 'Service Technician':
        provider.employeeCount = staffsOfServiceTechnician;
        break;
      case 'Sales Manager':
        provider.employeeCount = staffsOfSalesManager;
        break;
      case 'CC Manager':
        provider.employeeCount = staffsOfCCManager;
        break;
      case 'Store Manager':
        provider.employeeCount = staffsOfStoreManager;
        break;
      case 'Branch Manager':
        provider.employeeCount = staffsOfBranchManager;
        break;
      default:
        provider.employeeCount =
            0; // Default case for handling unexpected values
        break;
    }

    return Consumer<AdminController>(builder: (
      context1,
      staffValue,
      child,
    ) {
      return Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 10),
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
                      text: "Add Staffs",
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
                            offset: const Offset(
                                0, 1), // changes position of shadow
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
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0)),
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    PrimaryButton_Widget(
                      width: 240,
                      text: 'Add Staff',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        staffValue.clearStaffField();
                        callNext(AddStaffPage(), context);
                      },
                      height: 50,
                    )
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                ),
                child: EmployeesTab(),
              ),
              SizedBox(height: 16),
              getContentForEmployee(context)
            ],
          ),
        ),
      );
    });
  }

  Widget getContentForEmployee(
    BuildContext context,
  ) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    switch (provider.selectedEmployee) {
      case 'All':
        return TabScreen();

      case 'Sales Executive':
        return TabScreen();

      case 'Salesman':
        return TabScreen();

      case 'Driver':
        return TabScreen();

      case 'Store Operator':
        return TabScreen();

      case 'CC Agent':
        return TabScreen();

      case 'Cashier':
        return TabScreen();

      case 'Head Cashier':
        return TabScreen();

      case 'Finance Manager':
        return TabScreen();

      case 'Service Technician':
        return TabScreen();

      case 'Sales Manager':
        return TabScreen();

      case 'CC Manager':
        return TabScreen();

      case 'Store Manager':
        return TabScreen();

      case 'Branch Manager':
        return TabScreen();

      default:
        return const SizedBox();
    }
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard(
      {super.key,
      required this.description,
      required this.notificationTitle,
      required this.datetime});
  final String description;
  final String notificationTitle;
  final String datetime;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // Shadow color
          spreadRadius: 2, // Spread radius
          blurRadius: 5, // Blur radius
          offset: Offset(0, 1), // Changes the position of the shadow
        ),
      ], color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: notificationTitle,
            fontSize: 14,
            fontweight: wt700,
          ),
          Text_Widget(
            text: description,
            fontSize: 14,
            fontweight: wt500,
          ),
          Text_Widget(
            text: datetime,
            fontSize: 12,
            fontweight: wt400,
          )
        ],
      ),
    );
  }
}

Widget buildTextField(
    String label, String hint, TextEditingController controller) {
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
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextField(
          controller: controller, // Added controller
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0),
            hintText: hint,
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          onChanged: (text) {
            print('Input: $text');
          },
        ),
      ),
    ],
  );
}
