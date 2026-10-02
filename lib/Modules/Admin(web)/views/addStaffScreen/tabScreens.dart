import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/addStaffScreen/widgets/tabbars.dart';

import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/pagination_provider.dart';
import '../../models/adminModels.dart';
import '../../widgets/filter_buttons_for_admin.dart';
import 'StaffDetailsScreen.dart';

class TabScreen extends StatelessWidget {
  TabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);


    return Column(
      children: [
        // Container(
        //   padding: EdgeInsets.only(bottom: 10),
        //   decoration: BoxDecoration(
        //     color: whiteFFFF,
        //     boxShadow: [
        //       BoxShadow(
        //         color: Colors.black.withOpacity(0.1),
        //         spreadRadius: 1,
        //         blurRadius: 2,
        //         offset: const Offset(0, 4), // changes position of shadow
        //       ),
        //     ],
        //   ),
        //   child: Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 10.0),
        //     child: getTabs(
        //       context,
        //       provider.selectedEmployee,
        //     ),
        //   ),
        // ),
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
      case 'Salesman':
        return RegionTabAllEmployees();
      case 'Driver':
        return RegionTabAllEmployees();

      case 'Store Operator':
        return RegionTabAllEmployees();

      case 'Cashier':
        return RegionTabAllEmployees();

      case 'Head Cashier':
        return RegionTabAllEmployees();

      case 'Finance Manager':
        return RegionTabAllEmployees();

      case 'Sales Manager':
        return RegionTabAllEmployees();

      case 'Customer Care Manager':
        return RegionTabAllEmployees();

      case 'Store Manager':
        return RegionTabAllEmployees();

      case 'Customer Care Agent':
        return RegionTabAllEmployees();

      case 'Branch Manager':
        return RegionTabAllEmployees();

      case 'Sales Executive':
        return RegionTabAllEmployees();

      case 'General Manager':
        return RegionTabAllEmployees();
      case 'Service Technician':
        return RegionTabAllEmployees();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }

  Widget getContentForEmployee(
    BuildContext context,
  ) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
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

      case 'Customer Care Agent':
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

      case 'Customer Care Manager':
        return getContentForSelectedCategory(
            context, provider.selectedCCManager);

      case 'Store Manager':
        return getContentForSelectedCategory(
            context, provider.selectedStoreManager);

      case 'Branch Manager':
        return getContentForSelectedCategory(
            context, provider.selectedBranchManager);
      case 'General Manager':
        return getContentForSelectedCategory(
            context, provider.selectedBranchManager);

      default:
        return const SizedBox();
    }
  }
}

class EmployeeDetailScreen extends StatelessWidget {

  EmployeeDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminProvider>(context);
    final List<FilterItem> statusItems = [
      FilterItem(
        name: 'Active',
        count: adminController.staffList
            .where((s) => !s.isDeactivated && s.vacationCustomer != 'On Vacation' && s.spareStaffStatus != 'Spare Staff')
            .length,
      ),
      FilterItem(
        name: 'Vacation',
        count: adminController.staffList
            .where((s) => s.vacationCustomer == 'On Vacation')
            .length,
      ),
      FilterItem(
        name: 'Spare Staff',
        count: adminController.staffList
            .where((s) => s.spareStaffStatus == 'Spare Staff' && !s.isDeactivated && s.vacationCustomer != 'On Vacation')
            .length,
      ),
    ];
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: FilterButtonsForWithUnderline(
                unSelectedTextColor: Colors.black,
                borderColor: Colors.transparent,
                borderRadius: 8,
                items: statusItems,
                onItemSelected: (item) {
                  // Debug print statusItems and item
                  print('statusItems: ${statusItems.map((i) => i.toString()).toList()}');
                  print('Selected item: $item, item.runtimeType: ${item.runtimeType}');

                  // Get the index of the selected item
                  int index = statusItems.indexOf(item);

                  // Debug print with timestamp
                  print('onItemSelected called: item=$item, index=$index, '
                      'timestamp=${DateTime.now()}, currentSelectedIndex=${adminController.selectedIndex}');

                  // Only proceed if the selected index has changed
                  if (adminController.selectedIndex != index) {
                    // Update the selected index in the controller
                    adminController.setSelectedIndex(index);

                    // Handle filter selection
                    if (item.toString().contains('Active') || item.name == 'Active') {
                      print('active clicked');
                      adminController.getFilteredStaffList(adminController.staffList, true, index);
                    } else if (item.toString().contains('Vacation') || item.name == 'Vacation') {
                      print('vacationclicked0');
                      adminController.getFilteredStaffList(adminController.staffList, false, index);
                    } else if (item.toString().contains('Spare Staff') || item.name == 'Spare Staff') {
                      print('spare staff clicked');
                      adminController.getFilteredStaffList(adminController.staffList, false, index);
                    } else {
                      print('Unexpected item name: $item');
                    }
                  } else {
                    print('Skipping redundant call for index=$index');
                  }
                },
                isStatusFilter: true,
              ),
            ),

            // Download button
            Container(
              width: width / 9.14,
              padding: EdgeInsets.symmetric(
                horizontal: width / 106.6,
                vertical: width / 128,
              ),
              decoration: BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xFF333333),
                    offset: Offset(0, 4),
                    blurRadius: 10,
                    spreadRadius: -2,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/web/images/excel icon.png",
                    width: width / 53.33,
                    height: width / 53.33,
                  ),
                  SizedBox(width: width / 300),
                  Text_Widget(
                    text: "Download",
                    fontSize: width / 80,
                    fontweight: wt500,
                    color: whiteFFFF,
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10,),
        LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
          return Consumer2<AdminProvider, PaginationProvider>(builder: (context1, adminPro,paginationPro, child) {
            // final paginatedList = paginationPro.getPaginatedStaffList(
            //   adminPro.filteredStaffList,
            // );
            final paginatedRoutes = adminPro.filteredStaffList;
            final totalPages = paginationPro.getTotalPages(adminPro.filteredStaffList.length);
            return paginatedRoutes.isNotEmpty
                ? Column(
                  children: [
                    GridView.builder(
                        itemCount: paginatedRoutes.length,
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 1,
                            mainAxisExtent: 180,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16),
                        itemBuilder: (context, index) {
                          var staff = paginatedRoutes[index];
                          Color backgroundColor = adminPro.hoveredIndex == index
                              ? Colors.grey[200]!
                              : Colors.white;

                          return MouseRegion(
                            onEnter: (_) {
                              adminPro.setHoveredIndex(index);
                            },
                            onExit: (_) {
                              adminPro.resetHoveredIndex();
                            },
                            child: InkWell(
                              onTap: () {
                                Future.microtask(() {
                                  adminPro.updateRoutes(staff.staffRoute);
                                  adminPro.setSelectedJobRole(staff.staffJobRole);
                                  adminPro.setDetailsPageRegion(staff.staffRegion);
                                  adminPro.staffEmployeeIdController.text =
                                      staff.staffEmployeeId;
                                  adminPro.staffRoteController.text =
                                      staff.staffRoute.join(", ");
                                  adminPro.staffNameController.text =
                                      staff.staffName;
                                  adminPro.staffFirstNameController.text =
                                      staff.firstName.isNotEmpty ? staff.firstName : staff.staffName;
                                  adminPro.staffLastNameController.text =
                                      staff.lastName;
                                  adminPro.staffPhoneNumberController.text =
                                      staff.staffPhoneNumber;
                                  adminPro.staffWhatsappController.text =
                                      staff.staffWhatsappNumber;
                                  adminPro.staffEmiratesIdController.text =
                                      staff.staffEmiratesId;
                                  adminPro.staffUserNameController.text =
                                      staff.userName;
                                  adminPro.staffPasswordController.text =
                                      staff.password;
                                });

                                Future.delayed(Duration(milliseconds: 100), () {
                                  callNext(
                                      StaffDetailsPage(
                                        staffId: staff.staffId,
                                        staffJobRole: staff.staffJobRole,
                                        staffRegion: adminPro.detailsPageRegion,
                                        staffRoute: staff.staffRoute.join(", "),
                                        staffImage: staff.staffImage,
                                        staffSection:  staff.section,
                                      ),
                                      context);
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                //margin: EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: backgroundColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                Container(
                                margin: const EdgeInsets.only(top: 5),
                                height: 100,
                                width: 100,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(17),
                                  child: staff.settingsimage != null
                                      ? Image(
                                    image: staff.settingsimage!,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        "assets/person.png",
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  )
                                      : (staff.staffImage.isNotEmpty
                                      ? Image.network(
                                    staff.staffImage,
                                    fit: BoxFit.contain,
                                    loadingBuilder: (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          value: loadingProgress.expectedTotalBytes != null
                                              ? loadingProgress.cumulativeBytesLoaded /
                                              loadingProgress.expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        "assets/person.png",
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  )
                                      : Image.asset(
                                    "assets/person.png",
                                    fit: BoxFit.cover,
                                  )),
                                ),
                              ),
                                        sizedBoxWT5,
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                   Text_Widget(
                                                     text: staff.userName.trim().isNotEmpty
                                                         ? staff.userName.trim()
                                                         : staff.staffName,
                                                     fontSize: 14,
                                                     fontweight: FontWeight.w500,
                                                     color: black1111,
                                                   ),
                                                  Text_Widget(
                                                    text: staff.staffJobRole,
                                                    fontSize: 14,
                                                    fontweight: wt400,
                                                  )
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
                                                                text: staff
                                                                    .staffEmployeeId,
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
                                                  InkWell(
                                                    onTap: () async {
                                                      final provider = Provider.of<AdminProvider>(context, listen: false);
                                                      await provider.fetchStaffVacationDetails(staff.staffId);

                                                      final isOnVacation = staff.vacationCustomer == 'On Vacation';
                                                      showVacationDialog(context,staff.staffId,isOnVacation);
                                                    },
                                                    child: Container(
                                                      height: 36,
                                                      padding: const EdgeInsets.symmetric(horizontal: 16),
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(26),
                                                        color: blue8ED0,
                                                      ),
                                                      child: Center(
                                                        child: Text_Widget(
                                                          text: "Mark Vacation",
                                                          fontSize: 12,
                                                          fontweight: FontWeight.w500,
                                                          color: Colors.white,
                                                        ),
                                                      ),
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
                                                child: Consumer<AdminProvider>(builder:
                                                    (context2, adminProvider, child) {
                                                  return Consumer<AdminProvider>(
                                                      builder: (context1, routeProvider,
                                                          child) {
                                                    List<RouteDetails> filteredRoutes =
                                                        routeProvider.routeDetailsList
                                                            .where((route) => staff
                                                                .staffRouteId
                                                                .contains(
                                                                    route.routeId))
                                                            .toList();
                                                    return ListView.builder(
                                                      scrollDirection: Axis.horizontal,
                                                      itemCount: filteredRoutes.length,
                                                      shrinkWrap: true,
                                                      itemBuilder: (context, index) {
                                                        final route =
                                                            filteredRoutes[index];
                                                        return Padding(
                                                          padding:
                                                              const EdgeInsets.only(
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
                                                    'Deactivated Customer',
                                                    style: TextStyle(
                                                      color: Colors.white, // White Text
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                )
                                              else if (staff.spareStaffStatus == 'Spare Staff' &&
                                                  staff.vacationCustomer != 'On Vacation')
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 10, vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: const Color.fromARGB(255, 60, 57, 238),
                                                    borderRadius:
                                                        BorderRadius.circular(20),
                                                  ),
                                                  child: const Text(
                                                    'Spare Staff',
                                                    style: TextStyle(
                                                      color: Colors.white,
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
                            ),
                          );
                        }),
                    // staffPaginationRow(context, adminPro,''),




                  ],
                )
                : Center(
                    child: Text(
                      "No Data",
                      style: TextStyle(color: Colors.black, fontSize: 20),
                    ),
                  );
          });
        }),
      ],
    );
  }
}
// Widget staffPaginationRow(BuildContext context, AdminProvider adminProvider, String? selectedRegionId) {
//   final totalPages = adminProvider.getTotalStaffPages();
//   final currentPage = adminProvider.staffCurrentPageIndex;
//
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//       // First Page
//       _buildPageButton(
//         icon: Icons.first_page,
//         onPressed: currentPage > 0
//             ? () => adminProvider.fetchStaffPageAt(0, regionId: selectedRegionId)
//             : null,
//         isSelected: false,
//       ),
//
//       // Previous Page
//       _buildPageButton(
//         icon: Icons.arrow_back,
//         onPressed: adminProvider.canGoToPreviousStaffPage()
//             ? () => adminProvider.goToPreviousStaffPage(regionId: selectedRegionId)
//             : null,
//         isSelected: false,
//       ),
//
//       // Page Number Buttons (e.g., 1 2 3 ...)
//       for (int i = 0; i < totalPages; i++)
//         _buildPageButton(
//           text: "${i + 1}",
//           isSelected: i == currentPage,
//           onPressed: () => adminProvider.fetchStaffPageAt(i, regionId: selectedRegionId),
//         ),
//
//       // Next Page
//       _buildPageButton(
//         icon: Icons.arrow_forward,
//         onPressed: adminProvider.canGoToNextStaffPage()
//             ? () => adminProvider.goToNextStaffPage(regionId: selectedRegionId)
//             : null,
//         isSelected: false,
//       ),
//
//       // Last Page
//       _buildPageButton(
//         icon: Icons.last_page,
//         onPressed: currentPage < totalPages - 1
//             ? () => adminProvider.fetchStaffPageAt(totalPages - 1, regionId: selectedRegionId)
//             : null,
//         isSelected: false,
//       ),
//     ],
//   );
// }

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

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var text = newValue.text;
    if (newValue.selection.baseOffset < oldValue.selection.baseOffset) {
      return newValue;
    }
    text = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (text.length > 8) {
      text = text.substring(0, 8);
    }
    final StringBuffer newText = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      newText.write(text[i]);
      if ((i == 1 || i == 3) && i != text.length - 1) {
        newText.write('/');
      }
    }
    return TextEditingValue(
      text: newText.toString(),
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

DateTime? _parseDateString(String text) {
  try {
    final parts = text.split('/');
    if (parts.length == 3) {
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);
      if (year >= 2000 && year <= 2100 && month >= 1 && month <= 12 && day >= 1 && day <= 31) {
        final date = DateTime(year, month, day);
        if (date.day == day && date.month == month && date.year == year) {
          return date;
        }
      }
    }
  } catch (_) {}
  return null;
}

void showVacationDialog(BuildContext context, String staffId, isEditing) {
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  final provider = Provider.of<AdminProvider>(context, listen: false);
  DateTime? fromDate = provider.vacationFromDate;
  DateTime? toDate = provider.vacationToDate;

  // 🟦 Pre-fill controllers if editing
  if (isEditing && fromDate != null && toDate != null) {
    fromDateController.text = DateFormat('dd/MM/yyyy').format(fromDate);
    toDateController.text = DateFormat('dd/MM/yyyy').format(toDate);
  }

  showDialog(
    context: context,
    builder: (context) {
      bool isLoading = false;
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.all(16),
        content: StatefulBuilder(
          builder: (context, setState) {
            int totalDays = 0;
            if (fromDate != null && toDate != null) {
              totalDays = toDate!.difference(fromDate!).inDays + 1;
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isEditing ? "Edit Vacation" : "Mark Vacation",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // From Date
                TextField(
                  controller: fromDateController,
                  keyboardType: TextInputType.datetime,
                  inputFormatters: [
                    DateInputFormatter(),
                  ],
                  decoration: InputDecoration(
                    labelText: 'From Date (DD/MM/YYYY)',
                    hintText: 'Enter From Date',
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: fromDate ?? DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() {
                            fromDate = picked;
                            fromDateController.text =
                                "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
                          });
                        }
                      },
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (val) {
                    final parsed = _parseDateString(val);
                    if (parsed != null) {
                      setState(() {
                        fromDate = parsed;
                      });
                    }
                  },
                ),
                const SizedBox(height: 12),

                // To Date
                TextField(
                  controller: toDateController,
                  keyboardType: TextInputType.datetime,
                  inputFormatters: [
                    DateInputFormatter(),
                  ],
                  decoration: InputDecoration(
                    labelText: 'To Date (DD/MM/YYYY)',
                    hintText: 'Enter To Date',
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () async {
                        if (fromDate == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please select 'From Date' first"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        DateTime firstSelectableToDate = fromDate!;
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: toDate ?? firstSelectableToDate,
                          firstDate: firstSelectableToDate,
                          lastDate: DateTime(2100),
                        );

                        if (picked != null) {
                          setState(() {
                            toDate = picked;
                            toDateController.text =
                                "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
                          });
                        }
                      },
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: (val) {
                    final parsed = _parseDateString(val);
                    if (parsed != null) {
                      setState(() {
                        toDate = parsed;
                      });
                    }
                  },
                ),

                if (fromDate != null && toDate != null) ...[
                  const SizedBox(height: 12),
                  TextField(
                    key: ValueKey(totalDays),
                    controller: TextEditingController(text: "$totalDays Days"),
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Total Days',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],

                const SizedBox(height: 24),
                Consumer<AdminProvider>(
                  builder: (context35, provider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            side: const BorderSide(color: Color(0xFF2C3F91)),
                          ),
                          child: const Text("Cancel", style: TextStyle(color: Color(0xFF2C3F91))),
                        ),

                        // 🟦 If editing, show REMOVE button
                        if (isEditing)
                          OutlinedButton(
                            onPressed: () async {
                              setState(() => isLoading = true);
                              bool removed = await provider.removeStaffVacation(staffId);
                              setState(() => isLoading = false);

                              if (removed) {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Vacation removed successfully"),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                                provider.fetchStaffDetails(
                                  regionId: provider.selectedRegionId,
                                  staffRole: provider.selectedStaffRole,
                                  status: provider.selectedStatuss,
                                  staffRoute: provider.selectedRouteNoForReport,
                                );
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              side: const BorderSide(color: Colors.red),
                            ),
                            child: const Text("Remove", style: TextStyle(color: Colors.red)),
                          ),

                        ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () async {
                                  // Re-parse controllers in case user was typing and hit submit
                                  fromDate = _parseDateString(fromDateController.text);
                                  toDate = _parseDateString(toDateController.text);

                                  if (fromDate != null && toDate != null) {
                                    if (toDate!.isBefore(fromDate!)) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("To Date cannot be before From Date"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    setState(() => isLoading = true);

                                    provider.setVacationFromDate(fromDate!);
                                    provider.setVacationToDate(toDate!);

                                    bool success = await provider.markStaffVacation(
                                      staffId,
                                      context: context,
                                    );

                                    setState(() => isLoading = false);

                                    if (success) {
                                      provider.fetchStaffDetails(
                                        regionId: provider.selectedRegionId,
                                        staffRole: provider.selectedStaffRole,
                                        status: provider.selectedStatuss,
                                        staffRoute: provider.selectedRouteNoForReport,
                                      );
                                      Navigator.pop(context);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text("Vacation saved successfully"),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    }
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Please select or enter both valid dates (DD/MM/YYYY)"),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2C3F91),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                )
                              : const Text("Submit", style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      );
    },
  );
}

