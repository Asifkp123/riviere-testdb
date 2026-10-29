import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../Widgets/calendarWidgets/app_date_button.dart';
import '../../../Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import '../../Provider/DbProviderForStoreOperator.dart';


class RouteStatsTablePage extends StatefulWidget {
  final String regionId;
  const RouteStatsTablePage({super.key, required this.regionId});

  @override
  State<RouteStatsTablePage> createState() => _RouteStatsTablePageState();
}
class _RouteStatsTablePageState extends State<RouteStatsTablePage> {
  String _effectiveRegionId = '';

  @override
  void initState() {
    super.initState();
    _effectiveRegionId = widget.regionId;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_effectiveRegionId.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        final saved = prefs.getString('operatorRegionId') ?? prefs.getString('staffRegionId') ?? '';
        if (mounted && saved.isNotEmpty) {
          setState(() {
            _effectiveRegionId = saved;
          });
        }
      }
      if (mounted) {
        final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
        final DateTime now = DateTime.now();
        final DateTime today = DateTime(now.year, now.month, now.day);
        provider.setRouteStatsDateFilter(
          today,
          today,
          _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId,
        );
      }
    });
  }

  @override
  void dispose() {
    Provider.of<DbProviderForStoreOperator>(context, listen: false)
        .clearRouteStatsDateFilter(
      _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId,
      fetch: false,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    const Color whiteFFFF = Color(0xFFFFFFFF);
    const Color whiteF7F7 = Color(0xFFF7F7F7);
    const Color blue0099 = Color(0xFF0099CC);
    const Color grey5454 = Color(0xFF545454);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        toolbarHeight: height / 12.7,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
          child: Text(
            "Daily Closing",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        actions: const [
          SizedBox(width: 48),
        ],
      ),
      body: SafeArea(
        child: Consumer<DbProviderForStoreOperator>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 6.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: context.width > 600 ? context.width / 8 : 180,
                        child: AppDateButton(
                          fromDate: provider.routeStatsFromDate,
                          toDate: provider.routeStatsToDate,
                          label: "Select Date",
                          onDateRangeSelected: (start, end) {
                            final effectiveReg = _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId;
                            if (start == null && end == null) {
                              provider.clearRouteStatsDateFilter(effectiveReg);
                            } else {
                              provider.setRouteStatsDateFilter(
                                start,
                                end ?? start,
                                effectiveReg,
                              );
                            }
                          },
                          onClear: () {
                            final effectiveReg = _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId;
                            provider.clearRouteStatsDateFilter(effectiveReg);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      ReportActionButton(
                        icon: Icons.refresh,
                        tooltip: 'Refresh',
                        onTap: () {
                          final effectiveReg = _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId;
                          provider.clearRouteStatsDateFilter(effectiveReg);
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      if (provider.isLoading) {
                        return Center(
                          child: Center(
                            child: Image.asset(
                              'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                              scale: 5,
                            ),
                          ),
                        );
                      }

                      if (provider.routeStatsList.isEmpty) {
                        return Center(
                          child: Text(
                            "No routes found",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: grey5454,
                            ),
                          ),
                        );
                      }

                      return SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Card(
                            // elevation: 2,
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: Column(
                              children: [
                                // Header Row
                                Container(
                                  height: 50,
                                  child: Row(
                                    children: [
                                      _buildHeaderCell("Route", flex: 2),
                                      _buildHeaderCell("Total\nLoaded", flex: 2),
                                      _buildHeaderCell("Total\nReturned", flex: 2),
                                      _buildHeaderCell("Damage", flex: 2),
                                      _buildHeaderCell("Empty\nBottles", flex: 2),
                                    ],
                                  ),
                                ),

                                // Data Rows
                                ...provider.routeStatsList.map((route) {
                                  return Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      border: Border(
                                        left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        _buildDataCell(route.routeNumber, flex: 2, isRoute: true),
                                        _buildDataCell(route.totalLoaded.toString(), flex: 2),
                                        _buildDataCell(route.totalReturned.toString(), flex: 2),
                                        _buildDataCell(route.damage.toString(), flex: 2),
                                        _buildDataCell(route.emptyBottles.toString(), flex: 2),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text, {required int flex}) {
    const Color blue0099 = Color(0xFF0099CC);

    return Expanded(
      flex: flex,
      child: Container(
        color: blue0099,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14.0,
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildDataCell(String text, {required int flex, bool isRoute = false}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: Colors.grey.shade300,
              width: 1.0,
            ),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isRoute ? FontWeight.w600 : FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}


class RouteStatsTablePageManager extends StatefulWidget {
  final String regionId;
  const RouteStatsTablePageManager({
    Key? key,
    required this.regionId
  }) : super(key: key);

  @override
  State<RouteStatsTablePageManager> createState() => _RouteStatsTablePageManagerState();
}
class _RouteStatsTablePageManagerState extends State<RouteStatsTablePageManager> {
  String _effectiveRegionId = '';

  @override
  void initState() {
    super.initState();
    _effectiveRegionId = widget.regionId;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_effectiveRegionId.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        final saved = prefs.getString('staffRegionId') ?? prefs.getString('operatorRegionId') ?? '';
        if (mounted && saved.isNotEmpty) {
          setState(() {
            _effectiveRegionId = saved;
          });
        }
      }
      if (mounted) {
        final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
        final DateTime now = DateTime.now();
        final DateTime today = DateTime(now.year, now.month, now.day);
        provider.setManagerRouteStatsDateFilter(
          _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId,
          today,
          today,
        );
      }
    });
  }

  @override
  void dispose() {
    Provider.of<DbProviderForStoreOperator>(context, listen: false)
        .clearManagerRouteStatsDateFilter(
      _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId,
      fetch: false,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    const Color whiteFFFF = Color(0xFFFFFFFF);
    const Color whiteF7F7 = Color(0xFFF7F7F7);
    const Color blue0099 = Color(0xFF0099CC);
    const Color grey5454 = Color(0xFF545454);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        toolbarHeight: height / 12.7,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
          child: Text(
            "Daily Closing",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        actions: const [
          SizedBox(width: 48),
        ],
      ),
      body: SafeArea(
        child: Consumer<DbProviderForStoreOperator>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 6.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: context.width > 600 ? context.width / 8 : 180,
                        child: AppDateButton(
                          fromDate: provider.managerRouteStatsFromDate,
                          toDate: provider.managerRouteStatsToDate,
                          label: "Select Date",
                          onDateRangeSelected: (start, end) {
                            final effectiveReg = _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId;
                            if (start == null && end == null) {
                              provider.clearManagerRouteStatsDateFilter(effectiveReg);
                            } else {
                              provider.setManagerRouteStatsDateFilter(
                                effectiveReg,
                                start,
                                end ?? start,
                              );
                            }
                          },
                          onClear: () {
                            final effectiveReg = _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId;
                            provider.clearManagerRouteStatsDateFilter(effectiveReg);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      ReportActionButton(
                        icon: Icons.refresh,
                        tooltip: 'Refresh',
                        onTap: () {
                          final effectiveReg = _effectiveRegionId.isNotEmpty ? _effectiveRegionId : widget.regionId;
                          provider.clearManagerRouteStatsDateFilter(effectiveReg);
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      if (provider.isLoading) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (provider.routeStatsList.isEmpty) {
                        return Center(
                          child: Text(
                            "No routes found",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: grey5454,
                            ),
                          ),
                        );
                      }

                      return SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Card(
                            // elevation: 2,
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: Column(
                              children: [
                                // Header Row
                                Container(
                                  height: 50,
                                  child: Row(
                                    children: [
                                      _buildHeaderCell("Route", flex: 2),
                                      _buildHeaderCell("Total\nLoaded", flex: 2),
                                      _buildHeaderCell("Total\nReturned", flex: 2),
                                      _buildHeaderCell("Damage", flex: 2),
                                      _buildHeaderCell("Empty\nBottles", flex: 2),
                                    ],
                                  ),
                                ),

                                // Data Rows
                                ...provider.routeStatsList.map((route) {
                                  return Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      border: Border(
                                        left: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        right: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                        bottom: BorderSide(color: Colors.grey.shade300, width: 1.0),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        _buildDataCell(route.routeNumber, flex: 2, isRoute: true),
                                        _buildDataCell(route.totalLoaded.toString(), flex: 2),
                                        _buildDataCell(route.totalReturned.toString(), flex: 2),
                                        _buildDataCell(route.damage.toString(), flex: 2),
                                        _buildDataCell(route.emptyBottles.toString(), flex: 2),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text, {required int flex}) {
    const Color blue0099 = Color(0xFF0099CC);

    return Expanded(
      flex: flex,
      child: Container(
        color: blue0099,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14.0,
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildDataCell(String text, {required int flex, bool isRoute = false}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: Colors.grey.shade300,
              width: 1.0,
            ),
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isRoute ? FontWeight.w600 : FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
