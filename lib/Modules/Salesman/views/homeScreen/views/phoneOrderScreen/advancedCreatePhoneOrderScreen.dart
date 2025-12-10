import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashier_homescreen.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/create_phone_order.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchSelectField.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/report_section_widgets.dart';
import '../../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../models/advanceSearchModel.dart';

class AdvancedCreatePhoneOrderScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String fromWhere;
  final String userDesignation;

  const AdvancedCreatePhoneOrderScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.fromWhere,
    required this.userDesignation,
  });

  @override
  State<AdvancedCreatePhoneOrderScreen> createState() =>
      _AdvancedCreatePhoneOrderScreenState();
}

class _AdvancedCreatePhoneOrderScreenState
    extends State<AdvancedCreatePhoneOrderScreen> {
  final ScrollController _scrollController = ScrollController();

  bool showScrollTopButton = false;

  // ⭐ NEW — Collapse / Expand Filter
  bool isFilterOpen = true;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final pro = context.read<SalesManProvider>();

      // Show scroll-to-top button
      if (_scrollController.offset > 200 && !showScrollTopButton) {
        setState(() => showScrollTopButton = true);
      } else if (_scrollController.offset <= 200 && showScrollTopButton) {
        setState(() => showScrollTopButton = false);
      }

      // LOAD MORE
      final bool isAtBottom = _scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100;

      if (isAtBottom &&
          !pro.isLoadingMoreCustomers &&
          pro.customersCurrentPageIndex + 1 < pro.customersTotalPages) {
        pro.fetchCustomersReportAtPage(
          pro.customersCurrentPageIndex + 1,
          location: pro.locationSearchCt.text,
          serviceDayQuery: pro.selectedServiceDayForReport,
          buildingName: pro.buildingSearchCt.text,
          buildingNumber: pro.buildingNumberSearchCt.text,
          floor: pro.floorSearchCt.text,
          room: pro.roomSearchCt.text,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // ⭐ NEW — collapse from search button
  void collapseFilter() {
    setState(() => isFilterOpen = false);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Create Phone Order",
        onBackPressed: () => Navigator.pop(context),
        height: 66,
      ),
      body: Column(
        children: [
          // ⭐ FILTER COLLAPSIBLE BAR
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
                        MediaQuery.of(context).size.width,
                        onSearch: () => setState(() => isFilterOpen = false),
                      ),
                    )
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ⭐ LIST SECTION
          Expanded(
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                Consumer<SalesManProvider>(
                  builder: (context, pro, _) {
                    // ⭐ INITIAL FULL-PAGE LOADER
                    if (pro.isLoadingCustomers) {
                      return SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: CircularProgressIndicator(color: blue7BD9),
                        ),
                      );
                    }
                    if (pro.advancedSearchList.isEmpty) {
                      return SliverFillRemaining(
                        hasScrollBody: false,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                                "assets/saleExecutive/emptyEnquiryList.png"),
                            Text_Widget(
                              text: "No Data Found",
                              fontSize: font14,
                              fontweight: wt500,
                            )
                          ],
                        ),
                      );
                    }

                    return SliverList.separated(
                      itemCount: pro.filterAdvancedSearchList.length +
                          (pro.isLoadingMoreCustomers ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == pro.filterAdvancedSearchList.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: CircularProgressIndicator(
                                color: blue7BD9,
                              ),
                            ),
                          );
                        }

                        final enquiry = pro.filterAdvancedSearchList[index];
                        return InkWell(
                            onTap: () async {
                              print("eeeeeeeeeeeeee");
                              var customerDetailsModel = await pro.getCustomerDetails(
                                  enquiry.customerId);
                              if (customerDetailsModel != null) {
                                callNextReplacement(
                                    PhoneOrderScreen2(
                                      customerType: customerDetailsModel.customerId,
                                      customerData: customerDetailsModel,
                                      addedByPhone: widget.addedByPhone,
                                      addedById: widget.addedById,
                                      addedByName: widget.addedByName,
                                      fromWhere: widget.fromWhere,
                                      userDesignation: '',
                                    ),
                                    context);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Customer details not found')));
                              }
                              // Navigator.push(
                              //     context,
                              //     MaterialPageRoute(
                              //       builder: (context) => PhoneOrderScreen2(
                              //         customerType: widget.customerType[index],
                              //       ),
                              //     ));
                            },
                            child: SalesmanOrderCard(enquiry: enquiry));
                      },
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                    );
                  },
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ),
          ),
        ],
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
}

// ⛳ MODIFY YOUR FILTER WIDGET → add onSearch callback
Widget _buildFilterSection(BuildContext context, double width,
    {required VoidCallback onSearch}) {
  return Consumer<SalesManProvider>(
    builder: (context, salesPro, child) {
      return Column(
        children: [
          const SizedBox(height: 12),
          CustomAutocomplete<AdvanceLocationModel>(
            options: salesPro.routeLocationList,
            displayString: (o) => o.location,
            controller: salesPro.locationSearchCt,
            hint: "Select Location",
            label: "Select Location",
            onSelected: (o) {
              salesPro.locationSearchCt.text = o.location;
            },
            onClear: (c) => salesPro.clearSearchControllers(c, "location"),
          ),
          const SizedBox(height: 12),
          CustomAutocomplete<AdvanceSearchModel>(
            options: salesPro.routeBuildingList,
            displayString: (o) => o.buildingName,
            controller: salesPro.buildingSearchCt,
            hint: "Select Building Name",
            label: "Select Building Name",
            onSelected: (o) {
              salesPro.filterBuildingFloors(o.buildingId);
              salesPro.filterBuildingNumbers(o.buildingId);
              salesPro.buildingSearchCt.text = o.buildingName;
            },
            onClear: (c) => salesPro.clearSearchControllers(c, "building"),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: CustomAutocomplete<AdvanceSearchModel>(
                  options: salesPro.filterRouteBuildingNumberList,
                  displayString: (o) => o.buildingNumber,
                  controller: salesPro.buildingNumberSearchCt,
                  hint: "Select Building Number",
                  label: "Select Building Number",
                  onSelected: (o) {
                    salesPro.filterBuildingFloors(o.buildingId);
                    salesPro.buildingNumberSearchCt.text = o.buildingNumber;
                  },
                  onClear: (c) =>
                      salesPro.clearSearchControllers(c, "buildingNumber"),
                ),
              ),
              SizedBox(
                width: 8,
              ),
              Expanded(
                child: CustomAutocomplete<String>(
                  options: const [
                    'Monday',
                    'Tuesday',
                    'Wednesday',
                    'Thursday',
                    'Friday',
                    'Saturday',
                    'Sunday',
                  ],
                  displayString: (day) => day,
                  controller: salesPro
                      .serviceDayCt, // create this controller in provider
                  hint: "Select Service Day",
                  label: "Service Day",
                  onSelected: (day) {
                    salesPro.setSelectedServiceDayForCustomerReport(day);
                    salesPro.serviceDayCt.text = day;
                  },
                  onClear: (_) {
                    salesPro.setSelectedServiceDayForCustomerReport('');
                    salesPro.serviceDayCt.clear();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: CustomAutocomplete<AdvanceSearchFloorModel>(
                  options: salesPro.filterRouteFloorNumbersList,
                  displayString: (o) => o.floor,
                  controller: salesPro.floorSearchCt,
                  hint: "Select Floor",
                  label: "Select Floor",
                  onSelected: (o) {
                    salesPro.filterBuildingRooms(o.buildingId, o.floor);
                    salesPro.floorSearchCt.text = o.floor;
                  },
                  onClear: (c) => salesPro.clearSearchControllers(c, "floor"),
                ),
              ),
              SizedBox(
                width: 8,
              ),
              Expanded(
                child: CustomAutocomplete<AdvanceSearchRoomModel>(
                  options: salesPro.filterRouteRoomNumbersList,
                  displayString: (o) => o.roomNumber,
                  controller: salesPro.roomSearchCt,
                  hint: "Select Room",
                  label: "Select Room",
                  onSelected: (o) {
                    salesPro.roomSearchCt.text = o.roomNumber;
                  },
                  onClear: (c) => salesPro.clearSearchControllers(c, "room"),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Consumer<SalesManProvider>(
            builder: (context, v, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SearchButton(onTap: () {
                    onSearch();
                    v.fetchInitialCustomersReport(
                      serviceDayQuery: salesPro.selectedServiceDayForReport,
                      location: salesPro.locationSearchCt.text,
                      room: salesPro.roomSearchCt.text,
                      floor: salesPro.floorSearchCt.text,
                      buildingName: salesPro.buildingSearchCt.text,
                      buildingNumber: salesPro.buildingNumberSearchCt.text,
                    );
                  }),
                  const SizedBox(width: 30),
                  RefreshButton(
                    onTap: () => salesPro.clearAdvanceSearchControllers(),
                  ),
                ],
              );
            },
          ),
        ],
      );
    },
  );
}

class AdvancedSearchCustomerList extends StatefulWidget {
  final double height;
  final String addedByPhone;
  final String addedById;
  final String addedByName;
  final String fromWhere;

  const AdvancedSearchCustomerList({
    super.key,
    required this.height,
    required this.addedByPhone,
    required this.addedById,
    required this.addedByName,
    required this.fromWhere,
  });

  @override
  State<AdvancedSearchCustomerList> createState() =>
      _AdvancedSearchCustomerListState();
}

class _AdvancedSearchCustomerListState
    extends State<AdvancedSearchCustomerList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final pro = context.read<SalesManProvider>();

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!pro.isLoadingCustomers &&
          pro.customersCurrentPageIndex + 1 < pro.customersTotalPages) {
        pro.fetchCustomersReportAtPage(
          pro.customersCurrentPageIndex + 1,
          location: pro.locationSearchCt.text,
          serviceDayQuery: pro.selectedServiceDayForReport,
          buildingName: pro.buildingSearchCt.text,
          buildingNumber: pro.buildingNumberSearchCt.text,
          floor: pro.floorSearchCt.text,
          room: pro.roomSearchCt.text,
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, pro, _) {
        if (pro.advancedSearchList.isEmpty) {
          return SizedBox(
            height: widget.height / 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/saleExecutive/emptyEnquiryList.png",
                    scale: 1.1),
                Text_Widget(
                  text: "No Data Found",
                  fontSize: font14,
                  fontweight: wt500,
                )
              ],
            ),
          );
        }

        return Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent &&
                  pro.hasMoreCustomers &&
                  !pro.isLoadingMoreCustomers) {
                pro.fetchCustomersReportAtPage(
                  pro.customersCurrentPageIndex + 1,
                  location: pro.locationSearchCt.text,
                  serviceDayQuery: pro.selectedServiceDayForReport,
                  buildingName: pro.buildingSearchCt.text,
                  buildingNumber: pro.buildingNumberSearchCt.text,
                  floor: pro.floorSearchCt.text,
                  room: pro.roomSearchCt.text,
                );
              }
              return false;
            },
            child: ListView.separated(
              controller: _scrollController,
              itemCount: pro.filterAdvancedSearchList.length +
                  (pro.isLoadingMoreCustomers ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == pro.filterAdvancedSearchList.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(color: Colors.redAccent),
                    ),
                  );
                }

                final enquiry = pro.filterAdvancedSearchList[index];
                return GestureDetector(
                    onTap: () async {
                      print("eeeeeeeeeeeeee");
                      var customerDetailsModel = await pro.getCustomerDetails(
                          enquiry.customerId);
                      if (customerDetailsModel != null) {
                        callNextReplacement(
                            PhoneOrderScreen2(
                              customerType: customerDetailsModel.customerId,
                              customerData: customerDetailsModel,
                              addedByPhone: widget.addedByPhone,
                              addedById: widget.addedById,
                              addedByName: widget.addedByName,
                              fromWhere: widget.fromWhere,
                              userDesignation: '',
                            ),
                            context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Customer details not found')));
                      }
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => PhoneOrderScreen2(
                      //         customerType: widget.customerType[index],
                      //       ),
                      //     ));
                    },
                    child: SalesmanOrderCard(enquiry: enquiry,));
              },
              separatorBuilder: (_, __) => const SizedBox(height: 16),
            ),
          ),
        );
      },
    );
  }
}

class CustomAutocomplete<T extends Object> extends StatelessWidget {
  final List<T> options;
  final String Function(T) displayString;
  final void Function(T) onSelected;
  final TextEditingController controller;
  final String hint;
  final String label;
  final void Function(TextEditingController)? onClear;
  final Key? widgetKey;
  final bool Function(T, String)? filterCondition;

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
  });

  @override
  Widget build(BuildContext context) {
    return Autocomplete<T>(
      key: widgetKey,
      optionsBuilder: (TextEditingValue textEditingValue) {
        final text = textEditingValue.text;
        final filter = filterCondition ??
            (T item, String txt) =>
                displayString(item).toLowerCase().contains(txt.toLowerCase());
        return options.where((item) => filter(item, text)).toList();
      },
      displayStringForOption: displayString,
      fieldViewBuilder: (context, textController, focusNode, onFieldSubmitted) {
        // keep text controller in sync with external controller (optional)
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (textController.text != controller.text)
            textController.text = controller.text;
        });
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25.79),
            color: clFFFFFF,
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                spreadRadius: -1,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                spreadRadius: -1,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: textController,
            focusNode: focusNode,
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: const Color(0xff9b9b9b),
                ),
                borderRadius: BorderRadius.circular(25.79),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: const Color(0xff9b9b9b),
                ),
                borderRadius: BorderRadius.circular(25.79),
              ),
              hintStyle: GoogleFonts.poppins(
                color: Colors.grey,
                fontWeight: FontWeight.w400,
                fontSize: 13.5,
              ),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              fillColor: Colors.white,
              filled: true,
              suffixIcon: textController.text.isEmpty
                  ? const Icon(Icons.arrow_drop_down_sharp)
                  : GestureDetector(
                      onTap: () {
                        textController.clear();
                        controller.clear();
                        if (onClear != null) onClear!(controller);
                      },
                      child: const Icon(Icons.close),
                    ),
              border: InputBorder.none,
              hintText: hint,
              // label: Text(label,
              //     style: const TextStyle(
              //         fontSize: 14,
              //         fontWeight: FontWeight.w500,
              //         color: Colors.grey)),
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
                    title: Text(displayString(option),
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                    onTap: () => onSelectedFn(option),
                  );
                },
              ),
            ),
          ),
        );
      },
      onSelected: onSelected,
    );
  }
}
