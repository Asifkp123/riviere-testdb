import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/report_section_widgets.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import '../../widgets/custom_dropdown_widget.dart';

import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class AddBuildingScreen extends StatefulWidget {
  const AddBuildingScreen({super.key});

  @override
  State<AddBuildingScreen> createState() => _AddBuildingScreenState();
}

class _AddBuildingScreenState extends State<AddBuildingScreen> {
  AdminFilterModel? appliedFilters;

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(AdminProvider values) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (values.selectedRegions.isNotEmpty && values.selectedRegions != 'All') ||
        (values.selectedBuildRoute.isNotEmpty &&
            values.selectedBuildRoute != 'Route') ||
        (values.selectedBuildLocation.isNotEmpty &&
            values.selectedBuildLocation != 'Location');
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(AdminProvider values) {
    setState(() {
      appliedFilters = null;
    });
    values.resetBuildingSelection();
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

    List<String> getLocationsForRegion(String? region) {
      if (region == null || region == 'All' || region.isEmpty) {
        final locs = values.locationsList
            .map((e) => e.locationName)
            .where((l) => l.trim().isNotEmpty)
            .toSet()
            .toList();
        locs.sort();
        return ['All', ...locs];
      } else {
        final locs = values.locationsList
            .where((e) => e.regionName == region)
            .map((e) => e.locationName)
            .where((l) => l.trim().isNotEmpty)
            .toSet()
            .toList();
        locs.sort();
        return ['All', ...locs];
      }
    }

    final initialLocations = getLocationsForRegion(
      values.selectedRegions.isEmpty ? 'All' : values.selectedRegions,
    );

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
          showLocation: true,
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
          locations: initialLocations,
          onGetRoutesByRegion: (region) {
            return [
              'All',
              ...values.getRouteNumbers(context, region ?? 'All'),
            ];
          },
          onGetLocationsByRegion: (region) {
            return getLocationsForRegion(region);
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            values.updateBuildingregion(sel);
            if (sel != 'All') {
              values.getLocationByRegionAdmin(context, sel);
            }
          },
          onRouteChange: (route) async {
            final sel = (route == null || route == 'All') ? '' : route;
            values.setSelectedBuildRoutes(sel);
          },
          onLocationChanged: (loc) async {
            final sel = (loc == null || loc == 'All') ? '' : loc;
            values.setSelectedBuildLocation(sel);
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
      final selectedLoc = (result.location != null && result.location != 'All')
          ? result.location!
          : '';

      values.updateBuildingregion(selectedReg);
      values.setSelectedBuildRoutes(selectedRoute);
      values.setSelectedBuildLocation(selectedLoc);

      values.searchBuilding();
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
                          text: "Buildings",
                          fontweight: FontWeight.w600,
                          fontSize: 20,
                        ),
                        const Spacer(),
                        CustomSearchFieldForReports(
                          controller: values.searchBuildingNameController,
                          width: 250,
                          hintText: 'Search Building Name',
                          onChanged: (_) {
                            values.searchBuildingsLocally();
                          },
                          onSubmitted: (_) {
                            values.searchBuildingNew();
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
                            values.searchBuildingNew();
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
                            isLoading: values.isDownloadingBuildingExcel,
                            onTap: () => values.downloadBuildingsExcel(context),
                          ),
                        ),
                        if (values.canAdd('buildings')) ...[
                          const SizedBox(width: 10),
                          PrimaryButton_Widget(
                            text: 'Add Building',
                            fontSize: 14,
                            fontweight: wt500,
                            height: 40,
                            onPressed: () {
                              callNext(
                                CreateBuildingScreen(
                                  from: '',
                                  regionId: '',
                                  regionName: '',
                                  routeName: '',
                                ),
                                context,
                              );
                              values.clearBuildingValues();
                              values.clearBuildingScreen();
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
                  child:
                    Consumer<AdminProvider>(builder: (context1, value1, child) {
                  bool hasbuildings = value1.selectedBuildRoute.isEmpty ||
                      value1.filteredBuildingDetailsList.any((build) =>
                          build.route == value1.selectedBuildRoute &&
                          (value1.selectedRegions
                                  .contains(build.buldingRegion) ||
                              value1.selectedRegions.contains("All")));
                  if (value1.listBuildingDetailsLoader) {
                    return const Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Center(
                        child:
                            CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                      ),
                    );
                  }
                  if (!hasbuildings && value1.selectedBuildRoute.isNotEmpty) {
                    // Show no locations message in a container that looks like a list item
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
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: 'No buildings found!',
                                    fontSize: 16,
                                    fontweight: wt500,
                                    textAlign: TextAlign.center,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(
                                    text:
                                        'No buildins available for the selected route and region.',
                                    fontSize: 14,
                                    fontweight: wt400,
                                    textAlign: TextAlign.center,
                                    color: grey9B9B,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return NotificationListener<ScrollNotification>(

                    onNotification: (scrollInfo) {
                      final hasSearch = value1.searchBuildingNameController.text.trim().isNotEmpty ||
                          value1.searchBuildingNumberController.text.trim().isNotEmpty;
                      if (!hasSearch &&
                          scrollInfo.metrics.pixels >=
                              scrollInfo.metrics.maxScrollExtent - 200 &&
                          !value1.isFetchingMoreBuildings &&
                          value1.hasMoreBuildings) {
                        value1.searchBuildingNew(isLoadMore: true);
                      }
                      return false;
                    },
                    child: value1.filteredBuildingDetailsList.isNotEmpty
                        ? ListView.separated(
                      shrinkWrap: true,
                      itemCount: value1.filteredBuildingDetailsList.length +
                          (value1.isFetchingMoreBuildings ? 1 : 0),
                      itemBuilder: (context, index) {

                        if (index >= value1.filteredBuildingDetailsList.length) {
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
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                'assets/web/adminImages/region.png',
                                                scale: 4,
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: 'Region',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Text_Widget(
                                            text: value1
                                                .filteredBuildingDetailsList[index]
                                                .buldingRegion,
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/web/adminImages/buildingnumber.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: '  Building Number',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                text: value1
                                                    .filteredBuildingDetailsList[index]
                                                    .buildingNumber,
                                                fontSize: 16,
                                                fontweight: wt500,
                                              ),
                                              const Spacer(),
                                              if (value1.canEdit('buildings'))InkWell(
                                                onTap: () async {
                                                  final building = value1
                                                      .filteredBuildingDetailsList[index];

                                                  value1.updateBuildingRegion(
                                                      building.buldingRegion);

                                                  value1.updateBuildingRoute(
                                                      building.route);

                                                  await value1.loadLocationsForRoute(
                                                      building.route);

                                                  value1.updateBuildingLocation(
                                                      building.location);

                                                  value1.buildingNameController.text =
                                                      building.buildingName;
                                                  value1.buildingNumberController.text =
                                                      building.buildingNumber;
                                                  value1.buildingLatitudeController.text =
                                                      building.buildingLatitude
                                                          .toString();
                                                  value1.buildingLongitudeController
                                                      .text =
                                                      building.buildingLongitude
                                                          .toString();
                                                  value1.buildingStreetNameController
                                                      .text =
                                                      building.buildingStreetName;
                                                  value1.updateSection(
                                                      building.section);

                                                  callNext(
                                                      UpdateBuildings(
                                                        buildingId: building.buildingId,
                                                        buildingRegion:
                                                        building.buldingRegion,
                                                      ),
                                                      context);
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 5, vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                    BorderRadius.circular(30),
                                                    border: Border.all(
                                                        color: const Color(0xFF2C3F9D)),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Image.asset(
                                                        "assets/editIcons.png",
                                                        scale: 5,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                'assets/web/adminImages/region.png',
                                                scale: 4,
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: 'Route',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Text_Widget(
                                            text: value1
                                                .filteredBuildingDetailsList[index].route,
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/adminImages/location.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: 'Latitude',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                text: value1
                                                    .filteredBuildingDetailsList[index]
                                                    .buildingLatitude
                                                    .toString(),
                                                fontSize: 16,
                                                fontweight: wt500,
                                              ),
                                              const Spacer(),
                                              if (value1.canDelete('buildings'))InkWell(
                                                onTap: () {
                                                  showDeleteConfirmationDialogForBuilding(
                                                    context,
                                                    sub:
                                                    "Are you sure you want to delete the building?",
                                                    cancelText: "Cancel",
                                                    okText: "Delete",
                                                    onOkPressed: () {
                                                      if (value1.deleteBuildingsLoader) {
                                                        return;
                                                      }
                                                      final building = value1
                                                          .filteredBuildingDetailsList[
                                                      index];
                                                      value1.deletedBuildings(
                                                          building.buildingId, context);
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 5, vertical: 5),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                    BorderRadius.circular(20),
                                                    border:
                                                    Border.all(color: red04700),
                                                  ),
                                                  child: const Row(
                                                    children: [
                                                      Icon(
                                                        Icons.delete_outline_outlined,
                                                        color: Colors.red,
                                                        size: 20,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/adminImages/building.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: ' Location',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Text_Widget(
                                            text: value1
                                                .filteredBuildingDetailsList[index]
                                                .location,
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/adminImages/location.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: 'Longitude',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                text: value1
                                                    .filteredBuildingDetailsList[index]
                                                    .buildingLongitude
                                                    .toString(),
                                                fontSize: 16,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/adminImages/building.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: ' Building Name',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Text_Widget(
                                            text: value1
                                                .filteredBuildingDetailsList[index]
                                                .buildingName,
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/web/adminImages/address.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: 'Street Name',
                                                    fontSize: 16,
                                                    fontweight: wt400,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Text_Widget(
                                            text: value1
                                                .filteredBuildingDetailsList[index]
                                                .buildingStreetName,
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                  'assets/adminImages/building.png',
                                                  scale: 4),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: ' Building Section',
                                                fontSize: 16,
                                                fontweight: wt400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Text_Widget(
                                            text: value1
                                                .filteredBuildingDetailsList[index]
                                                .section,
                                            fontSize: 16,
                                            fontweight: wt500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Expanded(child: SizedBox()),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => sizedBoxHT10,
                    )
                        : const Center(
                      child: Text(
                        "No buildings found",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 23,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ));
    });
  }
}

// Add buildings
class CreateBuildingScreen extends StatelessWidget {
  String from, regionId, regionName, routeName;
  CreateBuildingScreen(
      {required this.from,
      required this.regionId,
      required this.regionName,
      required this.routeName,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context2, addBuilding, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            width: 781,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Shadow color
                  spreadRadius: 2, // Spread radius
                  blurRadius: 5, // Blur radius
                  offset:
                      const Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title: 'Add Building',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Row(
                  children: [
                    from == "routescreen"
                        ? const SizedBox()
                        : Expanded(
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
                                      ),
                                      const Text(
                                        ' *',
                                        style: TextStyle(color: Colors.red),
                                      )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    decoration: BoxDecoration(
                                        color: greyEBEB,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    height: 50,
                                    width: 400,
                                    child: Consumer<AdminProvider>(
                                      builder:
                                          (context, categoryProvider, child) {
                                        return DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            value: categoryProvider
                                                    .selectedBuildingRegion
                                                    .isNotEmpty
                                                ? categoryProvider
                                                    .selectedBuildingRegion
                                                : null,
                                            hint: const Text("Select Region"),
                                            items: categoryProvider
                                                .regionModelList
                                                .map((region) {
                                              return DropdownMenuItem<String>(
                                                value: region.regionName,
                                                child: Text(region.regionName,
                                                    style: const TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black)),
                                              );
                                            }).toList(),
                                            onChanged: (value) {
                                              categoryProvider
                                                  .updateBuildingRegion(
                                                value!,
                                              );
                                            },
                                            icon: const Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: Colors.black),
                                          ),
                                        );
                                      },
                                    )),
                              ],
                            ),
                          ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Number',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: addBuilding.buildingNumberController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Number',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                from == "routescreen"
                    ? Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Latitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLatitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Latitude',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Longitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLongitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Longitude',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Route',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      const Text(
                                        ' *',
                                        style: TextStyle(color: Colors.red),
                                      )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  height: 50,
                                  width: 400,
                                  child: Consumer<AdminProvider>(
                                    builder:
                                        (context, categoryProvider, child) {
                                      // Get filtered routes for the selected region
                                      List<String> filteredRoutes =
                                          categoryProvider
                                                  .selectedBuildingRegion
                                                  .isNotEmpty
                                              ? categoryProvider
                                                  .getRoutesByRegion(
                                                      context,
                                                      categoryProvider
                                                          .selectedBuildingRegion)
                                              : [];

                                      return DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: categoryProvider
                                                      .selectedBuildingRoute
                                                      .isNotEmpty &&
                                                  filteredRoutes.contains(
                                                      categoryProvider
                                                          .selectedBuildingRoute)
                                              ? categoryProvider
                                                  .selectedBuildingRoute
                                              : null,
                                          hint: const Text("Select Route"),
                                          items: filteredRoutes.isEmpty
                                              ? [
                                                  const DropdownMenuItem<
                                                      String>(
                                                    value: null,
                                                    enabled: false,
                                                    // Disable interaction with this item
                                                    child: Text(
                                                      "No Route Found",
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              Colors.black54),
                                                    ),
                                                  ),
                                                ]
                                              : filteredRoutes.map((route) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: route,
                                                    child: Text(
                                                      route,
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black),
                                                    ),
                                                  );
                                                }).toList(),
                                          onChanged: (value) {
                                            if (!filteredRoutes.isEmpty &&
                                                value != null) {
                                              print("Selected route: $value");
                                              categoryProvider
                                                  .updateBuildingRoute(value);
                                            }
                                            // Do nothing if filteredRoutes is empty or value is null
                                          },
                                          icon: const Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Latitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLatitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Latitude',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                sizedBoxHT10,
                from == "routescreen"
                    ? const SizedBox()
                    : Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Location',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      const Text(
                                        ' *',
                                        style: TextStyle(color: Colors.red),
                                      )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                // Location Dropdown
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  height: 50,
                                  width: 400,
                                  child: Consumer<AdminProvider>(
                                    builder:
                                        (context, categoryProvider, child) {
                                      // Get filtered locations for the selected route
                                      // List<String> filteredLocations =
                                      //     categoryProvider
                                      //             .selectedBuildingRoute.isNotEmpty
                                      //         ? categoryProvider.getLocationByRoute(
                                      //             context,
                                      //             categoryProvider
                                      //                 .selectedBuildingRoute)
                                      //         : [];

                                      List<String> filteredLocations =
                                          categoryProvider.selectedBuildingRoute
                                                  .isNotEmpty
                                              ? categoryProvider
                                                  .getLocationByRoute(
                                                      context,
                                                      categoryProvider
                                                          .selectedBuildingRoute,
                                              categoryProvider.selectedBuildingRegion)
                                                  .toSet()
                                                  .toList()
                                              : [];

                                      // Reset the selected location if the route changes and the current location isn't in the new list
                                      if (categoryProvider.selectedBuildingRoute.isNotEmpty &&
                                          categoryProvider
                                              .selectedBuildingLocation
                                              .isNotEmpty &&
                                          !filteredLocations.contains(
                                              categoryProvider
                                                  .selectedBuildingLocation)) {
                                        Future.microtask(() => categoryProvider
                                            .updateBuildingLocation(''));
                                      }

                                      return DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: categoryProvider
                                                      .selectedBuildingLocation
                                                      .isNotEmpty &&
                                                  filteredLocations.contains(
                                                      categoryProvider
                                                          .selectedBuildingLocation)
                                              ? categoryProvider
                                                  .selectedBuildingLocation
                                              : null,
                                          hint: const Text("Select Location"),
                                          // "Select Location" in Malayalam
                                          items: filteredLocations.isEmpty
                                              ? [
                                                  const DropdownMenuItem<
                                                      String>(
                                                    value: null,
                                                    enabled: false,
                                                    // Disable interaction with this item
                                                    child: Text(
                                                      "No Location Found",
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              Colors.black54),
                                                    ),
                                                  ),
                                                ]
                                              : filteredLocations
                                                  .map((location) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: location,
                                                    child: Text(
                                                      location,
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.black),
                                                    ),
                                                  );
                                                }).toList(),
                                          onChanged: (value) {
                                            if (!filteredLocations.isEmpty &&
                                                value != null) {
                                              print(
                                                  "Selected location: $value");
                                              categoryProvider
                                                  .updateBuildingLocation(
                                                      value);
                                            }
                                            // Do nothing if filteredLocations is empty or value is null
                                          },
                                          icon: const Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT15,
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                        text: '   Longitude',
                                        fontSize: 12,
                                        fontweight: wt400,
                                      ),
                                      // Text(
                                      //   ' *',
                                      //   style: TextStyle(color: Colors.red),
                                      // )
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    controller:
                                        addBuilding.buildingLongitudeController,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      hintText: 'Enter Longitude',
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: addBuilding.buildingNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Street Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller:
                                  addBuilding.buildingStreetNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Street Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                //section dropdown
                // from == "routescreen"
                //     ? const SizedBox()
                //     :
                Consumer<AdminProvider>(
                  builder: (context, staffValue, child) {
                    final sectionList = [...staffValue.sectionOptions];
                    if (staffValue.selectedSection.isNotEmpty &&
                        !sectionList.contains(staffValue.selectedSection)) {
                      sectionList.add(staffValue.selectedSection);
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Building Section',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 1),
                        Container(
                          height: 59,
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 3, vertical: 8),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: staffValue.selectedSection.isNotEmpty
                                  ? staffValue.selectedSection
                                  : null,
                              hint: const Text(
                                "Select Section",
                                style: TextStyle(color: Colors.black),
                              ),
                              items: sectionList.map((section) {
                                return DropdownMenuItem<String>(
                                  value: section,
                                  child: Text(
                                    section,
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.black),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                staffValue.updateSection(value!);
                              },
                              icon: const Icon(
                                Icons.keyboard_arrow_down_outlined,
                                color: Colors.black,
                              ),
                              isExpanded: true,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                sizedBoxHT20,
                from == "routescreen"
                    ? Row(
                        children: [
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Add',
                              onPressed: () {
                                if (addBuilding
                                        .buildingNameController.text.isEmpty ||
                                    addBuilding.buildingNumberController.text
                                        .isEmpty ||
                                    addBuilding.buildingStreetNameController
                                        .text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please fill all fields'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } else {
                                  addBuilding.addBuildingsFromRoute(
                                      regionId, regionName, routeName);
                                  addBuilding.clearBuildingValues();
                                  back(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Building successfully added'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                }
                              },
                            ),
                          )
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Add',
                              onPressed: () {
                                if (addBuilding.addBuildingLoader) {
                                  return;
                                }
                                if (addBuilding
                                        .buildingNameController.text.isEmpty ||
                                    addBuilding.buildingNumberController.text
                                        .isEmpty ||
                                    addBuilding
                                        .selectedBuildingRegion.isEmpty ||
                                    addBuilding.selectedBuildingRoute.isEmpty ||
                                    addBuilding
                                        .selectedBuildingLocation.isEmpty ||
                                    // addBuilding
                                    //     .buildingLatitudeController.text.isEmpty ||
                                    // addBuilding
                                    //     .buildingLongitudeController.text.isEmpty ||
                                    addBuilding.buildingStreetNameController
                                        .text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please fill all fields'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } else {
                                  addBuilding.addBuildings(context);
                                }
                              },
                              child: addBuilding.addBuildingLoader
                                  ? const SizedBox(
                                      width: 25,
                                      height: 25,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                                    )
                                  : null,
                            ),
                          )
                        ],
                      )
              ],
            ),
          ),
        ),
      );
    });
  }
}

// Update Buildings
class UpdateBuildings extends StatelessWidget {
  final String buildingId;
  final String buildingRegion;

  UpdateBuildings({
    super.key,
    required this.buildingId,
    required this.buildingRegion,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context1, building, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Center(
          child: Container(
            width: 781,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // Shadow color
                  spreadRadius: 2, // Spread radius
                  blurRadius: 5, // Blur radius
                  offset:
                      const Offset(0, 1), // Changes the position of the shadow
                ),
              ],
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Appbar_Widget(
                  title: 'Edit Building',
                  fontSize: 22,
                  fontWeight: wt600,
                ),
                sizedBoxHT5,
                Row(
                  children: [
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
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(10)),
                            height: 50,
                            width: 400,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingRegion.isNotEmpty
                                        ? categoryProvider
                                            .selectedBuildingRegion
                                        : null,
                                    items: categoryProvider.regionModelList
                                        .map((region) {
                                      return DropdownMenuItem<String>(
                                        value: region.regionName,
                                        child: Text(region.regionName),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingRegion(value);
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Route',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(10)),
                            height: 50,
                            width: 400,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                // Get filtered routes for the selected region
                                List<String> filteredRoutes = categoryProvider
                                        .selectedBuildingRegion.isNotEmpty
                                    ? categoryProvider.getRoutesByRegion(
                                        context,
                                        categoryProvider.selectedBuildingRegion)
                                    : [];

                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingRoute.isNotEmpty
                                        ? categoryProvider.selectedBuildingRoute
                                        : null,
                                    items: categoryProvider
                                        .getRoutesByRegion(
                                      context,
                                      categoryProvider.selectedBuildingRegion,
                                    )
                                        .map((route) {
                                      return DropdownMenuItem<String>(
                                        value: route,
                                        child: Text(route),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingRoute(value);
                                      }
                                    },
                                  ),
                                );
                              },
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Location',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          // Location Dropdown
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                color: greyEBEB,
                                borderRadius: BorderRadius.circular(10)),
                            height: 50,
                            width: 400,
                            child: Consumer<AdminProvider>(
                              builder: (context, categoryProvider, child) {
                                // Get filtered locations for the selected route
                                List<String> filteredLocations =
                                    categoryProvider
                                            .selectedBuildingRoute.isNotEmpty
                                        ? categoryProvider.getLocationByRoute(
                                            context,
                                            categoryProvider
                                                .selectedBuildingRoute,
                                    categoryProvider.selectedBuildingRegion)
                                        : [];

                                // Reset the selected location if the route changes and the current location isn't in the new list
                                if (categoryProvider
                                        .selectedBuildingRoute.isNotEmpty &&
                                    categoryProvider
                                        .selectedBuildingLocation.isNotEmpty &&
                                    !filteredLocations.contains(categoryProvider
                                        .selectedBuildingLocation)) {
                                  // Use Future.microtask to avoid rebuilding during build
                                  Future.microtask(() => categoryProvider
                                      .updateBuildingLocation(''));
                                }

                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: categoryProvider
                                            .selectedBuildingLocation.isNotEmpty
                                        ? categoryProvider
                                            .selectedBuildingLocation
                                        : null,
                                    items: categoryProvider
                                        .getLocationByRoute(
                                      context,
                                      categoryProvider.selectedBuildingRoute,
                                        categoryProvider.selectedBuildingRegion
                                    )
                                        .map((location) {
                                      return DropdownMenuItem<String>(
                                        value: location,
                                        child: Text(location),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        categoryProvider
                                            .updateBuildingLocation(value);
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Latitude',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                // Text(
                                //   ' *',
                                //   style: TextStyle(color: Colors.red),
                                // )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              controller: building.buildingLatitudeController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Latitude',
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Longitude',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                // Text(
                                //   ' *',
                                //   style: TextStyle(color: Colors.red),
                                // )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              controller: building.buildingLongitudeController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Longitude',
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
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Building Number',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingNumberController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Building Number',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Text_Widget(
                                  text: '   Street Name',
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const Text(
                                  ' *',
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            ),
                          ),
                          sizedBoxHT5,
                          Container(
                            child: TextField(
                              controller: building.buildingStreetNameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: greyEBEB,
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(8)),
                                hintText: 'Enter Street Name',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Consumer<AdminProvider>(
                  builder: (context, staffValue, child) {
                    final sectionList = [...staffValue.sectionOptions];
                    if (staffValue.selectedSection.isNotEmpty &&
                        !sectionList.contains(staffValue.selectedSection)) {
                      sectionList.add(staffValue.selectedSection);
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Building Section',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 1),
                        Container(
                          height: 59,
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 3, vertical: 8),
                          decoration: BoxDecoration(
                            color: greyEBEB,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: staffValue.selectedSection.isNotEmpty
                                  ? staffValue.selectedSection
                                  : null,
                              hint: const Text(
                                "Select Section",
                                style: TextStyle(color: Colors.black),
                              ),
                              items: sectionList.map((section) {
                                return DropdownMenuItem<String>(
                                  value: section,
                                  child: Text(
                                    section,
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.black),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                staffValue.updateSection(value!);
                              },
                              icon: const Icon(
                                Icons.keyboard_arrow_down_outlined,
                                color: Colors.black,
                              ),
                              isExpanded: true,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Update',
                        onPressed: () async {
                          if (building.addBuildingLoader) {
                            return;
                          }
                          if (building.buildingNameController.text.isEmpty ||
                              building.buildingNumberController.text.isEmpty ||
                              // building
                              //     .buildingLatitudeController.text.isEmpty ||
                              // building
                              //     .buildingLongitudeController.text.isEmpty ||
                              // // building
                              //     .buildingStreetNameController.text.isEmpty ||
                              building.selectedBuildingRegion.isEmpty ||
                              building.selectedBuildingRoute.isEmpty ||
                              building.selectedBuildingLocation.isEmpty ||
                              building
                                  .buildingStreetNameController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("All fields are required!",
                                    style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } else {
                            await building.editBuilding(buildingId);
                            back(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Building successfully updated'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        child: building.addBuildingLoader
                            ? const SizedBox(
                                width: 25,
                                height: 25,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                            : null,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
