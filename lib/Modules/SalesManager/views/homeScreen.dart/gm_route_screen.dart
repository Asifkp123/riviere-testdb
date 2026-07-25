import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

class GMRouteScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;

  const GMRouteScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
  });

  @override
  State<GMRouteScreen> createState() => _GMRouteScreenState();
}

class _GMRouteScreenState extends State<GMRouteScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _routeSearchController = TextEditingController();
  final TextEditingController _regionSearchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      if (provider.gmRouteProgressBarsCount.isEmpty &&
          !provider.isGmRouteProgressLoading) {
        DateTime day = provider.selectedDateForHome ?? DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(const Duration(
            hours: 23, seconds: 59, minutes: 59, milliseconds: 999));
        provider.fetchGMDeliveriesCountProgress(firstDate, endDate);
      }
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final provider =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      DateTime day = provider.selectedDateForHome ?? DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(const Duration(
          hours: 23, seconds: 59, minutes: 59, milliseconds: 999));
      provider.fetchMoreGMRoutes(firstDate, endDate);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _routeSearchController.dispose();
    _regionSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;

    final provider = Provider.of<SalesManagerHomeScreenProvider>(context);
    DateTime selectedDate = provider.selectedDateForHome ?? DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(selectedDate);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "All Regions Routes Overview ($formattedDate)",
        fontSize: 15,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search bars section: Route Search & Region Search + Clear Filters button
            Consumer<SalesManagerHomeScreenProvider>(
                builder: (context, provider, _) {
              final bool hasFilter = _routeSearchController.text.isNotEmpty ||
                  _regionSearchController.text.isNotEmpty;

              return isWeb
                  ? Row(
                      children: [
                        Expanded(
                          child: _buildSearchField(
                            controller: _routeSearchController,
                            hintText: "Search Route",
                            icon: Icons.search,
                            onChanged: (val) {
                              provider.searchGmRoutes(routeQuery: val);
                              setState(() {});
                            },
                            onClear: () {
                              _routeSearchController.clear();
                              provider.searchGmRoutes(routeQuery: '');
                              setState(() {});
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildSearchField(
                            controller: _regionSearchController,
                            hintText: "Search Region",
                            icon: Icons.location_on_outlined,
                            onChanged: (val) {
                              provider.searchGmRoutes(regionQuery: val);
                              setState(() {});
                            },
                            onClear: () {
                              _regionSearchController.clear();
                              provider.searchGmRoutes(regionQuery: '');
                              setState(() {});
                            },
                          ),
                        ),
                        if (hasFilter) ...[
                          const SizedBox(width: 12),
                          InkWell(
                            onTap: () {
                              _routeSearchController.clear();
                              _regionSearchController.clear();
                              provider.searchGmRoutes(
                                  routeQuery: '', regionQuery: '');
                              setState(() {});
                            },
                            child: Container(
                              height: 44,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFEBEB),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                    color: const Color(0xFFFFB3B3)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.filter_alt_off_outlined,
                                      color: Colors.red, size: 18),
                                  const SizedBox(width: 6),
                                  Text(
                                    "Clear Filters",
                                    style: GoogleFonts.inter(
                                      color: Colors.red,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ]
                      ],
                    )
                  : Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildSearchField(
                                controller: _routeSearchController,
                                hintText: "Search Route",
                                icon: Icons.search,
                                onChanged: (val) {
                                  provider.searchGmRoutes(routeQuery: val);
                                  setState(() {});
                                },
                                onClear: () {
                                  _routeSearchController.clear();
                                  provider.searchGmRoutes(routeQuery: '');
                                  setState(() {});
                                },
                              ),
                            ),
                            if (hasFilter) ...[
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () {
                                  _routeSearchController.clear();
                                  _regionSearchController.clear();
                                  provider.searchGmRoutes(
                                      routeQuery: '', regionQuery: '');
                                  setState(() {});
                                },
                                child: Container(
                                  height: 44,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFEBEB),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                        color: const Color(0xFFFFB3B3)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.filter_alt_off_outlined,
                                          color: Colors.red, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        "Clear",
                                        style: GoogleFonts.inter(
                                          color: Colors.red,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ]
                          ],
                        ),
                        const SizedBox(height: 10),
                        _buildSearchField(
                          controller: _regionSearchController,
                          hintText: "Search Region",
                          icon: Icons.location_on_outlined,
                          onChanged: (val) {
                            provider.searchGmRoutes(regionQuery: val);
                            setState(() {});
                          },
                          onClear: () {
                            _regionSearchController.clear();
                            provider.searchGmRoutes(regionQuery: '');
                            setState(() {});
                          },
                        ),
                      ],
                    );
            }),
            const SizedBox(height: 16),

            // Legend indicators & Right-side Clear Button (Secondary)
            Consumer<SalesManagerHomeScreenProvider>(
                builder: (context, provider, _) {
              final bool hasFilter = _routeSearchController.text.isNotEmpty ||
                  _regionSearchController.text.isNotEmpty;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      _buildLegendItem(color: green34C7, label: "Delivered"),
                      const SizedBox(width: 10),
                      _buildLegendItem(color: blue32AD, label: "Pending"),
                      const SizedBox(width: 10),
                      _buildLegendItem(color: redFF3B30, label: "Cancelled"),
                    ],
                  ),
                  if (hasFilter)
                    InkWell(
                      onTap: () {
                        _routeSearchController.clear();
                        _regionSearchController.clear();
                        provider.searchGmRoutes(
                            routeQuery: '', regionQuery: '');
                        setState(() {});
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Text(
                          "Reset All",
                          style: GoogleFonts.inter(
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            }),
            const SizedBox(height: 12),

            // Route cards list
            Expanded(
              child: Consumer2<SalesManagerHomeScreenProvider,
                  SalesManagerMainProvider>(
                builder: (context15, provider, smPro, _) {
                  if (provider.isGmRouteProgressLoading) {
                    return Center(
                      child: Image.asset('assets/loading.gif', scale: 4.5),
                    );
                  }

                  if (provider.filteredGmRouteProgressBarsCount.isEmpty) {
                    return const Center(
                      child: Text(
                        "No data found",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                    );
                  }

                  return ListView.separated(
                    controller: _scrollController,
                    itemCount: provider.filteredGmRouteProgressBarsCount.length +
                        (provider.isGmRouteLoadingMore ? 1 : 0),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      if (index ==
                          provider.filteredGmRouteProgressBarsCount.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: blue008E,
                            ),
                          ),
                        );
                      }

                      final progressBarItem =
                          provider.filteredGmRouteProgressBarsCount[index];

                      return InkWell(
                        onTap: () {
                          DateTime day = DateTime.now();
                          DateTime firstDate =
                              DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, seconds: 59, minutes: 59));
                          final today = DateFormat('EEEE').format(day);

                          final effectiveRegionId =
                              progressBarItem.regionId.isNotEmpty
                                  ? progressBarItem.regionId
                                  : widget.addedRegionId;
                          final effectiveRegionName =
                              progressBarItem.regionName.isNotEmpty
                                  ? progressBarItem.regionName
                                  : widget.addedRegion;

                          smPro.getBuildingsAndFloorsByRoute(
                              progressBarItem.routeNumber, today);
                          smPro.getExecutivesForRoute(
                              progressBarItem.routeNumber);
                          smPro.salesMenForRouteSelect(
                              progressBarItem.routeNumber);
                          smPro.driverForRouteSelect(
                              progressBarItem.routeNumber);
                          smPro.fetchTodayDeliveriesCount(
                              effectiveRegionId,
                              progressBarItem.routeNumber,
                              firstDate,
                              endDate);
                          smPro.getSalesmen(progressBarItem.routeNumber);
                          provider.fetchServiceAgreementsForSalesMan(
                            DateTime.now(),
                            'salesman',
                            progressBarItem.routeNumber,
                          );

                          callNext(
                            RouteDetailsScreen(
                              addedById: widget.addedById,
                              addedByName: widget.addedByName,
                              addedByPhone: widget.addedByPhone,
                              addedRegion: effectiveRegionName,
                              routeNumber: progressBarItem.routeNumber,
                              regionId: effectiveRegionId,
                            ),
                            context,
                          );
                        },
                        child: Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: blue008E.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Image.asset(
                                  "assets/images/routeimg.png",
                                  scale: 4,
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 90,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      progressBarItem.routeNumber,
                                      style: GoogleFonts.inter(
                                        color: black1111,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (progressBarItem.regionName.isNotEmpty)
                                      Text(
                                        progressBarItem.regionName,
                                        style: GoogleFonts.inter(
                                          color: blue008E,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 11,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Table(
                                  border: TableBorder.all(
                                    color: Colors.grey.shade300,
                                    width: 1,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  columnWidths: const {
                                    0: FlexColumnWidth(1),
                                    1: FlexColumnWidth(1),
                                    2: FlexColumnWidth(1),
                                  },
                                  children: [
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade50,
                                      ),
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            'Pending',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
                                              fontSize: isWeb ? 12 : 10,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            'Delivered',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
                                              fontSize: isWeb ? 12 : 10,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            'Cancelled',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
                                              fontSize: isWeb ? 12 : 10,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            progressBarItem.pendingCount
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: blue32AD,
                                              fontWeight: FontWeight.bold,
                                              fontSize: isWeb ? 14 : 12,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            progressBarItem.deliveredCount
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: green34C7,
                                              fontWeight: FontWeight.bold,
                                              fontSize: isWeb ? 14 : 12,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            progressBarItem.cancelledCount
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: redFF3B30,
                                              fontWeight: FontWeight.bold,
                                              fontSize: isWeb ? 14 : 12,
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
    );
  }

  Widget _buildSearchField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required ValueChanged<String> onChanged,
    VoidCallback? onClear,
  }) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        cursorColor: grey9B9B,
        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            color: grey5454,
            size: 22,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: onClear,
                  child: const Icon(
                    Icons.clear,
                    color: grey5454,
                    size: 18,
                  ),
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          hintText: hintText,
          hintStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w400,
            fontSize: 13,
            color: grey9B9B,
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem({required Color color, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 12,
          width: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
