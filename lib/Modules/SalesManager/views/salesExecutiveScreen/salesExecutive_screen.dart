import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/inactive_screen_for_executive.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sale_executive_screen_info.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/vacation_screen_for_executive.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/customtabbar_salesexecutive.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../Customers/widgets/searchWidgetWithAutoComplete.dart';
import 'active_screen_for_executive.dart';

class SalesManagerSalesExecutiveScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedregion;

  const SalesManagerSalesExecutiveScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedregion,
  });

  @override
  State<SalesManagerSalesExecutiveScreen> createState() =>
      _SalesManagerSalesExecutiveScreenState();
}

class _SalesManagerSalesExecutiveScreenState
    extends State<SalesManagerSalesExecutiveScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch ALL sales executives (no pagination) so the search bar can find any record
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final admin =
          Provider.of<SalesManagerMainProvider>(context, listen: false);
      admin.fetchAllStaffForSearch(widget.addedregion, "Sales Executive");
      admin.getActiveAndVacationCount(widget.addedregion, "Sales Executive");
    });
  }

  @override
  Widget build(BuildContext context) {
    final mprovider = Provider.of<MainProvider>(context);
    final selectedCategory = mprovider.selectedCategoryExecutive;

    return Consumer<SalesManagerMainProvider>(
      builder: (context1, admin, child) {
        final filteredSearchList = admin.allSalesExecutivesForSearch.where((s) {
          if (selectedCategory.trim().toLowerCase() == "inactive" ||
              selectedCategory.trim().toLowerCase() == "inactive staff") {
            return s.isDeactivated;
          } else if (selectedCategory.trim().toLowerCase() == "vacation") {
            return !s.isDeactivated && s.vacationCustomer == 'On Vacation';
          } else {
            return !s.isDeactivated && s.vacationCustomer != 'On Vacation';
          }
        }).toList();

        return Scaffold(
          backgroundColor: whiteF4F4,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomtabbarSalesexecutive(
                    categories: const ["Active", "Vacation", "Inactive"],
                    onCategorySelected: (category) {
                      mprovider.setSelectedCategoryExecutive(category);
                      admin.clearSalesExecutiveSearch(category);
                      if ((category.trim().toLowerCase() == "inactive" ||
                              category.trim().toLowerCase() == "inactive staff") &&
                          admin.salesExecutiveListInactive.isEmpty) {
                        admin.getAllStaffInactive(
                            widget.addedregion, "Sales Executive");
                      }
                    },
                  ),
                  sizedBoxHT15,
                  SalesExecutiveSearchBarForSalesManagerSalesExecutives(
                    customersListSalesExecutive: filteredSearchList,
                    label: "Search Name ,EMP ID",
                    textColor: grey9B9B,
                    onChanged: (query) {
                      admin.searchSalesExecutiveForSM(query, selectedCategory);
                    },
                    onCustomerSelected: (salseExicutive) {
                      admin.getPhoneOrdersCount(widget.addedById);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SaleExecutiveScreenInfo(
                            vacationStatus: salseExicutive.vacationCustomer,
                            userId: widget.addedById,
                            staffEMPID: salseExicutive.staffEmployeeId,
                            staffEID: salseExicutive.staffEmiratesId,
                            staffPhoneNumber: salseExicutive.staffPhoneNumber,
                            staffImage: salseExicutive.settingsimage,
                            staffName: salseExicutive.staffName,
                            staffRoutes: salseExicutive.staffRoute.join(","),
                            staffId: salseExicutive.staffId,
                            status: salseExicutive.staffPhoneNumber.isNotEmpty
                                ? salseExicutive.staffPhoneNumber
                                : salseExicutive.staffId,
                            staffLatitude: salseExicutive.stafflatitude,
                            staffLongitude: salseExicutive.stafflongitude,
                            staffRegion: salseExicutive.staffRegion,
                            staffRegionId: salseExicutive.staffRegionId,
                          ),
                        ),
                      );
                    },
                  ),
                  sizedBoxHT15,
                  _getContentForSelectedCategory(
                    selectedCategory,
                    context,
                    widget.addedById,
                    widget.addedByName,
                    widget.addedByPhone,
                    widget.addedregion,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _getContentForSelectedCategory(
    String category,
    BuildContext context,
    String addedId,
    String addedName,
    String addedPhone,
    String addedRegion,
  ) {
    switch (category.trim()) {
      case "Active":
        return activeExecutive(
            context, addedId, addedName, addedPhone, addedRegion);
      case "Vacation":
        return VacationExecutive(
            context, addedId, addedName, addedPhone, addedRegion);
      case "Inactive":
      case "Inactive Staff":
        return inactiveExecutive(
            context, addedId, addedName, addedPhone, addedRegion);
      default:
        return activeExecutive(
            context, addedId, addedName, addedPhone, addedRegion);
    }
  }
}
