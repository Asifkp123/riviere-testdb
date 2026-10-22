import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/customersAdvancedSearchController.dart';
import 'package:riviere/Modules/Salesman/models/advanceSearchModel.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/report_section_widgets.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Sales Executive/customerDetails_Screen.dart';
import '../../../../controllers/serviceAgreementController.dart';
import '../customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';

class CustomersAdvancedSearch extends StatefulWidget {
  final String userId;
  final String userName;
  final String userPhone;
  final String region;
  final String regionId;
  final String route;
  final String fromWhere;

  const CustomersAdvancedSearch({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.fromWhere,
  });

  @override
  State<CustomersAdvancedSearch> createState() =>
      _CustomersAdvancedSearchState();
}

class _CustomersAdvancedSearchState extends State<CustomersAdvancedSearch> {
  final ScrollController _scrollController = ScrollController();
  bool showScrollTopButton = false;
  bool isFilterOpen = true;

  @override
  void initState() {
    super.initState();
    final pro = context.read<CustomersAdvancedSearchProvider>();
    _scrollController.addListener(() {
      if (!_scrollController.hasClients) return;

      // Show scroll-to-top button
      if (_scrollController.offset > 200 && !showScrollTopButton) {
        setState(() => showScrollTopButton = true);
      } else if (_scrollController.offset <= 200 && showScrollTopButton) {
        setState(() => showScrollTopButton = false);
      }

      // LOAD MORE: Loads next 50 customers when scrolling near the bottom
      final double maxScroll = _scrollController.position.maxScrollExtent;
      final double currentScroll = _scrollController.position.pixels;
      final bool isNearBottom = currentScroll >= (maxScroll - 250);

      if (isNearBottom &&
          !pro.isLoadingCustomers &&
          !pro.isLoadingMoreCustomers &&
          pro.hasMoreCustomers &&
          (pro.customersTotalPages == 0 ||
              pro.customersCurrentPageIndex + 1 < pro.customersTotalPages)) {
        pro.loadMoreCustomers(context: context);
      }
    });

    // Clear filters on initialization to start fresh
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesPro = context.read<CustomersAdvancedSearchProvider>();
      salesPro.clearAdvanceSearchControllers();
      salesPro.initRouteData(widget.regionId, widget.route,
          regionName: widget.region);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void collapseFilter() {
    setState(() => isFilterOpen = false);
  }

  void _onSearchClicked() {
    collapseFilter();
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    final salesPro = context.read<CustomersAdvancedSearchProvider>();
    salesPro.fetchInitialCustomersReport(
      context: context,
      serviceDayQuery: salesPro.selectedServiceDayForReport,
      location: salesPro.locationSearchCt.text,
      room: salesPro.roomSearchCt.text,
      floor: salesPro.floorSearchCt.text,
      buildingName: salesPro.buildingSearchCt.text,
      buildingNumber: salesPro.buildingNumberSearchCt.text,
      fromWhere: widget.fromWhere,
    );
  }

  void _onRefresh() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    final salesPro = context.read<CustomersAdvancedSearchProvider>();
    salesPro.clearAdvanceSearchControllers();
    salesPro.initRouteData(widget.regionId, widget.route,
        regionName: widget.region);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Customers Advanced Search",
        onBackPressed: () => Navigator.pop(context),
        height: 66,
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Column(
          children: [
          // FILTER COLLAPSIBLE BAR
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
                        widget.fromWhere,
                        widget.regionId,
                        MediaQuery.of(context).size.width,
                        onSearch: _onSearchClicked,
                        onRefresh: _onRefresh,
                      ),
                    )
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // LIST SECTION
          Expanded(
            child: Consumer<CustomersAdvancedSearchProvider>(
              builder: (context, pro, _) {
                return RefreshIndicator(
                  color: blue7BD9,
                  onRefresh: () async {
                    await pro.fetchInitialCustomersReport(
                      context: context,
                      serviceDayQuery: pro.selectedServiceDayForReport,
                      location: pro.locationSearchCt.text,
                      room: pro.roomSearchCt.text,
                      floor: pro.floorSearchCt.text,
                      buildingName: pro.buildingSearchCt.text,
                      buildingNumber: pro.buildingNumberSearchCt.text,
                      fromWhere: widget.fromWhere,
                    );
                  },
                  child: CustomScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      // INITIAL FULL-PAGE LOADER
                      if (pro.isLoadingCustomers &&
                          pro.filterAdvancedSearchList.isEmpty)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(
                            child: CircularProgressIndicator(color: blue7BD9),
                          ),
                        )
                      else if (pro.filterAdvancedSearchList.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                  "assets/saleExecutive/emptyCustomerLIst.png"),
                              Text_Widget(
                                text: "No Data Found",
                                fontSize: font14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      else ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Showing ${pro.filterAdvancedSearchList.length}${pro.customersDocCount > 0 ? ' of ${pro.customersDocCount}' : ''} customers",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey,
                                  ),
                                ),
                                if (pro.isLoadingMoreCustomers)
                                  const Text(
                                    "Loading more...",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: blue7BD9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        SliverList.separated(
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
                                  // Show loading dialog
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) {
                                      return Center(
                                        child: Image.asset(
                                          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                          scale: 4.5,
                                        ),
                                      );
                                    },
                                  );

                                  final salesExPro =
                                      Provider.of<SalesExecutiveProvider>(context,
                                          listen: false);
                                  salesExPro.clearPickUpControllers();
                                  salesExPro.setFollowupNotRequired(false);

                                  var customerDetailsModel = await salesExPro
                                      .getCustomerDetailsFromCustomers(
                                          enquiry.customerId);
                                  if (customerDetailsModel != null) {
                                    final dateProvider = Provider.of<
                                            ServiceAgreementProviderForSalesMan>(
                                        context,
                                        listen: false);
                                    salesExPro.weeklyAverageConsumption(
                                        customerDetailsModel.customerId);
                                    dateProvider.setDndStatusForCustomer(
                                        customerDetailsModel.enableDndStatus!);
                                    salesExPro.enquiryCustomerFOCBottleCt.text =
                                        customerDetailsModel.focBottlesCount
                                            .toString();
                                    salesExPro.notifyListeners();
                                    salesExPro.toggleFOCEdit(false);

                                    // Close loading dialog
                                    Navigator.of(context).pop();

                                    if (widget.fromWhere == 'SALES_EXECUTIVE') {
                                      callNext(
                                          CustomerDetailsScreen(
                                            data: customerDetailsModel,
                                            addedById: widget.userId,
                                            addedByName: widget.userName,
                                            addedByPhone: widget.userPhone,
                                            fromWhere: widget.fromWhere,
                                          ),
                                          context);
                                    } else {
                                      callNext(
                                          CustomerDetailsScreenForSalesman(
                                            customerData: customerDetailsModel,
                                            addedById: widget.userId,
                                            addedByPhone: widget.userPhone,
                                            addedByName: widget.userName,
                                            fromWhere: widget.fromWhere,
                                          ),
                                          context);
                                    }
                                  } else {
                                    // Close loading dialog
                                    Navigator.of(context).pop();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                'Customer details not found')));
                                  }
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: SalesManCustomerDetailCard(
                                      customerData: enquiry),
                                ));
                          },
                          separatorBuilder: (_, __) => const SizedBox(height: 16),
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 40)),
                      ],
                    ],
                  ),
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
}

Widget _buildFilterSection(BuildContext context, String fromWhere, String regionId, double width,
    {required VoidCallback onSearch,
    required VoidCallback onRefresh}) {
  return Consumer<CustomersAdvancedSearchProvider>(
    builder: (context, salesPro, child) {
      return Column(
        children: [
          if (fromWhere == 'SALES_EXECUTIVE') ...[
            const SizedBox(height: 12),
            CustomDropdownOnlyField(
              options: salesPro.executiveRoutes,
              value: salesPro.selectedRouteForExecutive,
              hint: "Select Route",
              label: "Route",
              onSelected: (route) {
                salesPro.onRouteChangedForExecutive(route, regionId);
              },
              onClear: () {
                salesPro.onRouteChangedForExecutive('', regionId);
              },
            ),
          ],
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
            onClear: (c) {
              salesPro.clearSearchControllers(c, "location");
            },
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
            onClear: (c) {
              salesPro.clearSearchControllers(c, "building");
            },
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
                  onClear: (c) {
                    salesPro.clearSearchControllers(c, "buildingNumber");
                  },
                ),
              ),
              const SizedBox(
                width: 8,
              ),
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
                  value: salesPro.selectedServiceDayForReport,
                  hint: "Select Service Day",
                  label: "Service Day",
                  onSelected: (day) {
                    salesPro.setSelectedServiceDayForCustomerReport(day);
                  },
                  onClear: () {
                    salesPro.setSelectedServiceDayForCustomerReport('');
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: CustomSearchTextField(
                  controller: salesPro.floorSearchCt,
                  hint: "Enter Floor",
                  label: "Floor",
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: CustomSearchTextField(
                  controller: salesPro.roomSearchCt,
                  hint: "Enter Room",
                  label: "Room",
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SearchButton(onTap: onSearch),
              const SizedBox(width: 30),
              RefreshButton(onTap: onRefresh),
            ],
          ),
        ],
      );
    },
  );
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
          contentPadding:
              const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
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
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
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
          contentPadding:
              const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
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
