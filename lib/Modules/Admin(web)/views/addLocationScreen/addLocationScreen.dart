import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../controllers/pagination_provider.dart';
import '../../widgets/custom_dropdown_widget.dart';
import 'location_widgets.dart';

import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class AddLocationScreen extends StatefulWidget {
  final String addedBy;
  const AddLocationScreen({super.key, required this.addedBy});

  @override
  State<AddLocationScreen> createState() => _AddLocationScreenState();
}

class _AddLocationScreenState extends State<AddLocationScreen> {
  AdminFilterModel? appliedFilters;

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(AdminProvider values) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (values.selectedRegions.isNotEmpty && values.selectedRegions != 'All') ||
        (values.selectedBuildRoute.isNotEmpty &&
            values.selectedBuildRoute != 'Route') ||
        values.selectedRoute.isNotEmpty;
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(AdminProvider values) {
    setState(() {
      appliedFilters = null;
    });
    values.resetSelection();
    values.fetchInitialLocations(region: '', route: '');
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider values,
  ) async {
    final regionNames = values.regionModelList
        .map((e) => e.regionName ?? '')
        .where((n) => n.trim().isNotEmpty)
        .toList();
    final regions = ['All', ...regionNames];

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters,
          showDate: false,
          showRegion: true,
          showRoute: true,
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showStatus: false,
          showProduct: false,
          showStaffType: false,
          showStaff: false,
          showServiceDay: false,
          showFoc: false,
          showMFoc: false,
          showPetBottle: false,
          showPrice: false,
          showDsrBottles: false,
          regions: regions,
          routes: [
            'All',
            ...values.getRouteNumbers(
              context,
              values.selectedRegions.isEmpty ? 'All' : values.selectedRegions,
            ),
          ],
          onGetRoutesByRegion: (region) {
            return [
              'All',
              ...values.getRouteNumbers(context, region ?? 'All'),
            ];
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            values.setSelectedRegionReport(sel);
          },
          onRouteChange: (route) async {
            final sel = (route == null || route == 'All') ? '' : route;
            values.setSelectedLocRoute(sel);
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final selectedReg = (result.region != null && result.region != 'All')
          ? result.region!
          : 'All';
      final selectedRoute = (result.route != null && result.route != 'All')
          ? result.route!
          : '';

      values.setSelectedRegionReport(selectedReg);
      values.setSelectedLocRoute(selectedRoute);
      values.selectedBuildRoute = selectedRoute;

      values.fetchInitialLocations(
        region: selectedReg == 'All' ? '' : selectedReg,
        route: selectedRoute,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context1, values, child) {
      return Scaffold(
        body: Container(
          color: whiteFFFF,
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: cl000000.withOpacity(0.06),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: "Locations",
                          fontweight: FontWeight.w600,
                          fontSize: 20,
                        ),
                        const Spacer(),
                        CustomSearchFieldForReports(
                          controller: values.locationSearchController,
                          width: 250,
                          hintText: 'Search Location',
                          onChanged: (_) {
                            values.searchLocations();
                          },
                          onSubmitted: (_) {
                            values.searchLocations();
                          },
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () => _openFilterDialog(context, values),
                          hasActiveFilters: _hasActiveFilters(values),
                        ),
                        const SizedBox(width: 10),
                        ReportSearchButton(
                          onTap: () {
                            values.searchLocations();
                          },
                        ),
                        const SizedBox(width: 10),
                        ReportActionButton(
                          icon: Icons.refresh,
                          tooltip: 'Refresh',
                          onTap: () => _onRefresh(values),
                        ),
                        const SizedBox(width: 10),
                        Tooltip(
                          message: 'Download Excel',
                          child: ExcelDownloadButton(
                            isLoading: values.isDownloadingLocationExcel,
                            onTap: () => values.downloadLocationsExcel(context),
                          ),
                        ),
                        if (values.canAdd('location')) ...[
                          const SizedBox(width: 10),
                          PrimaryButton_Widget(
                            text: 'Add Location',
                            fontSize: 14,
                            fontweight: wt500,
                            height: 40,
                            onPressed: () {
                              values.clearLocationsForAdmin();
                              callNext(
                                CreateLocationScreen(
                                  from: 'NEW',
                                  oldId: '',
                                  addedBy: widget.addedBy,
                                ),
                                context,
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                    AdminAppliedFiltersWidget(appliedFilters: appliedFilters),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Consumer<AdminProvider>(
                    builder: (context1, value1, child) {
                      // ✅ Show loader when data is loading
                      if (value1.isLoadingLocations) {
                        return const Center(
                          child: SizedBox(
                            height: 30,
                            width: 30,
                            child: CircularProgressIndicator(
                              color: blueDBF3FF,
                            ),
                          ),
                        );
                      }

                      // ✅ Show "no locations" message
                      if (value1.filterLocationsList.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 2,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: 'No locations found!',
                                fontSize: 16,
                                fontweight: wt500,
                                textAlign: TextAlign.center,
                                color: grey5454,
                              ),
                              SizedBox(height: 5),
                              Text_Widget(
                                text:
                                    'No locations available for the selected route and region.',
                                fontSize: 14,
                                fontweight: wt400,
                                textAlign: TextAlign.center,
                                color: grey9B9B,
                              ),
                            ],
                          ),
                        ),
                      );
                    }


                    return NotificationListener<ScrollNotification>(
                      onNotification: (scrollInfo) {
                        if (scrollInfo.metrics.pixels >=
                            scrollInfo.metrics.maxScrollExtent - 200 &&
                            !value1.isFetchingMoreLocations &&
                            value1.hasMoreLocations) {
                          value1.fetchInitialLocations(
                            region: value1.selectedRegions,
                            route: value1.selectedBuildRoute,
                            isLoadMore: true,
                          );
                        }
                        return false;
                      },
                      child: ListView.separated(
                        itemCount: value1.filterLocationsList.length +
                            (value1.isFetchingMoreLocations ? 1 : 0),
                        shrinkWrap: true,
                        itemBuilder: (context3, index) {
                          if (index >= value1.filterLocationsList.length) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(
                                child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                              ),
                            );
                          }

                          var loc = value1.filterLocationsList[index];
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 2,
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Image.asset('assets/adminImages/building.png', scale: 4),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: ' Location',
                                            fontSize: 16,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: loc.locationName,
                                            fontSize: 16,
                                            fontweight: wt500,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Row(
                                        children: [
                                          Image.asset('assets/web/adminImages/region.png', scale: 4),
                                          sizedBoxWT10,
                                          const Text_Widget(
                                            text: 'Region',
                                            fontSize: 16,
                                            fontweight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                          sizedBoxWT10,
                                          Text_Widget(
                                            text: loc.regionName,
                                            fontSize: 16,
                                            fontweight: wt500,
                                            color: black1111,
                                          ),
                                          const Spacer(),
                                          if (value1.canEdit('location'))InkWell(
                                            onTap: () {
                                              value1.isLoadingAddLocation = false;
                                              value1.editLocationForAdmin(
                                                  loc.locationId.replaceFirst("L", ""));
                                              print("${loc.locationId}ertyui");
                                              callNext(
                                                CreateLocationScreen(
                                                  from: "EDIT",
                                                  oldId: loc.locationId,
                                                  addedBy: widget.addedBy,
                                                ),
                                                context,
                                              );
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(30),
                                                border:
                                                Border.all(color: const Color(0xFF2C3F9D)),
                                              ),
                                              child: Image.asset(
                                                "assets/editIcons.png",
                                                scale: 5,
                                              ),
                                            ),
                                          ),if (value1.canEdit('location') &&
                                            value1.canDelete('location'))
                                          const SizedBox(width: 10),
                                          if (value1.canDelete('location'))InkWell(
                                            onTap: () {
                                              showDeleteConfirmationDialog(
                                                context,
                                                loc.locationId.replaceFirst("L", ""),
                                                "deleteLocation",
                                                widget.addedBy,
                                              );
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(20),
                                                border: Border.all(color: red04700),
                                              ),
                                              child: const Icon(
                                                Icons.delete_outline_outlined,
                                                color: Colors.red,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Image.asset('assets/adminImages/building.png', scale: 4),
                                    sizedBoxWT10,
                                    Text_Widget(
                                      text: ' Route',
                                      fontSize: 16,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    sizedBoxWT10,
                                    Text_Widget(
                                      text: loc.routeNo,
                                      fontSize: 16,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) => sizedBoxHT10,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  });
}
}

Widget _buildPagination(BuildContext context) {
  return Consumer<PaginationProvider>(
    builder: (context, paginationProvider, child) {
      final adminController = Provider.of<AdminProvider>(context);
      final int totalItems = adminController.filteredLocationsModelList.length;
      const int itemsPerPage = 10;
      final int totalPages = (totalItems / itemsPerPage).ceil();
      final int currentPage = paginationProvider.currentPage;

      // if (kDebugMode) {
      //   print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');
      // }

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
                        if (kDebugMode) {
                          print(
                              'Previous button pressed, currentPage: $currentPage');
                        }
                        paginationProvider.previousPage(totalItems: totalItems);
                      }
                    : null,
              ),
              ...List.generate(
                totalPages > 5 ? 5 : totalPages,
                (index) {
                  int startPage = currentPage > 3 ? currentPage - 2 : 1;
                  if (startPage + 4 > totalPages)
                    startPage = (totalPages - 4).clamp(1, totalPages);
                  final pageNumber = startPage + index;
                  return _buildPageButton(
                    text: pageNumber.toString(),
                    isSelected: pageNumber == currentPage,
                    onPressed: () {
                      if (kDebugMode) {
                        print('Selecting page: $pageNumber');
                      }
                      paginationProvider.setPage(pageNumber,
                          totalItems: totalItems);
                    },
                  );
                },
              ),
              _buildPageButton(
                icon: Icons.chevron_right,
                onPressed: currentPage < totalPages
                    ? () {
                        if (kDebugMode) {
                          print(
                              'Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
                        }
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
  // print('Building page button: text=$text, isSelected=$isSelected');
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

// Add location section

class CreateLocationScreen extends StatelessWidget {
  String from, oldId, addedBy;
  CreateLocationScreen(
      {super.key,
      required this.from,
      required this.oldId,
      required this.addedBy});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Consumer2<AdminProvider, PaginationProvider>(
          builder: (context34, adminPro, paginationPro, child) {
        return Center(
          child: Container(
            width: 450,
            height: 420,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title: 'Add Location',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Text_Widget(
                              text: '   Region',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            const Text(
                              ' *',
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      buildLocationRegionDropdown(context, adminPro),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Text_Widget(
                                text: '   Route',
                                color: grey5454,
                                fontSize: 12,
                                fontweight: FontWeight.w400),
                            Text(
                              ' *',
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      buildLocationRouteDropdown(context, adminPro)
                    ],
                  ),
                ),
                sizedBoxHT10,
                Expanded(
                  child: Column(
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            Text_Widget(
                                text: '   Location',
                                color: grey5454,
                                fontSize: 12,
                                fontweight: FontWeight.w400),
                            Text(
                              ' *',
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      ),
                      sizedBoxHT5,
                      TextField(
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: adminPro.locationNameController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: greyEBEB,
                          border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8)),
                          hintText: 'Location Name',
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: adminPro.isLoadingAddLocation
                          ? const Center(
                              child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                      color: blue3F9D)),
                            )
                          : PrimaryButton_Widget(
                              text: 'Save',
                              onPressed: () {
                                if (adminPro.selectedLocRegion.isEmpty ||
                                    adminPro.selectedLocRoute.isEmpty ||
                                    adminPro.locationNameController.text
                                        .trim()
                                        .isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text_Widget(
                                        text: "All fields are required!",
                                        fontSize: 14,
                                        color: whiteFFFF,
                                        fontweight: FontWeight.w400,
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                if (from == "NEW") {
                                  adminPro.addLocationsForAdmin(
                                      context, from, "", addedBy);
                                  // paginationPro.currentPage=1;
                                } else {
                                  adminPro.addLocationsForAdmin(
                                      context, from, oldId, addedBy);
                                }
                              },
                            ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
