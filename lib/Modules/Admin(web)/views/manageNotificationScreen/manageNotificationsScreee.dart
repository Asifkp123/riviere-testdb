import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/manageNotificationScreen/createNotificationScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

class ManageNotificationsScreen extends StatelessWidget {
  ManageNotificationsScreen({super.key});

  List titles = [
    "Emergency Repairs",
    "Emergency Repairs",
    "Water Quality Assurance",
    "Water Quality Assurance",
    "System Upgrades",
    "System Upgrades"
  ];

  List descriptions = [
    "Power outages affecting water systems",
    "Power outages affecting water systems , Flushing systems and maintaining treatment facilities to ensure safe drinking water",
    "Flushing systems and maintaining treatment facilities to ensure safe drinking water",
    "Flushing systems and maintaining treatment facilities to ensure safe drinking water",
    "Power outages affecting water systems , Flushing systems and maintaining treatment facilities to ensure safe drinking water",
    "Enhancing our network with newer technology and expanded capacity"
  ];

  List dates = [
    "06-07-2024 04:37 PM",
    "06-07-2024 04:37 PM",
    "06-07-2024 04:37 PM",
    "06-07-2024 04:37 PM",
    "06-07-2024 04:37 PM",
    "06-07-2024 04:37 PM"
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);

    int totalNotifications = titles.length;
    int notificationsOfSalesExecutive = titles.length;
    int notificationsOfDriver = titles.length;
    int notificationsOfStoreOperator = titles.length;
    int notificationsOfCCAgent = titles.length;
    int notificationsOfCashier = titles.length;
    int notificationsOfHeadCashier = titles.length;
    int notificationsOfFinanceManager = titles.length;
    int notificationsOfServiceTechnician = titles.length;
    int notificationsOfSalesManager = titles.length;
    int notificationsOfCCManager = titles.length;
    int notificationsOfStoreManager = titles.length;
    int notificationsOfBranchManager = titles.length;
    switch (provider.selectedEmp) {
      case 'All':
        provider.notificationsCount = totalNotifications;
        break;
      case 'Sales Executive':
        provider.notificationsCount = notificationsOfSalesExecutive;
        break;
      case 'Driver':
        provider.notificationsCount = notificationsOfDriver;
        break;
      case 'Store Operator':
        provider.notificationsCount = notificationsOfStoreOperator;
        break;
      case 'CC Agent':
        provider.notificationsCount = notificationsOfCCAgent;
        break;
      case 'Cashier':
        provider.notificationsCount = notificationsOfCashier;
        break;
      case 'Head Cashier':
        provider.notificationsCount = notificationsOfHeadCashier;
        break;
      case 'Finance Manager':
        provider.notificationsCount = notificationsOfFinanceManager;
        break;
      case 'Service Technician':
        provider.notificationsCount = notificationsOfServiceTechnician;
        break;
      case 'Sales Manager':
        provider.notificationsCount = notificationsOfSalesManager;
        break;
      case 'CC Manager':
        provider.notificationsCount = notificationsOfCCManager;
        break;
      case 'Store Manager':
        provider.notificationsCount = notificationsOfStoreManager;
        break;
      case 'Branch Manager':
        provider.notificationsCount = notificationsOfBranchManager;
        break;
      default:
        provider.notificationsCount =
            0; // Default case for handling unexpected values
        break;
    }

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
                    text: "Manage Notifications",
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
                    width: 240,
                    text: 'Create Notification',
                    fontSize: 19,
                    fontweight: wt500,
                    onPressed: () {
                      callNext(CreateNotificationScreen(), context);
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
              child: EmployeesTab(),
            ),
            SizedBox(height: 16),
            if (provider.selectedEmp == 'All' ||
                provider.selectedEmp == 'Sales Executive' ||
                provider.selectedEmp == 'Driver' ||
                provider.selectedEmp == 'Store Operator' ||
                provider.selectedEmp == 'CC Agent' ||
                provider.selectedEmp == 'Cashier' ||
                provider.selectedEmp == 'Head Cashier' ||
                provider.selectedEmp == 'Finance Manager' ||
                provider.selectedEmp == 'Service Technician' ||
                provider.selectedEmp == 'Sales Manager' ||
                provider.selectedEmp == 'CC Manager' ||
                provider.selectedEmp == 'Store Manager' ||
                provider.selectedEmp == 'Branch Manager')
              MasonryGridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                itemCount: titles.length,
                itemBuilder: (context, index) {
                  return NotificationCard(
                      description: descriptions[index],
                      notificationTitle: titles[index],
                      datetime: dates[index]);
                },
              )
            else
              CircularProgressIndicator(),
          ],
        ),
      ),
    );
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

class EmployeesTab extends StatelessWidget {
  EmployeesTab({
    Key? key,
  }) : super(key: key);

  final List<String> employees = [
    'All',
    'Sales Executive',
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
    "Branch Manager"
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenControllerForAdmin>(context);
    return Expanded(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: employees.map((employee) {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () {
                  filterProvider.setSelectedEmp(employee);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                        color: filterProvider.selectedEmp == employee
                            ? blue3F9D
                            : Colors.grey,
                        width: 1),
                    color: filterProvider.selectedEmp == employee
                        ? blue3F9D
                        : Colors.white,
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Text(
                          employee,
                          style: TextStyle(
                            color: filterProvider.selectedEmp == employee
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                        filterProvider.selectedEmp == employee
                            ? Container(
                                margin: EdgeInsets.only(left: 10),
                                decoration: BoxDecoration(
                                    color: Colors.white24,
                                    borderRadius: BorderRadius.circular(15)),
                                padding: EdgeInsets.symmetric(
                                    vertical: 3, horizontal: 8),
                                child: Center(
                                  child: Text(
                                    filterProvider.notificationsCount
                                        .toString(),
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
        ),
      ),
    );
  }
}
