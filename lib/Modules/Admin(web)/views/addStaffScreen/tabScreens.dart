import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/tabbars.dart';

import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/databaseFuctionsController.dart';
import '../../models/adminModels.dart';
import 'StaffDetailsScreen.dart';

class TabScreen extends StatelessWidget {
  TabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return Column(
      children: [
        Container(
          padding: EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 2,
                offset: const Offset(0, 4), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: getTabs(
              context,
              provider.selectedEmployee,
            ),
          ),
        ),
        sizedBoxHT20,
        getContentForEmployee(context)
      ],
    );
  }

  Widget getContentForSelectedCategory(BuildContext context, String category) {
    switch (category) {
      case "All":
        return EmployeeDetailScreen();
      case "Abu Dhabi":
        return EmployeeDetailScreen();
      case "Dubai":
        return EmployeeDetailScreen();
      case "Sharjah":
        return EmployeeDetailScreen();
      case "Ajman":
        return EmployeeDetailScreen();
      case "Al Ain":
        return EmployeeDetailScreen();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }

  Widget getTabs(BuildContext context, String category) {
    switch (category) {
      case 'All':
        return RegionTabAllEmployees();
      case "Salesman":
        return RegionTabAllSalesman();
      case "Sales Executive":
        return RegionTabAllSalesExecutive();
      case "Driver":
        return RegionTabAllDriver();
      case "Store Operator":
        return RegionTabAllStoreOperator();
      case "CC Agent":
        return RegionTabAllCCAgent();
      case "Cashier":
        return RegionTabAllCashier();
      case "Head Cashier":
        return RegionTabAllHeadCashier();
      case "Finance Manager":
        return RegionTabAllFinanceManager();
      case "Service Technician":
        return RegionTabAllServiceTechnician();
      case "Sales Manager":
        return RegionTabAllSalesManager();
      case "CC Manager":
        return RegionTabAllCCManager();
      case "Store Manager":
        return RegionTabAllStoreManager();
      case "Branch Manager":
        return RegionTabAllBranchManager();

      default:
        return const Center(child: Text("No Orders Available"));
    }
  }

  Widget getContentForEmployee(
    BuildContext context,
  ) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    switch (provider.selectedEmployee) {
      case 'All':
        return getContentForSelectedCategory(
            context, provider.selectedAllRegion);

      case 'Sales Executive':
        return getContentForSelectedCategory(
            context, provider.selectedSalesExecutive);

      case 'Salesman':
        return getContentForSelectedCategory(
            context, provider.selectedSalesman);

      case 'Driver':
        return getContentForSelectedCategory(context, provider.selectedDriver);

      case 'Store Operator':
        return getContentForSelectedCategory(
            context, provider.selectedStoreOperator);

      case 'CC Agent':
        return getContentForSelectedCategory(context, provider.selectedCCAgent);

      case 'Cashier':
        return getContentForSelectedCategory(context, provider.selectedCashier);

      case 'Head Cashier':
        return getContentForSelectedCategory(
            context, provider.selectedHeadCashier);

      case 'Finance Manager':
        return getContentForSelectedCategory(
            context, provider.selectedFinanceManager);

      case 'Service Technician':
        return getContentForSelectedCategory(
            context, provider.selectedServiceTechnician);

      case 'Sales Manager':
        return getContentForSelectedCategory(
            context, provider.selectedSalesManager);

      case 'CC Manager':
        return getContentForSelectedCategory(
            context, provider.selectedCCManager);

      case 'Store Manager':
        return getContentForSelectedCategory(
            context, provider.selectedStoreManager);

      case 'Branch Manager':
        return getContentForSelectedCategory(
            context, provider.selectedBranchManager);

      default:
        return const SizedBox();
    }
  }
}

class EmployeeDetailScreen extends StatelessWidget {
  EmployeeDetailScreen({super.key});
  List<String> employeeType = [
    'Salesman',
    'Sales Executive',
    'Driver',
    'Store Operator',
    'CC Agent',
    'Cashier',
    'Head Cashier',
    'Finance Manager',
    'Service Technician',
    'Sales Manager',
    'CC Manager'
  ];
  List<String> routeNumbers = ["111", "123", "345", "349"];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      int crossAxisCount = constraints.maxWidth >= 950 ? 2 : 1;
      return Consumer<AdminController>(
          builder: (context1, staffDetails, child) {
        return staffDetails.addStaffDetailsList.isNotEmpty
            ? GridView.builder(
                itemCount: staffDetails.addStaffDetailsList.length,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: 190,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16),
                itemBuilder: (context, index) {
                  var staff = staffDetails.addStaffDetailsList[index];

                  return InkWell(
                    onTap: () {
                      staffDetails.setSelectedRoute(staff.staffRoute);
                      staffDetails.setSelectedJobRole(staff.staffJobRole);
                      staffDetails.setSelectedRegion(staff.staffRegion);

                      staffDetails.staffEmployeeIdController.text =
                          staff.staffEmployeeId;
                      staffDetails.staffRoteController.text = staff.staffRoute;
                      staffDetails.staffNameController.text = staff.staffName;
                      staffDetails.staffPhoneNumberController.text =
                          staff.staffPhoneNumber;
                      staffDetails.staffWhatsappController.text =
                          staff.staffWhatsappNumber;
                      staffDetails.staffEmiratesIdController.text =
                          staff.staffEmiratesId;

                      callNext(
                          StaffDetailsPage(
                            staffId: staff.staffId,
                            staffJobRole: staff.staffJobRole,
                            staffRegion: staff.staffRegion,
                            staffRoute: staff.staffRoute,
                            staffImage: staff.staffImage,
                          ),
                          context);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      margin: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(17),
                                  image: DecorationImage(
                                    image:
                                        AssetImage("assets/images/Ahsan.png"),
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: staff.staffName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        provider.selectedEmployee == 'All'
                                            ? Text_Widget(
                                                text: employeeType[index],
                                                fontSize: 14,
                                                fontweight: wt400,
                                              )
                                            : getEmployeeType(context,
                                                provider.selectedEmployee)
                                      ],
                                    ),
                                    Row(
                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "EMP ID ",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 10,
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          staff.staffEmployeeId,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 12,
                                                        color: blue008E,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              sizedBoxWT3,
                                              Text_Widget(
                                                text: staff.staffPhoneNumber,
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                              sizedBoxWT3,
                                              Text_Widget(
                                                text:
                                                    "EID ${staff.staffEmiratesId}",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ),
                                        sizedBoxHT20,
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
                              Container(
                                padding: const EdgeInsets.only(
                                    top: 1, left: 6, right: 6, bottom: 1),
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
                                    SizedBox(
                                      height: 30,
                                      child: Consumer<AdminController>(builder:
                                          (context2, adminProvider, child) {
                                        return Consumer<
                                                DatabaseFunctionProvider>(
                                            builder: (context1, routeProvider,
                                                child) {
                                          List<RouteDetails> filteredRoutes =
                                              routeProvider.routeDetailsList
                                                  .where((route) =>
                                                      route.routeId ==
                                                      staff.staffRouteId)
                                                  .toList();

                                          return ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: filteredRoutes.length,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              final route =
                                                  filteredRoutes[index];
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 5),
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10,
                                                      vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: whiteFFFF,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            18),
                                                  ),
                                                  child: Center(
                                                    child: Text_Widget(
                                                      text: route.routeNo,
                                                      fontSize: 12,
                                                      fontweight:
                                                          FontWeight.w400,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        });
                                      }),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    if (staff.isDeactivated)
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: Colors.red, // Red Background
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          'DeactivatedCustomer',
                                          style: TextStyle(
                                            color: Colors.white, // White Text
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    sizedBoxWT10,
                                    Image.asset(
                                      'assets/mapButton.png',
                                      scale: 2.1,
                                    ),
                                    sizedBoxWT15,
                                    Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.3,
                                    ),
                                    sizedBoxWT15,
                                    Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.1,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                })
            : Center(
                child: Text(
                  "No Data",
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              );
      });
    });
  }

  Widget getEmployeeType(BuildContext context, String category) {
    String text;

    switch (category) {
      case "Salesman":
        text = "Salesman";
        break;
      case "Sales Executive":
        text = "Sales Executive";
        break;
      case "Driver":
        text = "Driver";
        break;
      case "Store Operator":
        text = "Store Operator";
        break;
      case "CC Agent":
        text = "CC Agent";
        break;
      case "Cashier":
        text = "Cashier";
        break;
      case "Head Cashier":
        text = "Head Cashier";
        break;
      case "Finance Manager":
        text = "Finance Manager";
        break;
      case "Service Technician":
        text = "Service Technician";
        break;
      case "Sales Manager":
        text = "Sales Manager";
        break;
      case "CC Manager":
        text = "CC Manager";
        break;
      case "Store Manager":
        text = "Store Manager";
        break;
      case "Branch Manager":
        text = "Branch Manager";
        break;
      default:
        text = "No Orders Available";
    }

    return Text_Widget(
      text: text,
      fontSize: 14,
      fontweight: wt400,
    );
  }
}
