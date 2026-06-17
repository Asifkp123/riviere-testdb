import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/cancelledDeliveriesAdvancedSearchProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/cancelDeliveriesModel.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/TaskScreenForSe/cancelledDeliveryDetails_screen.dart';
import 'package:riviere/Modules/Salesman/models/advanceSearchModel.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:intl/intl.dart';

import '../../../../controller/salesExecutiveProvider.dart';

class CancelledDeliveriesAdvancedSearch extends StatefulWidget {
  final String regionId;
  final String region;
  final String route;
  final String status;

  const CancelledDeliveriesAdvancedSearch({
    super.key,
    required this.regionId,
    required this.region,
    required this.route,
    required this.status,
  });

  @override
  State<CancelledDeliveriesAdvancedSearch> createState() =>
      _CancelledDeliveriesAdvancedSearchState();
}

class _CancelledDeliveriesAdvancedSearchState
    extends State<CancelledDeliveriesAdvancedSearch> {
  final ScrollController _scrollController = ScrollController();
  bool showScrollTopButton = false;
  bool isFilterOpen = true;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.offset > 200 && !showScrollTopButton) {
        setState(() => showScrollTopButton = true);
      } else if (_scrollController.offset <= 200 && showScrollTopButton) {
        setState(() => showScrollTopButton = false);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pro = context.read<CancelledDeliveriesAdvancedSearchProvider>();
      pro.clearAdvanceSearchControllers();
      pro.initRouteData(widget.regionId, widget.route);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Timer? _debounce;
  void _debounceSearch() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      final pro = context.read<CancelledDeliveriesAdvancedSearchProvider>();
      pro.fetchCancelledDeliveriesReport(
        regionId: widget.regionId,
        status: widget.status,
      );
    });
  }

  void _onRefresh() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    final pro = context.read<CancelledDeliveriesAdvancedSearchProvider>();
    pro.clearAdvanceSearchControllers();
    pro.initRouteData(widget.regionId, widget.route);
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Advanced Search",
        onBackPressed: () => Navigator.pop(context),
        height: 66,
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            // COLLAPSIBLE FILTERS
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Filters",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() => isFilterOpen = !isFilterOpen);
                          },
                          child: Icon(
                            isFilterOpen
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            size: 28,
                          ),
                        ),
                      ],
                    ),

                    if (isFilterOpen)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: _buildFilterSection(
                          context,
                          width,
                        ),
                      )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // RESULTS LIST
            Expanded(
              child: Consumer<CancelledDeliveriesAdvancedSearchProvider>(
                builder: (context, pro, _) {
                  if (pro.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: blue7BD9),
                    );
                  }

                  if (pro.filterAdvancedSearchList.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/saleExecutive/emptyCustomerLIst.png"),
                        const SizedBox(height: 10),
                        Text_Widget(
                          text: "No Data Found",
                          fontSize: font14,
                          fontweight: wt500,
                        )
                      ],
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                    itemCount: pro.filterAdvancedSearchList.length,
                    itemBuilder: (context, index) {
                      final items = pro.filterAdvancedSearchList[index];
                      return InkWell(
                        onTap: () async {
                          final mainProvider = Provider.of<MainProvider>(context, listen: false);
                          mainProvider.toggleDismiss();
                          
                          // Perform customer average consumption lookup
                          // Since we want details screen to have latest, we trigger provider call
                          final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                          await salesExPro.weeklyAverageConsumption(items.customerId);
                          salesExPro.clearResponseController();
                          
                          callNext(CancelledDeliveryDetailsScreen(customerData: items), context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: clFFFFFF,
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: blueF3FF,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 3),
                                            child: items.customerCategory == 'Residence Customer'
                                                ? const ImageIcon(
                                                    AssetImage('assets/icons/person.png'),
                                                    color: blue3F9D,
                                                    size: 13,
                                                  )
                                                : items.customerCategory == 'Corporate Customer'
                                                    ? const ImageIcon(
                                                        AssetImage('assets/icons/corporate.png'),
                                                        color: blue3F9D,
                                                        size: 13,
                                                      )
                                                    : items.customerCategory == 'Shop'
                                                        ? const ImageIcon(
                                                            AssetImage('assets/icons/shop.png'),
                                                            color: blue3F9D,
                                                            size: 13,
                                                          )
                                                        : const ImageIcon(
                                                            AssetImage('assets/icons/watchman.png'),
                                                            color: blue3F9D,
                                                            size: 13,
                                                          ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                            child: Text_Widget(
                                              text: items.customerCategory,
                                              fontSize: font11,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT8,
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.corporate_fare_outlined,
                                      color: black0000,
                                      size: 24,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8),
                                      child: SizedBox(
                                        width: width / 1.35,
                                        child: Text_Widget(
                                          text: items.buildingName,
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 10.0),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        children: [
                                          Stack(
                                            children: [
                                              Container(
                                                height: 60,
                                                width: width / 5.5,
                                                decoration: const BoxDecoration(
                                                  borderRadius: BorderRadius.only(
                                                    topLeft: Radius.circular(10),
                                                    topRight: Radius.circular(10),
                                                  ),
                                                  color: blue8ED0,
                                                ),
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text_Widget(
                                                      text: items.roomNumber.isNotEmpty
                                                          ? 'Room'
                                                          : 'Floor',
                                                      maxLine: 1,
                                                      textOverflow: TextOverflow.ellipsis,
                                                      fontSize: font14,
                                                      color: whiteFFFF,
                                                      fontweight: wt500,
                                                    ),
                                                    Builder(builder: (_) {
                                                      final displayText = items.roomNumber.isNotEmpty
                                                          ? items.roomNumber.toString()
                                                          : items.floor.toString();
                                                      final shortText = displayText.substring(
                                                          0, displayText.length.clamp(0, 5));
                                                      return Text_Widget(
                                                        text: shortText,
                                                        fontSize: 20,
                                                        fontweight: wt700,
                                                        color: whiteFFFF,
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                              Positioned(
                                                top: -2,
                                                left: 20,
                                                right: 20,
                                                child: ClipRRect(
                                                  borderRadius: const BorderRadius.only(
                                                      bottomLeft: Radius.circular(2),
                                                      bottomRight: Radius.circular(2)),
                                                  child: Container(
                                                    height: 4,
                                                    width: 15,
                                                    decoration: const BoxDecoration(
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Stack(
                                            children: [
                                              Container(
                                                height: 28,
                                                width: width / 5.5,
                                                decoration: const BoxDecoration(
                                                  borderRadius: BorderRadius.only(
                                                    bottomLeft: Radius.circular(10),
                                                    bottomRight: Radius.circular(10),
                                                  ),
                                                  color: blue8ED0,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Image.asset(
                                                      "assets/icons/water_bottle.png",
                                                      scale: 3.5,
                                                    ),
                                                    sizedBoxWT5,
                                                    Text_Widget(
                                                      text: items.dsrBottles.toString(),
                                                      fontSize: font16,
                                                      color: whiteFFFF,
                                                      fontweight: wt600,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Positioned(
                                                bottom: -2,
                                                left: 15,
                                                right: 15,
                                                child: ClipRRect(
                                                  borderRadius: const BorderRadius.only(
                                                      topLeft: Radius.circular(2),
                                                      topRight: Radius.circular(2)),
                                                  child: Container(
                                                    height: 4,
                                                    width: 20,
                                                    decoration: const BoxDecoration(
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(12),
                                                color: const Color.fromARGB(125, 244, 244, 245),
                                              ),
                                              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                      text: items.customerName,
                                                      color: black0000,
                                                      fontweight: wt500,
                                                      fontSize: font13),
                                                  sizedBoxHT5,
                                                  Row(
                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text_Widget(
                                                              text: items.customerPhone,
                                                              fontSize: font13,
                                                              color: grey5A5A,
                                                              textOverflow: TextOverflow.ellipsis,
                                                            ),
                                                            Text_Widget(
                                                              text: items.customerId,
                                                              fontSize: font13,
                                                              color: grey5A5A,
                                                              textOverflow: TextOverflow.ellipsis,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text_Widget(
                                                        text: "${items.customerPrice.toStringAsFixed(1)} AED",
                                                        fontSize: 13.5,
                                                        fontweight: wt600,
                                                        color: blue3F9D,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(height: 13),
                                            FittedBox(
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(12),
                                                      color: const Color.fromARGB(125, 244, 244, 245),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        const Icon(
                                                          Icons.corporate_fare_outlined,
                                                          color: black0000,
                                                          size: 14,
                                                        ),
                                                        const SizedBox(width: 2),
                                                        Text_Widget(
                                                          text: items.buildingNumber,
                                                          fontSize: font14,
                                                          fontweight: wt500,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  items.floor.isNotEmpty
                                                      ? Container(
                                                          margin: const EdgeInsets.only(left: 10),
                                                          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12),
                                                            color: const Color.fromARGB(125, 244, 244, 245),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                "assets/icons/stacks.png",
                                                                scale: 4,
                                                              ),
                                                              const SizedBox(width: 2),
                                                              Text_Widget(
                                                                text: items.floor.toString(),
                                                                fontSize: font14,
                                                                fontweight: wt500,
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      : const SizedBox.shrink(),
                                                  const SizedBox(width: 10),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(12),
                                                      color: const Color.fromARGB(125, 244, 244, 245),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Text_Widget(
                                                          text: 'Route',
                                                          fontSize: font14,
                                                          fontweight: wt500,
                                                        ),
                                                        const SizedBox(width: 2),
                                                        Text_Widget(
                                                          text: items.route,
                                                          fontSize: font14,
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
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: showScrollTopButton
          ? FloatingActionButton(
              backgroundColor: blue7BD9,
              child: const Icon(Icons.arrow_upward, color: Colors.white),
              onPressed: () {
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                );
              },
            )
          : null,
    );
  }

  Widget _buildFilterSection(BuildContext context, double width) {
    return Consumer<CancelledDeliveriesAdvancedSearchProvider>(
      builder: (context, salesPro, child) {
        return Column(
          children: [
            // Route Dropdown
            CustomDropdownOnlyField(
              options: salesPro.executiveRoutes,
              value: salesPro.selectedRoute,
              hint: "Select Route",
              label: "Route",
              onSelected: (route) {
                salesPro.onRouteChanged(route, widget.regionId);
                _debounceSearch();
              },
              onClear: () {
                salesPro.onRouteChanged('', widget.regionId);
                _debounceSearch();
              },
            ),
            const SizedBox(height: 12),



            // Location Autocomplete
            CustomAutocomplete<AdvanceLocationModel>(
              options: salesPro.routeLocationList,
              displayString: (o) => o.location,
              controller: salesPro.locationSearchCt,
              hint: "Select Location",
              label: "Select Location",
              onChanged: (_) => _debounceSearch(),
              onSelected: (o) {
                salesPro.locationSearchCt.text = o.location;
                _debounceSearch();
              },
              onClear: (c) {
                salesPro.clearSearchControllers(c, "location");
                _debounceSearch();
              },
            ),
            const SizedBox(height: 12),

            // Building Name Autocomplete
            CustomAutocomplete<AdvanceSearchModel>(
              options: salesPro.routeBuildingList,
              displayString: (o) => o.buildingName,
              controller: salesPro.buildingSearchCt,
              hint: "Select Building Name",
              label: "Select Building Name",
              onChanged: (_) => _debounceSearch(),
              onSelected: (o) {
                salesPro.filterBuildingFloors(o.buildingId);
                salesPro.filterBuildingNumbers(o.buildingId);
                salesPro.buildingSearchCt.text = o.buildingName;
                _debounceSearch();
              },
              onClear: (c) {
                salesPro.clearSearchControllers(c, "building");
                _debounceSearch();
              },
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // Building Number Autocomplete
                Expanded(
                  child: CustomAutocomplete<AdvanceSearchModel>(
                    options: salesPro.filterRouteBuildingNumberList,
                    displayString: (o) => o.buildingNumber,
                    controller: salesPro.buildingNumberSearchCt,
                    hint: "Building Number",
                    label: "Select Building Number",
                    onChanged: (_) => _debounceSearch(),
                    onSelected: (o) {
                      salesPro.filterBuildingFloors(o.buildingId);
                      salesPro.buildingNumberSearchCt.text = o.buildingNumber;
                      _debounceSearch();
                    },
                    onClear: (c) {
                      salesPro.clearSearchControllers(c, "buildingNumber");
                      _debounceSearch();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                // Service Day Dropdown
                Expanded(
                  child: CustomDropdownOnlyField(
                    options: const [
                      'Monday',
                      'Tuesday',
                      'Wednesday',
                      'Thursday',
                      'Saturday',
                      'Sunday',
                    ],
                    value: salesPro.selectedServiceDay,
                    hint: "Service Day",
                    label: "Service Day",
                    onSelected: (day) {
                      salesPro.setSelectedServiceDay(day);
                      _debounceSearch();
                    },
                    onClear: () {
                      salesPro.setSelectedServiceDay('');
                      _debounceSearch();
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // Floor Text Field
                Expanded(
                  child: CustomSearchTextField(
                    controller: salesPro.floorSearchCt,
                    hint: "Enter Floor",
                    label: "Floor",
                    onChanged: (val) => _debounceSearch(),
                  ),
                ),
                const SizedBox(width: 8),
                // Room Text Field
                Expanded(
                  child: CustomSearchTextField(
                    controller: salesPro.roomSearchCt,
                    hint: "Enter Room",
                    label: "Room",
                    onChanged: (val) => _debounceSearch(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SearchButton(onTap: () {
                  setState(() => isFilterOpen = false);
                  salesPro.fetchCancelledDeliveriesReport(
                    regionId: widget.regionId,
                    status: widget.status,
                  );
                }),
                const SizedBox(width: 30),
                RefreshButton(onTap: () => _onRefresh()),
              ],
            ),
          ],
        );
      },
    );
  }
}

class CustomSearchTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String label;
  final ValueChanged<String>? onChanged;

  const CustomSearchTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.label,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.79),
        color: clFFFFFF,
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0C0C0D).withOpacity(0.05),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: const Color(0xff0C0C0D).withOpacity(0.10),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xff9b9b9b),
            ),
            borderRadius: BorderRadius.circular(25.79),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xff9b9b9b),
            ),
            borderRadius: BorderRadius.circular(25.79),
          ),
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey,
            fontWeight: FontWeight.w400,
            fontSize: 13.5,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          fillColor: Colors.white,
          filled: true,
          suffixIcon: controller.text.isEmpty
              ? null
              : GestureDetector(
                  onTap: () {
                    controller.clear();
                    if (onChanged != null) {
                      onChanged!('');
                    }
                  },
                  child: const Icon(Icons.close),
                ),
          border: InputBorder.none,
          hintText: hint,
        ),
      ),
    );
  }
}

class CustomAutocomplete<T extends Object> extends StatefulWidget {
  final List<T> options;
  final String Function(T) displayString;
  final void Function(T) onSelected;
  final TextEditingController controller;
  final String hint;
  final String label;
  final void Function(TextEditingController)? onClear;
  final Key? widgetKey;
  final bool Function(T, String)? filterCondition;
  final ValueChanged<String>? onChanged;
  final bool readOnly;

  const CustomAutocomplete({
    super.key,
    required this.options,
    required this.displayString,
    required this.onSelected,
    required this.controller,
    required this.hint,
    required this.label,
    this.onClear,
    this.widgetKey,
    this.filterCondition,
    this.onChanged,
    this.readOnly = false,
  });

  @override
  State<CustomAutocomplete<T>> createState() => _CustomAutocompleteState<T>();
}

class _CustomAutocompleteState<T extends Object>
    extends State<CustomAutocomplete<T>> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<T>(
      key: widget.widgetKey,
      focusNode: _focusNode,
      textEditingController: widget.controller,
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (widget.readOnly) {
          return widget.options;
        }
        final text = textEditingValue.text;
        final filter = widget.filterCondition ??
            (T item, String txt) {
              final cleanTxt = txt.trim().toLowerCase();
              if (cleanTxt.isEmpty) return true;
              return widget
                  .displayString(item)
                  .toLowerCase()
                  .contains(cleanTxt);
            };
        return widget.options.where((item) => filter(item, text)).toList();
      },
      displayStringForOption: widget.displayString,
      fieldViewBuilder: (context, textController, focusNode, onFieldSubmitted) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25.79),
            color: clFFFFFF,
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0C0C0D).withOpacity(0.05),
                spreadRadius: -1,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xff0C0C0D).withOpacity(0.10),
                spreadRadius: -1,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: textController,
            focusNode: focusNode,
            readOnly: widget.readOnly,
            onTap: widget.readOnly
                ? () {
                    if (focusNode.hasFocus) {
                      focusNode.unfocus();
                    } else {
                      focusNode.requestFocus();
                    }
                  }
                : null,
            onChanged: (val) {
              if (widget.onChanged != null) {
                widget.onChanged!(val);
              }
            },
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color(0xff9b9b9b),
                ),
                borderRadius: BorderRadius.circular(25.79),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Color(0xff9b9b9b),
                ),
                borderRadius: BorderRadius.circular(25.79),
              ),
              hintStyle: GoogleFonts.poppins(
                color: Colors.grey,
                fontWeight: FontWeight.w400,
                fontSize: 13.5,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              fillColor: Colors.white,
              filled: true,
              suffixIcon: textController.text.isEmpty
                  ? GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        if (focusNode.hasFocus) {
                          focusNode.unfocus();
                        } else {
                          focusNode.requestFocus();
                        }
                      },
                      child: const Icon(Icons.arrow_drop_down_sharp),
                    )
                  : GestureDetector(
                      onTap: () {
                        textController.clear();
                        widget.controller.clear();
                        if (widget.onClear != null) {
                          widget.onClear!(widget.controller);
                        }
                      },
                      child: const Icon(Icons.close),
                    ),
              border: InputBorder.none,
              hintText: widget.hint,
            ),
          ),
        );
      },
      optionsViewBuilder: (context, onSelectedFn, optionsIterable) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4.0,
            color: Colors.white,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              constraints: const BoxConstraints(maxHeight: 200),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: optionsIterable.length,
                itemBuilder: (context, index) {
                  final option = optionsIterable.elementAt(index);
                  return ListTile(
                    title: Text(widget.displayString(option),
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                    onTap: () {
                      onSelectedFn(option);
                      if (widget.readOnly) {
                        _focusNode.unfocus();
                      }
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
      onSelected: widget.onSelected,
    );
  }
}

class CustomDropdownOnlyField extends StatelessWidget {
  final List<String> options;
  final String value;
  final String hint;
  final String label;
  final ValueChanged<String> onSelected;
  final VoidCallback onClear;

  const CustomDropdownOnlyField({
    super.key,
    required this.options,
    required this.value,
    required this.hint,
    required this.label,
    required this.onSelected,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final displayController = TextEditingController(text: value);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.79),
        color: clFFFFFF,
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0C0C0D).withOpacity(0.05),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: const Color(0xff0C0C0D).withOpacity(0.10),
            spreadRadius: -1,
            blurRadius: 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: displayController,
        readOnly: true,
        showCursor: false,
        onTap: () {
          showModalBottomSheet<String>(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) {
              return Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                child: SafeArea(
                  child: ListView(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          margin: const EdgeInsets.only(top: 8, bottom: 8),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const Divider(height: 1),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final option = options[index];
                          final isSelected = option == value;
                          return ListTile(
                            title: Text(
                              option,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isSelected ? blue7BD9 : Colors.black,
                              ),
                            ),
                            trailing: isSelected
                                ? const Icon(Icons.check, color: blue7BD9)
                                : null,
                            onTap: () {
                              Navigator.pop(context, option);
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ).then((selectedVal) {
            if (selectedVal != null) {
              onSelected(selectedVal);
            }
          });
        },
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xff9b9b9b),
            ),
            borderRadius: BorderRadius.circular(25.79),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xff9b9b9b),
            ),
            borderRadius: BorderRadius.circular(25.79),
          ),
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey,
            fontWeight: FontWeight.w400,
            fontSize: 13.5,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          fillColor: Colors.white,
          filled: true,
          suffixIcon: value.isEmpty
              ? const Icon(Icons.arrow_drop_down_sharp, color: Colors.black)
              : GestureDetector(
                  onTap: onClear,
                  child: const Icon(Icons.close, color: Colors.black),
                ),
          border: InputBorder.none,
          hintText: hint,
        ),
      ),
    );
  }
}
