import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/routeDetailScreen_for_admin.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/Route_Controllers.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../SalesManager/views/homeScreen.dart/home_screen.dart';
import '../../../SalesManager/views/homeScreen.dart/route_Screen.dart';
import '../../../SalesManager/views/homeScreen.dart/gm_route_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Branch Controller/authProviderForBM.dart';
import '../../Branch Controller/dashboardScreenProviderforBM.dart';

class SalesOverviewBM extends StatefulWidget {
  final String addedRegion;
  const SalesOverviewBM({
    super.key,
    required this.addedRegion,
  });

  @override
  State<SalesOverviewBM> createState() => _SalesOverviewBMState();
}

class _SalesOverviewBMState extends State<SalesOverviewBM> {
  String _selectedRegionId = '';
  String _selectedRegionName = '';
  List<Map<String, String>> _assignedRegions = [];

  @override
  void initState() {
    super.initState();
    _selectedRegionId = widget.addedRegion;
    _selectedRegionName = widget.addedRegion;
    _loadAssignedRegions();
  }

  @override
  void didUpdateWidget(covariant SalesOverviewBM oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.addedRegion != widget.addedRegion) {
      _loadAssignedRegions();
    }
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = prefs.getString('region') ?? '';
      final singleId = prefs.getString('regionId') ?? '';
      if (singleRegion.isNotEmpty) {
        names = [singleRegion];
        ids = [singleId];
      }
    }

    if (names.isEmpty || names.length <= 1) {
      try {
        final phone = prefs.getString('phoneNumber') ?? '';
        if (phone.isNotEmpty) {
          final snap = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
              .where('STAFF_JOB_ROLE', isEqualTo: 'Branch Manager')
              .limit(1)
              .get();
          if (snap.docs.isNotEmpty) {
            final data = snap.docs.first.data();
            List<String> fetchedNames = [];
            if (data['STAFF_REGION'] is List) {
              fetchedNames = (data['STAFF_REGION'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION'] != null &&
                data['STAFF_REGION'].toString().isNotEmpty) {
              fetchedNames = data['STAFF_REGION']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            List<String> fetchedIds = [];
            if (data['STAFF_REGION_ID'] is List) {
              fetchedIds = (data['STAFF_REGION_ID'] as List)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            } else if (data['STAFF_REGION_ID'] != null &&
                data['STAFF_REGION_ID'].toString().isNotEmpty) {
              fetchedIds = data['STAFF_REGION_ID']
                  .toString()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
            }

            if (fetchedNames.isNotEmpty) {
              names = fetchedNames;
              ids = fetchedIds;
              await prefs.setStringList('bmRegionNames', names);
              await prefs.setStringList('bmRegionIds', ids);
            }
          }
        }
      } catch (e) {
        print("Error fetching regions in SalesOverviewBM: $e");
      }
    }

    List<Map<String, String>> regions = [];
    for (int i = 0; i < names.length; i++) {
      regions.add({
        'name': names[i],
        'id': i < ids.length ? ids[i] : '',
      });
    }

    String selectedId = '';
    String selectedName = '';

    // Match widget.addedRegion by ID or Name
    final matchById = regions.firstWhere(
      (r) => r['id'] == widget.addedRegion,
      orElse: () => {},
    );
    if (matchById.isNotEmpty) {
      selectedId = matchById['id'] ?? '';
      selectedName = matchById['name'] ?? '';
    } else {
      final matchByName = regions.firstWhere(
        (r) => r['name'] == widget.addedRegion,
        orElse: () => {},
      );
      if (matchByName.isNotEmpty) {
        selectedId = matchByName['id'] ?? '';
        selectedName = matchByName['name'] ?? '';
      } else if (regions.isNotEmpty) {
        selectedId = regions.first['id'] ?? widget.addedRegion;
        selectedName = regions.first['name'] ?? widget.addedRegion;
      } else {
        selectedId = widget.addedRegion;
        selectedName = widget.addedRegion;
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        _selectedRegionId = selectedId;
        _selectedRegionName = selectedName;
      });
    }
  }

  Future<void> _onRegionSelected(Map<String, String> region) async {
    if (_selectedRegionId == region['id'] && _selectedRegionName == region['name']) {
      return;
    }
    setState(() {
      _selectedRegionName = region['name'] ?? '';
      _selectedRegionId = region['id'] ?? '';
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      final homePro = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      final managerPro = Provider.of<SalesManagerMainProvider>(context, listen: false);

      DateTime day = managerPro.homeSelectedDate;
      DateTime first = DateTime(day.year, day.month, day.day);
      DateTime last = first.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      await homePro.fetchTodayDeliveriesCountBM(_selectedRegionId, first, last);
    } catch (e) {
      print("Error changing region in SalesOverviewBM: $e");
    } finally {
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final value =
        Provider.of<DashboardScreenProviderForBM>(context, listen: false);
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT10,
            if (_assignedRegions.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  height: 50,
                  margin: const EdgeInsets.only(bottom: 15),
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Wrap(
                      spacing: 10.0,
                      runSpacing: 8.0,
                      alignment: WrapAlignment.start,
                      children: _assignedRegions.map((region) {
                        final isSelected = (_selectedRegionId.isNotEmpty &&
                                _selectedRegionId == region["id"]) ||
                            (_selectedRegionName.isNotEmpty &&
                                _selectedRegionName == region["name"]);

                        return InkWell(
                          onTap: () => _onRegionSelected(region),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? blue3F9D : whiteFFFF,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: isSelected
                                        ? blue3F9D
                                        : grey5454.withOpacity(0.3),
                                    width: 1.5,
                                  ),
                                ),
                                child: Text(
                                  region["name"] ?? '',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected ? whiteFFFF : grey5454,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Image.asset(
                                  "assets/images/location.png",
                                  color: isSelected ? blue3F9D : black1111,
                                  height: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB)),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        value.hideTodaysSalesOverviewScreen();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border.all(color: greyF4F5),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: whiteEBEB.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(
                                    1, 1), // Changes position of shadow
                              ),
                            ]),
                        child: const Icon(
                          CupertinoIcons.back,
                          size: 25,
                          color: black0000,
                        ),
                      ),
                    ),
                    sizedBoxWT25,
                    Text_Widget(
                      text: 'Today Sales Overview',
                      fontSize: font18,
                      fontweight: wt500,
                      color: black0000,
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
              child: Consumer2<SalesManagerMainProvider,
                      SalesManagerHomeScreenProvider>(
                  builder: (context55, managerPro, homePro, _) {
                List<String> productType = [
                  'Customers',
                  'Bottles',
                  'PhoneOrders',
                  // 'PetBottles'
                ];
                List<String> listItems = [
                  "assets/images/user-group.png",
                  "assets/images/waterbottle.png",
                  "assets/images/orderbox.png",
                  // "assets/images/petBottle.png"
                ];
                final ScrollController pageScrollController =
                    ScrollController();
                final ScrollController calendarScrollController =
                    ScrollController();
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT15,
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 0,
                              blurRadius: 2,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: buildHorizontalCalendar(
                          context: context,
                          staffRegion: _selectedRegionName.isNotEmpty
                              ? _selectedRegionName
                              : widget.addedRegion,
                          selectedDate: managerPro.homeSelectedDate,
                          currentMonth: managerPro.homeCurrentMonth,
                          scrollController: calendarScrollController,
                          allowFutureDates: true,
                          onMonthChanged: (DateTime newMonth) {
                            managerPro.setCurrentMonth(newMonth);
                            managerPro.setCurrentDate(
                                DateTime(newMonth.year, newMonth.month, 1));
                          },
                          onDateSelected: (DateTime date) async {
                            // 1. Open the loading overlay
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );

                            managerPro.setCurrentDate(date);
                            managerPro.filterSalesExecutiveByDate(date);
                            homePro.updateSelectedDate(date);
                            final first =
                                DateTime(date.year, date.month, date.day);
                            final last = first.add(const Duration(
                                hours: 23, minutes: 59, seconds: 59));
                            final effectiveRegionId = _selectedRegionId.isNotEmpty
                                ? _selectedRegionId
                                : widget.addedRegion;
                            await homePro.fetchTodayDeliveriesCountBM(
                                effectiveRegionId, first, last);
                            // await homePro.fetchAllTabsCount(addedById,addedRegion,first, last);
                            // managerPro.productWiseSalesTotalAmount(regionId, first, last);
                            // managerPro.fetchProductSalesReportForSm(regionId: addedRegion, regionName: addedRegion, startDate: first, endDate: last);
                            // managerPro.finalTotalProductSales(addedRegion,addedRegion,first,last);
                            // 3. Close the overlay
                            if (context.mounted) Navigator.of(context).pop();
                          },
                        )),
                    sizedBoxHT50,
                    Consumer<SalesManagerHomeScreenProvider>(
                        builder: (context58, mainPro, _) {
                      return InkWell(
                        onTap: () {
                          print("kjbfvhnebdnjncx");
                          DateTime day = mainPro.selectedDateForHome ?? DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, seconds: 59, minutes: 59, milliseconds: 999));
                          final effectiveRegionId = _selectedRegionId.isNotEmpty
                              ? _selectedRegionId
                              : widget.addedRegion;
                          final effectiveRegionName = _selectedRegionName.isNotEmpty
                              ? _selectedRegionName
                              : widget.addedRegion;
                          mainPro.fetchTodayDeliveriesCountProgress(
                              effectiveRegionId, firstDate, endDate);
                          final authPro =
                              Provider.of<AuthProviderForBM>(context, listen: false);
                          final addedById = authPro.bmDetails?.id ?? "";
                          final addedByName = authPro.bmDetails?.name ?? "";
                          final addedByPhone = authPro.bmDetails?.phoneNumber ?? "";
                          callNext(
                              SalesManagerRouteScreen(
                                addedById: addedById,
                                addedByName: addedByName,
                                addedByPhone: addedByPhone,
                                addedRegion: effectiveRegionName,
                                addedRegionId: effectiveRegionId,
                              ),
                              context);
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          width: width,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            image: const DecorationImage(
                                image: AssetImage(
                                    "assets/images/sales_percentage_bg.png"),
                                fit: BoxFit.cover),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Header
                              SizedBox(
                                // height: height / 8,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: width / 4.7,
                                      child: RichText(
                                          text: TextSpan(children: [
                                        TextSpan(
                                            text: "Today's \n",
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                            )),
                                        TextSpan(
                                            text: "Deliveries",
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14,
                                            )),
                                      ])),
                                    ),
                                    Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context58, smMainPro, child) {
                                        return SizedBox(
                                          width: 240,
                                          height: 100,
                                          child: Stack(
                                            alignment: Alignment.bottomCenter,
                                            children: [
                                              CustomPaint(
                                                size: const Size(250, 150),
                                                painter: GaugePainter(
                                                    smMainPro.smCurrentPercent),
                                              ),
                                              Text(
                                                "${smMainPro.smCurrentPercent.toStringAsFixed(smMainPro.smCurrentPercent % 1 == 0 ? 0 : 1)}%",
                                                style: GoogleFonts.inter(
                                                  color: Colors.white,
                                                  fontSize: 25,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context44, smMainPro, _) {
                                      DateTime displayDate =
                                          smMainPro.selectedDateForHome ??
                                              DateTime.now();
                                      return SizedBox(
                                        width: width / 4.6,
                                        child: RichText(
                                            text: TextSpan(children: [
                                          TextSpan(
                                              text:
                                                  "${outputDateFormat1.format(smMainPro.selectedDateForHome ?? DateTime.now())}\n",
                                              style: GoogleFonts.inter(
                                                color: whiteFFFF,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 13,
                                              )),
                                          TextSpan(
                                              text: weekdayFormat
                                                  .format(displayDate),
                                              style: GoogleFonts.inter(
                                                color: whiteFFFF,
                                                fontWeight: FontWeight.w700,
                                                fontSize: 13,
                                              )),
                                        ])),
                                      );
                                    }),
                                  ],
                                ),
                              ), // Gauge
                              const SizedBox(height: 5),
                              SizedBox(
                                width: width / 2.1,
                                child: const Divider(
                                  color: whiteF7F7,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Flexible(
                                    flex: 1,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // icons
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            const SizedBox(height: 19),
                                            Image.asset(
                                                "assets/images/user-group.png",
                                                scale: 4.2),
                                            const SizedBox(height: 5),
                                            Image.asset(
                                                "assets/images/water-gallon.png",
                                                scale: 4.2),
                                          ],
                                        ),
                                        StatsColumn(
                                          label: 'Total',
                                          first: (p) => p.totalCustomersCount,
                                          second: (p) =>
                                              p.totalBottlesCount.toInt(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Completed',
                                      first: (p) => p.completedCustomersCount,
                                      second: (p) =>
                                          p.totalCompletedBottlesCount.toInt(),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Pending',
                                      first: (p) {
                                        final val = p.totalCustomersCount -
                                            (p.completedCustomersCount +
                                                p.cancelledCustomersCount);
                                        return val < 0 ? 0 : val;
                                      },
                                      second: (p) =>
                                          p.totalPendingBottlesCount.toInt(),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Withdrew',
                                      first: (p) => p.withdrewCustomersCount,
                                      second: (p) =>
                                          p.totalWithdrewBottlesCount.toInt(),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Unavailable',
                                      first: (p) => p.unavailableCustomersCount,
                                      second: (p) =>
                                          p.totalUnavailableBottlesCount.toInt(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Today's Overview",
                          style: GoogleFonts.inter(
                            color: black1111,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          )),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // SizedBox(
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     children: [
                        //       Container(
                        //         height: 12,
                        //         width: 12,
                        //         decoration: BoxDecoration(
                        //             shape: BoxShape.circle,
                        //             color: blueDBF3,
                        //             border: Border.all(
                        //                 color: black0000.withOpacity(0.04),
                        //                 width: 1)),
                        //       ),
                        //       const SizedBox(
                        //         width: 3,
                        //       ),
                        //       Text("Total",
                        //           style: GoogleFonts.inter(
                        //             color: grey5454,
                        //             fontWeight: FontWeight.w500,
                        //             fontSize: 12,
                        //           ))
                        //     ],
                        //   ),
                        // ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: green34C7,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Delivered",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue32AD,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Pending",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.red[400],
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Cancelled",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Consumer<SalesManagerHomeScreenProvider>(
                        builder: (context58, provider, child) {
                      var isWeb = MediaQuery.of(context).size.width > 600;
                      return Container(
                        width: width,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: whiteFFFF),
                        child: Row(
                          children: [
                            SizedBox(
                              width: isWeb ? 53 : 53,
                              child: Column(
                                children: [
                                  Image.asset(
                                    color: blue2C3F,
                                    "assets/images/buildings.png",
                                    scale: isWeb ? 2.9 : 3.9,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    'Building',
                                    style: GoogleFonts.inter(
                                      color: grey5454,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isWeb ? 10 : 7.34,
                                    ),
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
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
                                          'Completed',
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
                                          'Total',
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
                                          provider.totalPendingBuilding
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
                                          (provider.totalDeliveredBuilding +
                                                  provider
                                                      .totalCancelledBuildings)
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
                                          provider.totalBuildings.toString(),
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            color: black1111,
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
                      );
                    }),
                    sizedBoxHT10,
                    Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context15, provider, _) {
                        var isWeb = MediaQuery.of(context).size.width > 600;
                        if (provider.pendingProgressItems.isEmpty ||
                            provider.cancelledProgressItems.isEmpty ||
                            provider.deliveredProgressItems.isEmpty) {
                          return Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5);
                        }

                        return ListView.separated(
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemCount: productType.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            if (provider.totalProgressItems[index] <= 0.0) {
                              return const SizedBox.shrink();
                            }

                            final currentDelivered =
                                provider.deliveredProgressItems[index];
                            final currentCancelled =
                                provider.cancelledProgressItems[index];
                            final currentPending =
                                provider.pendingProgressItems[index];

                            return Container(
                              width: width,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  // icon + label column
                                  SizedBox(
                                    width: 50,
                                    child: Column(
                                      children: [
                                        Image.asset(listItems[index],
                                            scale: isWeb ? 2.9 : 3.9,
                                            color: blue2C3F),
                                        const SizedBox(height: 3),
                                        Text(
                                          productType[index],
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: isWeb ? 10 : 7.34,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 10),

                                  // 3-column table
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
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 6),
                                              child: Text(
                                                currentPending.toString(),
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  color: blue32AD,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: isWeb ? 14 : 12,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 6),
                                              child: Text(
                                                currentDelivered.toString(),
                                                textAlign: TextAlign.center,
                                                style: GoogleFonts.inter(
                                                  color: green34C7,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: isWeb ? 14 : 12,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 6),
                                              child: Text(
                                                currentCancelled.toString(),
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
                            );
                          },
                        );
                      },
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class SalesOverviewGM extends StatelessWidget {
  SalesOverviewGM({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    final value =
        Provider.of<DashboardScreenProviderForBM>(context, listen: false);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT10,
            Consumer2<SalesManagerHomeScreenProvider, MainProvider>(
              builder: (context, bmSalesProvider, mainpro, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    height: 50,
                    margin: EdgeInsets.only(bottom: 15),
                    width: double.infinity,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Wrap(
                        spacing: 10.0,
                        runSpacing: 8.0,
                        alignment: WrapAlignment.start,
                        children: mainpro.regions.map((region) {
                          final isSelected = bmSalesProvider
                                  .selectedRegionNameForSalesOverview ==
                              region["name"];

                          return InkWell(
                            onTap: () {
                              bmSalesProvider.selectRegionForSalesOverview(
                                region["name"]!,
                                region["id"]!,
                              );
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected ? blue3F9D : whiteFFFF,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isSelected
                                          ? blue3F9D
                                          : grey5454.withOpacity(0.3),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Text(
                                    region["name"]!,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: isSelected ? whiteFFFF : grey5454,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Image.asset(
                                    "assets/images/location.png",
                                    color: isSelected ? blue3F9D : black1111,
                                    height: 14,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB)),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () {
                        back(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            border: Border.all(color: greyF4F5),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: whiteEBEB.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(
                                    1, 1), // Changes position of shadow
                              ),
                            ]),
                        child: Icon(
                          CupertinoIcons.back,
                          size: 25,
                          color: black0000,
                        ),
                      ),
                    ),
                    sizedBoxWT25,
                    Consumer<SalesManagerMainProvider>(
                      builder: (context, mPro, _) {
                        final isPeriod = mPro.routeFromDate != null &&
                        mPro.routeToDate != null;
                            return Text_Widget(
                          text: isPeriod
                              ? 'Period Sales Overview'
                              : 'Today Sales Overview',
                          fontSize: font18,
                          fontweight: wt500,
                          color: black0000,
                        );
                      },
                    )
                  ],
                ),                 ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
              child: Consumer2<SalesManagerMainProvider,
                      SalesManagerHomeScreenProvider>(
                  builder: (context55, managerPro, homePro, _) {
                List<String> productType = [
                  'Customers',
                  'Bottles',
                  'PhoneOrders',
                  // 'PetBottles'
                ];
                List<String> listItems = [
                  "assets/images/user-group.png",
                  "assets/images/waterbottle.png",
                  "assets/images/orderbox.png",
                  // "assets/images/petBottle.png"
                ];
                final ScrollController pageScrollController =
                    ScrollController();
                final ScrollController calendarScrollController =
                    ScrollController();
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (homePro.isGMLoading) ...[
                      const SizedBox(
                        height: 500,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ] else ...[
                      sizedBoxHT15,

                      // Container(
                      //     padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      //     decoration: BoxDecoration(
                      //       color: whiteFFFF,
                      //       borderRadius: BorderRadius.circular(12),
                      //       boxShadow: [
                      //         BoxShadow(
                      //           color: grey.withOpacity(0.1),
                      //           spreadRadius: 0,
                      //           blurRadius: 2,
                      //           offset: const Offset(0, 0),
                      //         ),
                      //       ],
                      //     ),
                      //     child:  buildHorizontalCalendarGM(
                      //       context: context,
                      //       selectedDate: managerPro.homeSelectedDate,
                      //       currentMonth: managerPro.homeCurrentMonth,
                      //       scrollController: calendarScrollController,
                      //       onMonthChanged: (DateTime newMonth) {
                      //         managerPro.setCurrentMonth(newMonth);
                      //         managerPro.setCurrentDate(DateTime(newMonth.year, newMonth.month, 1));

                      //       },
                      //       onDateSelected: (DateTime date) async {
                      //         // 1. Open the loading overlay
                      //         showDialog(
                      //           context: context,
                      //           barrierDismissible: false,
                      //           builder: (_) => Center(
                      //             child: CircularProgressIndicator(),
                      //           ),
                      //         );

                      //         managerPro.setCurrentDate(date);
                      //         managerPro.filterSalesExecutiveByDate(date);
                      //         homePro.updateSelectedDate(date);
                      //         final first = DateTime(date.year, date.month, date.day);
                      //         final last  = first.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      //         await homePro.fetchTodayDeliveriesCountGM( first, last);
                      //         // await homePro.fetchAllTabsCount(addedById,addedRegion,first, last);
                      //         // managerPro.productWiseSalesTotalAmount(regionId, first, last);
                      //         // managerPro.fetchProductSalesReportForSm(regionId: addedRegion, regionName: addedRegion, startDate: first, endDate: last);
                      //         // managerPro.finalTotalProductSales(addedRegion,addedRegion,first,last);
                      //         // 3. Close the overlay
                      //         if (context.mounted) Navigator.of(context).pop();
                      //       },
                      //     )
                      // ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 0,
                              blurRadius: 2,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                bool isManual = false;

                                final startController = TextEditingController(
                                  text: managerPro.routeFromDate != null
                                      ? "${managerPro.routeFromDate!.day.toString().padLeft(2, '0')}/${managerPro.routeFromDate!.month.toString().padLeft(2, '0')}/${managerPro.routeFromDate!.year}"
                                      : "",
                                );
                                final endController = TextEditingController(
                                  text: managerPro.routeToDate != null
                                      ? "${managerPro.routeToDate!.day.toString().padLeft(2, '0')}/${managerPro.routeToDate!.month.toString().padLeft(2, '0')}/${managerPro.routeToDate!.year}"
                                      : "",
                                );

                                DateTime? pickedFrom;
                                DateTime? pickedTo;

                                return StatefulBuilder(
                                  builder: (context, setState) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      title: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            isManual
                                                ? "Enter Dates"
                                                : "Select Date Range",
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              isManual
                                                  ? Icons.calendar_today
                                                  : Icons.edit,
                                              color: Colors.blue,
                                            ),
                                            onPressed: () => setState(
                                                () => isManual = !isManual),
                                          ),
                                        ],
                                      ),
                                      content: SizedBox(
                                        height: 300,
                                        width: 300,
                                        child: isManual
                                            ? Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const SizedBox(height: 20),
                                                  TextField(
                                                    controller: startController,
                                                    keyboardType:
                                                        TextInputType.datetime,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .digitsOnly,
                                                      LengthLimitingTextInputFormatter(
                                                          10),
                                                      DateInputFormatter(),
                                                    ],
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          "From Date (DD/MM/YYYY)",
                                                      hintText: "DD/MM/YYYY",
                                                      border:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 20),
                                                  TextField(
                                                    controller: endController,
                                                    keyboardType:
                                                        TextInputType.datetime,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .digitsOnly,
                                                      LengthLimitingTextInputFormatter(
                                                          10),
                                                      DateInputFormatter(),
                                                    ],
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          "To Date (DD/MM/YYYY)",
                                                      hintText: "DD/MM/YYYY",
                                                      border:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : SfDateRangePicker(
                                                selectionMode:
                                                    DateRangePickerSelectionMode
                                                        .range,
                                                onSelectionChanged:
                                                    (DateRangePickerSelectionChangedArgs
                                                        args) {
                                                  if (args.value
                                                      is PickerDateRange) {
                                                    pickedFrom = (args.value
                                                            as PickerDateRange)
                                                        .startDate;
                                                    pickedTo = (args.value
                                                            as PickerDateRange)
                                                        .endDate;
                                                  }
                                                },
                                                initialSelectedRange:
                                                    PickerDateRange(
                                                  managerPro.routeFromDate,
                                                  managerPro.routeToDate,
                                                ),
                                                maxDate: DateTime(2050),
                                              ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            managerPro.setRouteFromDate(null);
                                            managerPro.setRouteToDate(null);
                                            Navigator.pop(context);
                                          },
                                          child: const Text(
                                            "Clear",
                                            style:
                                                TextStyle(color: Colors.grey),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () async {
                                            DateTime? start;
                                            DateTime? end;

                                            if (isManual) {
                                              try {
                                                List<String> d1 =
                                                    startController.text
                                                        .split('/');
                                                List<String> d2 = endController
                                                    .text
                                                    .split('/');

                                                start = DateTime(
                                                  int.parse(d1[2]),
                                                  int.parse(d1[1]),
                                                  int.parse(d1[0]),
                                                );
                                                end = DateTime(
                                                  int.parse(d2[2]),
                                                  int.parse(d2[1]),
                                                  int.parse(d2[0]),
                                                );
                                              } catch (e) {
                                                debugPrint(
                                                    "Invalid date format entered");
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        "Invalid date format! Use DD/MM/YYYY"),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }
                                            } else {
                                              start = pickedFrom;
                                              end = pickedTo ??
                                                  pickedFrom; // fallback if only one date picked
                                            }

                                            if (start != null && end != null) {
                                              Navigator.pop(context);
                                              // Save to provider so label updates correctly
                                              managerPro
                                                  .setRouteFromDate(start);
                                              managerPro.setRouteToDate(end);

                                              final date = start!;
                                              managerPro.setCurrentDate(date);
                                              managerPro
                                                  .filterSalesExecutiveByDate(
                                                      date);
                                              homePro.updateSelectedDate(date);
                                              final first = DateTime(date.year,
                                                  date.month, date.day);
                                              final last = DateTime(
                                                  end!.year,
                                                  end!.month,
                                                  end!.day,
                                                  23,
                                                  59,
                                                  59);
                                              homePro
                                                  .fetchTodayDeliveriesCountGM(
                                                      first, last);
                                            } else {
                                              Navigator.pop(context);
                                            }
                                          },
                                          child: const Text(
                                            "OK",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: grey),
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            height: 40,
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_today,
                                    size: 16, color: Colors.grey),
                                const SizedBox(width: 5),
                                Text(
                                  managerPro.routeFromDate != null &&
                                          managerPro.routeToDate != null
                                      ? "${managerPro.routeFromDate!.day}/${managerPro.routeFromDate!.month}/${managerPro.routeFromDate!.year} - ${managerPro.routeToDate!.day}/${managerPro.routeToDate!.month}/${managerPro.routeToDate!.year}"
                                      : "Select Date Range",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: managerPro.routeFromDate != null &&
                                            managerPro.routeToDate != null
                                        ? Colors.black
                                        : grey9B9B,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      sizedBoxHT50,
                      Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context58, mainPro, _) {
                        return InkWell(
                          onTap: () {
                            print("[lpdkvjbjhwfdc");
                            DateTime day = mainPro.selectedDateForHome ?? DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59, milliseconds: 999));
                            mainPro.fetchTodayDeliveriesCountProgress(
                                mainPro.selectedRegionIdForSalesOverview
                                        .isNotEmpty
                                    ? mainPro.selectedRegionIdForSalesOverview
                                    : mainPro
                                        .selectedRegionNameForSalesOverview,
                                firstDate,
                                endDate);
                            final authPro =
                                Provider.of<AuthProviderForBM>(context, listen: false);
                            final addedById = authPro.bmDetails?.id ?? "";
                            final addedByName = authPro.bmDetails?.name ?? "";
                            final addedByPhone = authPro.bmDetails?.phoneNumber ?? "";
                            callNext(
                                GMRouteScreen(
                                  addedById: addedById,
                                  addedByName: addedByName,
                                  addedByPhone: addedByPhone,
                                  addedRegion: mainPro.selectedRegionNameForSalesOverview,
                                  addedRegionId: mainPro.selectedRegionIdForSalesOverview,
                                ),
                                context);
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                          width: width,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            image: const DecorationImage(
                                image: AssetImage(
                                    "assets/images/sales_percentage_bg.png"),
                                fit: BoxFit.cover),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Header
                              SizedBox(
                                // height: height / 8,
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: width / 4.7,
                                        child: RichText(
                                            text: TextSpan(children: [
                                          TextSpan(
                                              text: "Today's \n",
                                              style: GoogleFonts.inter(
                                                color: whiteFFFF,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                              )),
                                          TextSpan(
                                              text: "Deliveries",
                                              style: GoogleFonts.inter(
                                                color: whiteFFFF,
                                                fontWeight: FontWeight.w700,
                                                fontSize: 14,
                                              )),
                                        ])),
                                      ),
                                      Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context58, smMainPro, child) {
                                          return SizedBox(
                                            width: 240,
                                            height: 100,
                                            child: Stack(
                                              alignment: Alignment.bottomCenter,
                                              children: [
                                                CustomPaint(
                                                  size: const Size(250, 150),
                                                  painter: GaugePainter(
                                                      smMainPro
                                                          .smCurrentPercent),
                                                ),
                                                Text(
                                                  "${smMainPro.smCurrentPercent.toStringAsFixed(smMainPro.smCurrentPercent % 1 == 0 ? 0 : 1)}%",
                                                  style: GoogleFonts.inter(
                                                    color: Colors.white,
                                                    fontSize: 25,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      Consumer2<SalesManagerMainProvider,
                                              SalesManagerHomeScreenProvider>(
                                          builder: (context44, managerPro,
                                              smMainPro, _) {
                                        final isPeriod =
                                            managerPro.routeFromDate != null &&
                                                managerPro.routeToDate != null;
                                        return SizedBox(
                                          width: width / 4.6,
                                          child: RichText(
                                              text: TextSpan(children: [
                                            TextSpan(
                                                text: isPeriod
                                                    ? "${outputDateFormat1.format(managerPro.routeFromDate!)} - ${outputDateFormat1.format(managerPro.routeToDate!)}\n"
                                                    : "${outputDateFormat1.format(smMainPro.selectedDateForHome ?? DateTime.now())}\n",
                                                style: GoogleFonts.inter(
                                                  color: whiteFFFF,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 13,
                                                )),
                                            TextSpan(
                                                text: isPeriod
                                                    ? "Period Overview"
                                                    : weekdayFormat.format(smMainPro
                                                            .selectedDateForHome ??
                                                        DateTime.now()),
                                                style: GoogleFonts.inter(
                                                  color: whiteFFFF,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 13,
                                                )),
                                          ])),
                                        );
                                      }),
                                    ],
                                  ),
                                ), // Gauge
                              const SizedBox(height: 5),
                              SizedBox(
                                width: width / 2.1,
                                child: const Divider(
                                  color: whiteF7F7,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Flexible(
                                    flex: 1,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // icons
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            const SizedBox(height: 19),
                                            Image.asset(
                                                "assets/images/user-group.png",
                                                scale: 4.2),
                                            const SizedBox(height: 5),
                                            Image.asset(
                                                "assets/images/water-gallon.png",
                                                scale: 4.2),
                                          ],
                                        ),
                                        StatsColumn(
                                          label: 'Total',
                                          first: (p) => p.totalCustomersCount,
                                          second: (p) =>
                                              p.totalBottlesCount.toInt(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Completed',
                                      first: (p) => p.completedCustomersCount,
                                      second: (p) =>
                                          p.totalCompletedBottlesCount.toInt(),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Pending',
                                      first: (p) {
                                        final val = p.totalCustomersCount -
                                            (p.completedCustomersCount +
                                                p.cancelledCustomersCount);
                                        return val < 0 ? 0 : val;
                                      },
                                      second: (p) =>
                                          p.totalPendingBottlesCount.toInt(),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Withdrew',
                                      first: (p) => p.withdrewCustomersCount,
                                      second: (p) =>
                                          p.totalWithdrewBottlesCount.toInt(),
                                    ),
                                  ),
                                  Flexible(
                                    flex: 1,
                                    child: StatsColumn(
                                      label: 'Unavailable',
                                      first: (p) => p.unavailableCustomersCount,
                                      second: (p) =>
                                          p.totalUnavailableBottlesCount.toInt(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Consumer<SalesManagerMainProvider>(
                          builder: (context, managerPro, _) {
                            final isPeriod = managerPro.routeFromDate != null &&
                                managerPro.routeToDate != null;
                            return Text(
                              isPeriod ? "Period Overview" : "Today's Overview",
                              style: GoogleFonts.inter(
                                color: black1111,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // SizedBox(
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //     children: [
                          //       Container(
                          //         height: 12,
                          //         width: 12,
                          //         decoration: BoxDecoration(
                          //             shape: BoxShape.circle,
                          //             color: blueDBF3,
                          //             border: Border.all(
                          //                 color: black0000.withOpacity(0.04),
                          //                 width: 1)),
                          //       ),
                          //       const SizedBox(
                          //         width: 3,
                          //       ),
                          //       Text("Total",
                          //           style: GoogleFonts.inter(
                          //             color: grey5454,
                          //             fontWeight: FontWeight.w500,
                          //             fontSize: 12,
                          //           ))
                          //     ],
                          //   ),
                          // ),
                          const SizedBox(
                            width: 10,
                          ),
                          SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 12,
                                  width: 12,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: green34C7,
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text("Delivered",
                                    style: GoogleFonts.inter(
                                      color: grey5454,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ))
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 12,
                                  width: 12,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blue32AD,
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text("Pending",
                                    style: GoogleFonts.inter(
                                      color: grey5454,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ))
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 12,
                                  width: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.red[400],
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text("Cancelled",
                                    style: GoogleFonts.inter(
                                      color: grey5454,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ))
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context58, provider, child) {
                        var isWeb = MediaQuery.of(context).size.width > 600;
                        return Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: whiteFFFF),
                          child: Row(
                            children: [
                              SizedBox(
                                width: isWeb ? 53 : 53,
                                child: Column(
                                  children: [
                                    Image.asset(
                                      color: blue2C3F,
                                      "assets/images/buildings.png",
                                      scale: isWeb ? 2.9 : 3.9,
                                    ),
                                    const SizedBox(
                                      height: 3,
                                    ),
                                    Text(
                                      'Building',
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: isWeb ? 10 : 7.34,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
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
                                            'Completed',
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
                                            'Total',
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
                                            provider.totalPendingBuilding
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
                                            (provider.totalDeliveredBuilding +
                                                    provider
                                                        .totalCancelledBuildings)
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
                                            provider.totalBuildings.toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: black1111,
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
                        );
                      }),
                      sizedBoxHT10,
                      Consumer<SalesManagerHomeScreenProvider>(
                        builder: (context15, provider, _) {
                          var isWeb = MediaQuery.of(context).size.width > 600;
                          if (provider.pendingProgressItems.isEmpty ||
                              provider.cancelledProgressItems.isEmpty ||
                              provider.deliveredProgressItems.isEmpty) {
                            return Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                scale: 4.5);
                          }

                          return ListView.separated(
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                            itemCount: productType.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (_, index) {
                              if (provider.totalProgressItems[index] <= 0.0) {
                                return const SizedBox.shrink();
                              }

                              final currentDelivered =
                                  provider.deliveredProgressItems[index];
                              final currentCancelled =
                                  provider.cancelledProgressItems[index];
                              final currentPending =
                                  provider.pendingProgressItems[index];

                              return Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    // icon + label column
                                    SizedBox(
                                      width: 50,
                                      child: Column(
                                        children: [
                                          Image.asset(listItems[index],
                                              scale: isWeb ? 2.9 : 3.9,
                                              color: blue2C3F),
                                          const SizedBox(height: 3),
                                          Text(
                                            productType[index],
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: isWeb ? 10 : 7.34,
                                            ),
                                            maxLines: 1,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),

                                    // 3-column table
                                    Expanded(
                                      child: Table(
                                        border: TableBorder.all(
                                          color: Colors.grey.shade300,
                                          width: 1,
                                          borderRadius:
                                              BorderRadius.circular(4),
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
                                                padding:
                                                    const EdgeInsets.symmetric(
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
                                                padding:
                                                    const EdgeInsets.symmetric(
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
                                                padding:
                                                    const EdgeInsets.symmetric(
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
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 6),
                                                child: Text(
                                                  currentPending.toString(),
                                                  textAlign: TextAlign.center,
                                                  style: GoogleFonts.inter(
                                                    color: blue32AD,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: isWeb ? 14 : 12,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 6),
                                                child: Text(
                                                  currentDelivered.toString(),
                                                  textAlign: TextAlign.center,
                                                  style: GoogleFonts.inter(
                                                    color: green34C7,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: isWeb ? 14 : 12,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 6),
                                                child: Text(
                                                  currentCancelled.toString(),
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
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class GaugePainter extends CustomPainter {
  final double percentage;

  GaugePainter(this.percentage);

  @override
  void paint(Canvas canvas, Size size) {
    const double startAngle = pi; // 180 degrees (semi-circle start)
    const double sweepAngle = pi; // 180 degrees for the entire arc

    final Offset center = Offset(size.width / 2, size.height);
    final double radius = size.width / 2;

    // Background Arc (light blue)
    final Paint backgroundArc = Paint()
      ..color = const Color(0xFFBFE1FD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 55;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      backgroundArc,
    );

    // Foreground Arc (darker blue)
    final Paint foregroundArc = Paint()
      ..color = const Color(0xFF0071E3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 55;

    final double completedSweep = (sweepAngle * percentage) / 100;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      completedSweep,
      false,
      foregroundArc,
    );

    // Fixed Pointer – stays inside the arc (no right-side overflow)
    const double strokeWidth = 55.0;
    final double innerRadius = radius - strokeWidth / 2;
    final double outerRadius = radius + strokeWidth / 2;

    final double pointerAngle = startAngle + completedSweep;

    final Offset pointerStart = Offset(
      center.dx + innerRadius * cos(pointerAngle),
      center.dy + innerRadius * sin(pointerAngle),
    );

    final Offset pointerEnd = Offset(
      center.dx + outerRadius * cos(pointerAngle),
      center.dy + outerRadius * sin(pointerAngle),
    );

    final Paint pointerPaint = Paint()
      ..color = const Color(0xFFA9DFD8)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(pointerStart, pointerEnd, pointerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
