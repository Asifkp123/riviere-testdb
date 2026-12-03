import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/widgets/PhoneOrderContainer.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/widgets/Total%20Raised%20Tickets%20Container.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/widgets/datePickerHeaderSection.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/widgets/graphSection.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../Providers/branch_manager_provider.dart';
import '../EnquiriesScreen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';

class Product {
  final String image;
  final String text;
  final String count;
  final double amount;

  const Product({
    required this.image,
    required this.text,
    required this.count,
    required this.amount,
  });
}

final List<Product> petBottlesData = [
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '220 ml x 1 Carton',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '330 ml x 24 Pcs',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '500 ml x 24 Pcs',
    count: '4000',
    amount: 2000,
  ),
  const Product(
    image: 'assets/petBottles/petBottle.png',
    text: '1.5 Ltr x 12 Pcs',
    count: '4000',
    amount: 2000,
  ),
];

final List<Product> accessoriesData = [
  const Product(
    image: 'assets/hot&Cool Dispenser.png',
    text: 'Hot & Cool Dispenser',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/bottleRak.png',
    text: 'Bottle Rak',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/icons/miniwaterdispenser.png',
    text: 'Mini Water Dispenser',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/manual pump.png',
    text: 'Manual Pump',
    count: '350',
    amount: 2000,
  ),
  const Product(
    image: 'assets/Tissue.png',
    text: 'Tissue 1*5 150 double ply',
    count: '350',
    amount: 2000,
  ),
];

class HomeScreenForBranchManager extends StatefulWidget {
  final String? regionId;
  final String? regionName;

  const HomeScreenForBranchManager({super.key, this.regionId, this.regionName});

  @override 
  State<HomeScreenForBranchManager> createState() => _HomeScreenForBranchManagerState();
}

class _HomeScreenForBranchManagerState extends State<HomeScreenForBranchManager> {
  String _selectedRegionId = '';
  String _selectedRegionName = '';
  List<Map<String, String>> _assignedRegions = [];

  List<String> images = ["assets/images/notePad.png"];
  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'Phone Orders',
    'PetBottles'
  ];

  @override
  void initState() {
    super.initState();
    _selectedRegionId = widget.regionId ?? '';
    _selectedRegionName = widget.regionName ?? '';
    _loadAssignedRegions();
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId ?? prefs.getString('regionId') ?? '';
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
        print("Error fetching regions in homeScreen: $e");
      }
    }

    List<Map<String, String>> regions = [];
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      final id = (i < ids.length && ids[i].trim().isNotEmpty) ? ids[i].trim() : name;
      regions.add({
        'name': name,
        'id': id,
      });
    }

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        if (_selectedRegionName.isEmpty && regions.isNotEmpty) {
          _selectedRegionName = regions.first['name'] ?? '';
          _selectedRegionId = regions.first['id'] ?? '';
        }
      });
      if (_selectedRegionId.isNotEmpty) {
        final branchProvider = Provider.of<BranchManagerProvider>(context, listen: false);
        final bmSalesPro = Provider.of<BranchManagerSalesProvider>(context, listen: false);
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

        branchProvider.fetchCurrentStockStatus(
          regionId: _selectedRegionId,
          regionName: _selectedRegionName,
        );
        branchProvider.fetchManagerSalesReport(_selectedRegionId, firstDate, endDate);
        bmSalesPro.getDashBoardCountRegionWise(regionId: _selectedRegionId);
        bmSalesPro.fetchProductSalesAmount(
          regionId: _selectedRegionId,
          regionName: _selectedRegionName,
          startDate: firstDate,
          endDate: endDate,
        );
      }
    }
  }

  void _onRegionSelected(Map<String, String> region) async {
    if (_selectedRegionId == region['id'] && _selectedRegionName == region['name']) {
      return;
    }
    setState(() {
      _selectedRegionName = region['name'] ?? '';
      _selectedRegionId = region['id'] ?? '';
    });

    final bmSalesPro = Provider.of<BranchManagerSalesProvider>(context, listen: false);
    final branchProvider = Provider.of<BranchManagerProvider>(context, listen: false);

    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

    // Instant switch: If all components are already cached for this region, load in 0ms without blocking modal
    final bool isCountCached = bmSalesPro.hasCachedDashBoardCount(_selectedRegionId);
    final bool isStockCached = branchProvider.hasCachedStockStatus(_selectedRegionId);
    final bool isSalesCached = branchProvider.hasCachedSalesReport(_selectedRegionId, firstDate, endDate);

    if (isCountCached && isStockCached && isSalesCached) {
      bmSalesPro.getDashBoardCountRegionWise(regionId: _selectedRegionId);
      branchProvider.fetchCurrentStockStatus(
        regionId: _selectedRegionId,
        regionName: _selectedRegionName,
      );
      branchProvider.fetchManagerSalesReport(_selectedRegionId, firstDate, endDate);
      bmSalesPro.fetchProductSalesAmount(
        regionId: _selectedRegionId,
        regionName: _selectedRegionName,
        startDate: firstDate,
        endDate: endDate,
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      await Future.wait([
        bmSalesPro.getDashBoardCountRegionWise(regionId: _selectedRegionId),
        branchProvider.fetchCurrentStockStatus(
          regionId: _selectedRegionId,
          regionName: _selectedRegionName,
        ),
        branchProvider.fetchManagerSalesReport(_selectedRegionId, firstDate, endDate),
      ]);
      // Background non-blocking sync for product sales amount
      bmSalesPro.fetchProductSalesAmount(
        regionId: _selectedRegionId,
        regionName: _selectedRegionName,
        startDate: firstDate,
        endDate: endDate,
      );
    } catch (e) {
      debugPrint("Error loading region data: $e");
    } finally {
      if (mounted) Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer3<MainProvider,BranchManagerProvider,BranchManagerSalesProvider>(
      builder: (context, mainPro,value, bmSalesPro,child) {
        return Consumer<BranchProvider>(builder: (context, branchValue, child) {
          return LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
            return Scaffold(
              backgroundColor: whiteFFFF,
              body: Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        width: width,
                        height: height,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                                color: CupertinoColors.inactiveGray
                                    .withOpacity(0.30),
                                width: 1)),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_assignedRegions.isNotEmpty) ...[
                                  Container(
                                    height: 50,
                                    margin: const EdgeInsets.only(bottom: 15, left: 8, right: 8),
                                    width: double.infinity,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      physics: const AlwaysScrollableScrollPhysics(),
                                      child: Wrap(
                                        spacing: 10.0,
                                        runSpacing: 8.0,
                                        alignment: WrapAlignment.start,
                                        children: _assignedRegions.map((region) {
                                          final isSelected = _selectedRegionName == region["name"];

                                          return InkWell(
                                            onTap: () => _onRegionSelected(region),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                                  decoration: BoxDecoration(
                                                    color: isSelected ? blue3F9D : whiteFFFF,
                                                    borderRadius: BorderRadius.circular(14),
                                                    border: Border.all(
                                                      color: isSelected ? blue3F9D : grey5454.withOpacity(0.3),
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
                                ],
                                Consumer2< SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
                                    builder: (context55,  managerPro,homePro, _) {
                                      return


                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8),
                                          child: Container(
                                            width: double.infinity,
                                            height: 400,
                                            decoration: BoxDecoration(
                                              image: const DecorationImage(
                                                  image: AssetImage("assets/graph.png"),
                                                  fit: BoxFit.cover,
                                                  opacity: 0.93
                                              ),
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Center(
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.white.withOpacity(0.9),
                                                  foregroundColor: Colors.blue.shade800,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                                ),
                                                onPressed: () async {
                                                  String regionID = _selectedRegionId.isNotEmpty
                                                      ? _selectedRegionId
                                                      : (widget.regionId ?? '');
                                                  if (regionID.isEmpty) {
                                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                                    regionID = prefs.getString('regionId') ?? '';
                                                  }
                                                  showDialog(
                                                    context: context,
                                                    barrierDismissible: false,
                                                    builder: (_) => Center(
                                                      child:CircularProgressIndicator(),
                                                    ),
                                                  );

                                                  SalesManagerHomeScreenProvider smHomePro =
                                                  Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
                                                  SalesManagerMainProvider smMainPro =
                                                  Provider.of<SalesManagerMainProvider>(context, listen: false);

                                                  DateTime day = DateTime.now();
                                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                  DateTime endDate =
                                                  firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                  smHomePro.updateSelectedDate(day);
                                                  smMainPro.setCurrentDate(day);
                                                  await smHomePro.fetchTodayDeliveriesCountBM(regionID, firstDate, endDate);

                                                  if (context.mounted) Navigator.of(context).pop();
                                                  provider.showTodaysSalesOverviewScreen(regionID);
                                                },

                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Image.asset(
                                                      "assets/salesicon.png",
                                                      height: 24,
                                                      width: 24,
                                                      color: blue3F9D,
                                                      colorBlendMode: BlendMode.srcIn,
                                                    ),

                                                    const SizedBox(width: 8),
                                                    const Text(
                                                      "Sales overview",
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.w600,
                                                        fontSize: 16,
                                                        color: blue3F9D,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    const Icon(Icons.arrow_forward_ios, size: 18,color:blue3F9D,),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );


                                    }
                                ),

                                sizedBoxHT18,
                                Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              final effectiveRegionId = _selectedRegionId.isNotEmpty
                                                  ? _selectedRegionId
                                                  : (widget.regionId ?? '');
                                              provider.showNewCustomerScreen(
                                                Provider.of<BranchManagerSalesProvider>(context, listen: false),
                                                regionId: effectiveRegionId,
                                                regionName: _selectedRegionName,
                                              );
                                              //callNext(const AssignedToMeScreen(), context);
                                            },
                                            child: Container(
                                              width: 150,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.34),
                                                      width: 1)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/web/icons/activeCustomers.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        bmSalesPro.branchRouteHomeDashBordMap['NEW CUSTOMER'].toString()??"",
                                                        style:
                                                            GoogleFonts.inter(
                                                          color: black1111,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      Text("New Customer",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: grey5454,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 10,
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT15,
                                        Consumer2<SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
                                            builder: (context58,salesManagerPro,smpro,child) {
                                            return Expanded(
                                              child: InkWell(
                                                onTap: () {

                                                  DateTime day = salesManagerPro.homeSelectedDate;
                                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                  final effectiveRegionId = _selectedRegionId.isNotEmpty ? _selectedRegionId : (widget.regionId ?? '');
                                                  salesManagerPro.clearEnquiryFilters(effectiveRegionId);
                                                  salesManagerPro.fetchEnquiriesPaginated(effectiveRegionId, isRefresh: true);
                                                  provider.showNewEnqu(
                                                    regionId: effectiveRegionId,
                                                    regionName: _selectedRegionName,
                                                  );
                                                  // callNext(NewEnqueryScrennBM(addedRegion:effectiveRegionId), context);
                                                },
                                                child: Container(
                                                  width: 150,
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 12),
                                                  decoration: BoxDecoration(
                                                      color: Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(10),
                                                      border: Border.all(
                                                          color: CupertinoColors
                                                              .inactiveGray
                                                              .withOpacity(0.34),
                                                          width: 1)),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.center,
                                                    children: [
                                                      Image.asset(
                                                        "assets/web/icons/person3.png",
                                                        scale: 4,
                                                      ),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                              bmSalesPro.branchRouteHomeDashBordMap['ENQUIRIES'].toString()??"",
                                                              style:
                                                                  GoogleFonts.inter(
                                                                color: black1111,
                                                                fontWeight:
                                                                    FontWeight.w600,
                                                                fontSize: 16,
                                                              )),
                                                          Text("Enquiries",
                                                              style:
                                                                  GoogleFonts.inter(
                                                                color: grey5454,
                                                                fontWeight:
                                                                    FontWeight.w500,
                                                                fontSize: 10,
                                                              )),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                        ),
                                        sizedBoxWT15,
                                        Expanded(
                                          child: InkWell(
                                            onTap: () async {
                                              final dateProvider =Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);
                                              final smPro =Provider.of<SalesManagerMainProvider>(context, listen: false);
                                              final mainpro =Provider.of<MainProvider>(context, listen: false);
                                              smPro.selectRouteNumber("All");
                                              DateTime now = DateTime.now();
                                              dateProvider.initializeServiceAgreementDate(now);
                                              DateTime firstDate = DateTime(now.year, now.month, now.day);
                                              DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                              smPro.selectedRoute="All";
                                              final effectiveRegionId = _selectedRegionId.isNotEmpty ? _selectedRegionId : (widget.regionId ?? '');
                                              smPro.fetchSalesManagerRoutes(effectiveRegionId);
                                              mainpro.fetchServiceAgreementsForSalesManager(
                                                effectiveRegionId,
                                                "NEW",
                                                firstDate,
                                                endDate,
                                              );
                                              provider.showServiceAgreementScreen(effectiveRegionId,'','','home',);
                                              // callNext(const AssignedToMeScreen(), context);
                                            },
                                            child: Container(
                                              width: 150,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.34),
                                                      width: 1)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/images/notePad.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                          bmSalesPro.branchRouteHomeDashBordMap['SERVICE AGREEMENTS'].toString()??"",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: black1111,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 16,
                                                          )),
                                                      Text("Service Agreement",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: grey5454,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 10,
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT15,
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              final salesManagerPro =Provider.of<BranchManagerProvider>(context, listen: false);
                                              final effectiveRegionId = _selectedRegionId.isNotEmpty
                                                  ? _selectedRegionId
                                                  : ((widget.regionId != null && widget.regionId!.isNotEmpty)
                                                      ? widget.regionId!
                                                      : _selectedRegionName);
                                              provider.showMissingAdjustmentScreen(effectiveRegionId, "", "home", _selectedRegionName);
                                              DateTime day = DateTime.now();
                                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                              salesManagerPro.clearMissingControllers();
                                              salesManagerPro.clearExcessControllers();
                                              salesManagerPro.fetchRoutesForMissing(regionId: effectiveRegionId, regionName: _selectedRegionName);
                                              salesManagerPro.resetShortageToDefault();
                                              salesManagerPro.setRouteCategoryForMissingOrExcessAdjust("Missing");
                                              salesManagerPro.fetchMissingProductsRegion(firstDate,endDate,effectiveRegionId,"All","Pending");
                                              salesManagerPro.fetchMissingCountsRegion(firstDate,endDate,effectiveRegionId,'All');                                   },
                                            child: Container(
                                              width: 150,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 12),
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.34),
                                                      width: 1)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/images/playlist_add_check.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                          bmSalesPro.branchRouteHomeDashBordMap["SHORTAGE_OR_EXCESS"].toString()??"",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: black1111,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 16,
                                                          )),
                                                      Text("Missing Adjustment",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: grey5454,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 10,
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT15,
                                        Consumer3<SalesManagerMainProvider,SaleReportScreenProvider,SalesManProvider>(
                                            builder: (context33,smMainPro,salesReportPro,salesmanPro,child) {
                                            return Expanded(
                                              child: InkWell(
                                                onTap: () {
                                                  final effectiveRegionId = _selectedRegionId.isNotEmpty ? _selectedRegionId : (widget.regionId ?? '');
                                                  final effectiveRegionName = _selectedRegionName.isNotEmpty ? _selectedRegionName : (widget.regionName ?? '');
                                                  print("regionname."+effectiveRegionName);
                                                  smMainPro.selectRouteNumber("All");
                                                  smMainPro.getSalesManagerRoutesAndExecutives(effectiveRegionId);
                                                  provider.showProductWiseSalesReportScreen(effectiveRegionId,effectiveRegionName,"",'','');
                                                  DateTime day = DateTime.now();
                                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                  smMainPro.setSalesReportFromDate(day);
                                                  smMainPro.setSalesReportToDate(day);
                                                  smMainPro.fetchProductSalesReportForSmAllData(regionId: effectiveRegionId, startDate: firstDate, endDate: endDate,regionName: effectiveRegionName);

                                                },
                                                child: Container(
                                                  width: 155,
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 12),
                                                  decoration: BoxDecoration(
                                                      color: Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(10),
                                                      border: Border.all(
                                                          color: CupertinoColors
                                                              .inactiveGray
                                                              .withOpacity(0.34),
                                                          width: 1)),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.center,
                                                    children: [
                                                      Image.asset(
                                                        "assets/web/icons/Product Sale.png",
                                                        scale: 4,
                                                      ),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                              "${bmSalesPro.branchRouteHomeDashBordMap['TOTAL SALES AMOUNT']} AED",
                                                              style:
                                                                  GoogleFonts.inter(
                                                                color: black1111,
                                                                fontWeight:
                                                                    FontWeight.w600,
                                                                fontSize: 16,
                                                              )),
                                                          Text(
                                                              "Product Sales Report ",
                                                              style:
                                                                  GoogleFonts.inter(
                                                                color: grey5454,
                                                                fontWeight:
                                                                    FontWeight.w500,
                                                                fontSize: 10,
                                                              )),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                        ),
                                      ],
                                    ) //Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceEvenly,
                                    //   children: [
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //     sizedBoxWT10,
                                    //     Expanded(
                                    //       child:
                                    //     ),
                                    //   ],
                                    // ),
                                    ),
                                sizedBoxHT16,
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Text(
                                    "Accounts",
                                    style: TextStyle(
                                        fontWeight: wt500,
                                        fontSize: font14,
                                        color: Colors.black),
                                  ),
                                ),
                                sizedBoxHT10,
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child:
                                        // InkWell(
                                        //   onTap: () {
                                        //     // provider.showTotalSalesAmountScreen();
                                        //   },)
                                        Container(
                                          width: width,
                                          height: 80,
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              value.isFetchingSalesReport
                                                  ? const SizedBox(
                                                      height: 38,
                                                      width: 38,
                                                      child: Center(
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2.5,
                                                          color: blue2C3F,
                                                        ),
                                                      ),
                                                    )
                                                  : Text(
                                                      "${value.totalSalesAmount.toStringAsFixed(2)} AED",

                                                      style: GoogleFonts.inter(
                                                        color: blue2C3F,
                                                        fontSize: font32,
                                                        fontWeight: FontWeight.w800,
                                                      ),
                                                    ),
                                              Text("Total Sales Amount",
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight:
                                                        FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        flex: 2,
                                        child:
                                        // InkWell(
                                        //   onTap: () {
                                        //     // provider.showTotalReceivedScreen();
                                        //   },)
                                        Container(
                                          width: width,
                                          height: 80,
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              value.isFetchingSalesReport
                                                  ? const SizedBox(
                                                      height: 38,
                                                      width: 38,
                                                      child: Center(
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2.5,
                                                          color: Colors.green,
                                                        ),
                                                      ),
                                                    )
                                                  : Text(
                                                      "${value.finalReceivedAmount.toStringAsFixed(2)} AED",
                                                      style: GoogleFonts.inter(
                                                        color: Colors.green,
                                                        fontSize: font32,
                                                        fontWeight: FontWeight.w800,
                                                      ),
                                                    ),
                                              Text(
                                                  "Total Received Amount",
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight:
                                                        FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT10,
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _selectedRegionName.isNotEmpty
                                            ? "Store ($_selectedRegionName)"
                                            : "Store",
                                        style: TextStyle(
                                            fontSize: font14,
                                            fontWeight: wt600,
                                            color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT10,
                                value.isLoadingCurrent?
                                Center(
                                  child: AnimatedTextKit(
                                    animatedTexts: [
                                      ScaleAnimatedText(
                                        "Loading stock inventory....",
                                        textStyle: TextStyle(
                                          fontSize: 24.0,
                                          color: Colors.black,
                                          decoration: TextDecoration.none,
                                        ),
                                      ),
                                    ],
                                    pause: const Duration(milliseconds: 500),
                                    displayFullTextOnTap: true,
                                    stopPauseOnTap: true,
                                  ),
                                )
                                    :
                                value.errorMessage.isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                                        child: Center(
                                          child: Text(
                                            value.errorMessage,
                                            style: GoogleFonts.inter(
                                              fontSize: 14,
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      )
                                    :
                                Consumer<BranchManagerProvider>(
                                    builder:  (context, inventoryProvider, child) {

                                      int totalBottles = inventoryProvider.fiveGallonData['filled']! +
                                          inventoryProvider.fiveGallonData['empty']!;
                                      // +
                                      // inventoryProvider.fiveGallonData['damaged']!;

                                      return Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                        child: Column(
                                          children: [
                                            // sizedBoxHT25,
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12, vertical:5),
                                              width: width,
                                              decoration: BoxDecoration(
                                                // border: Border.all(color: greyEBEB),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  children: [
                                                    ConstrainedBox(
                                                      constraints: BoxConstraints(
                                                          maxWidth:
                                                          width),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Bottlestatus_Web(
                                                              showDamagedSection: true,
                                                              title: '5 Gallon Bottles - $totalBottles',
                                                              filledCount: inventoryProvider.fiveGallonData['filled'].toString(),
                                                              emptyCount: inventoryProvider.fiveGallonData['empty'].toString(),
                                                              damagedCount: inventoryProvider.fiveGallonData['damageRemaining'].toString(),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                          // border: Border.all(color: greyEBEB)
                                                        ),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text_Widget(
                                                              text: 'Pet Bottles',
                                                              color: black1111,
                                                              fontweight: FontWeight.w600,
                                                              fontSize: font14,
                                                            ),
                                                          ),
                                                          inventoryProvider.petBottlesData.isEmpty
                                                              ? const Padding(
                                                            padding: EdgeInsets.all(10),
                                                            child: Text('No Pet Bottles Available'),
                                                          )
                                                              :
                                                          ListView.builder(
                                                            itemCount: inventoryProvider.petBottlesData.length,
                                                            shrinkWrap: true,
                                                            physics: const NeverScrollableScrollPhysics(),
                                                            itemBuilder: (BuildContext context, int index) {
                                                              String productId = inventoryProvider.petBottlesData.keys.elementAt(index);
                                                              Map<String, dynamic> petBottleItem = inventoryProvider.petBottlesData[productId]!;

                                                              return _buildItemContainer(width, height, petBottleItem,);
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                          // border: Border.all(color: greyEBEB)
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text_Widget(
                                                              text: 'Accessories',
                                                              color: black1111,
                                                              fontweight: FontWeight.w600,
                                                              fontSize: font14,
                                                            ),
                                                          ),
                                                          inventoryProvider.accessoriesData.isEmpty
                                                              ? const Padding(
                                                            padding: EdgeInsets.all(10),
                                                            child: Text('No Accessories Available'),
                                                          )
                                                              :
                                                          ListView.builder(
                                                            itemCount: inventoryProvider.accessoriesData.length,
                                                            shrinkWrap: true,
                                                            physics: const NeverScrollableScrollPhysics(),
                                                            itemBuilder: (BuildContext context, int index) {
                                                              String productId = inventoryProvider.accessoriesData.keys.elementAt(index);
                                                              Map<String, dynamic> accessoryItem = inventoryProvider.accessoriesData[productId]!;
                                                              return _buildItemContainer(width, height, accessoryItem,);
                                                            },
                                                          ),
                                                          Container(
                                                            decoration: BoxDecoration(
                                                                // border: Border.all(color: greyEBEB)
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Padding(
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Text_Widget(
                                                                    text: 'Others',
                                                                    color: black1111,
                                                                    fontweight: FontWeight.w600,
                                                                    fontSize: font14,
                                                                  ),
                                                                ),
                                                                inventoryProvider.othersData.isEmpty
                                                                    ? const Padding(
                                                                  padding: EdgeInsets.all(10),
                                                                  child: Text('No others Available'),
                                                                )
                                                                    :
                                                                ListView.builder(
                                                                  itemCount: inventoryProvider.othersData.length,
                                                                  shrinkWrap: true,
                                                                  physics: const NeverScrollableScrollPhysics(),
                                                                  itemBuilder: (BuildContext context, int index) {
                                                                    String productId = inventoryProvider.othersData.keys.elementAt(index);
                                                                    Map<String, dynamic> petBottleItem = inventoryProvider.othersData[productId]!;

                                                                    return _buildItemContainer(width, height, petBottleItem,);
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    sizedBoxHT10,
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      );

                                    }
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        });
      },
    );
  }
}

Widget _buildMainContent(BuildContext context, double width, double height) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      children: [
        // _buildDateSelection(context, width, height),
        const SizedBox(height: 20),
        _buildProductList(width, height),
      ],
    ),
  );
}

Widget _buildProductList(double width, double height) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: width / 80,
      vertical: width / 80,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      children: [
        _buildProductSection(
          title: "Five Gallon Bottle",
          products: [
            const Product(
              image: 'assets/bottle_Img.png',
              text: 'Five Gallon Bottle',
              count: '2000',
              amount: 40000,
            ),
          ],
          width: width,
          height: height,
        ),
        const SizedBox(height: 15),
        _buildProductSection(
          title: "Pet Bottles",
          products: petBottlesData,
          width: width,
          height: height,
        ),
        const SizedBox(height: 15),
        _buildProductSection(
          title: "Accessories",
          products: accessoriesData,
          width: width,
          height: height,
        ),
      ],
    ),
  );
}

Widget _buildProductSection({
  required String title,
  required List<Product> products,
  required double width,
  required double height,
}) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: Colors.white,
      border: Border.all(color: const Color(0xFFEBEBEB)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(),
        const SizedBox(height: 10),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          itemBuilder: (context, index) => _buildProductRow(
            product: products[index],
            width: width,
            height: height,
          ),
        ),
      ],
    ),
  );
}

Widget _buildSectionHeader() {
  return Row(
    children: [
      Expanded(
        flex: 2,
        child: Text('Product',
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Color(0xFF545454),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            )),
      ),
      Expanded(
        child: Center(
          child: Text('Quantity',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
      ),
      Expanded(
        child: Align(
          alignment: Alignment.centerRight,
          child: Text('Amount',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
      ),
    ],
  );
}

Widget _buildProductRow({
  required Product product,
  required double width,
  required double height,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              _buildProductImage(
                product.image,
                width: width,
                height: height,
              ),
              Text(product.text,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: Text(product.count,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text('${product.amount.toStringAsFixed(0)} AED',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
      ],
    ),
  );
}

Widget _buildProductImage(
  String image, {
  required double width,
  required double height,
}) {
  return Container(
    height: height / 19,
    width: width / 20,
    margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D0D0D0D),
          blurRadius: 1,
          spreadRadius: 1,
        ),
      ],
      color: Colors.white,
    ),
    child: Image.asset(
      image,
      fit: BoxFit.contain,
    ),
  );
}

Widget _buildToggleButton(BuildContext context, int index, String text,
    {int? count}) {
  final generalController = Provider.of<BranchProvider>(context);
  final isSelected = generalController.selectedToggleIndex == index;

  return GestureDetector(
    onTap: () {
      generalController.updateToggleIndex(index);
    },
    child: Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          // Display count only if it's selected
          if (isSelected && count != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

class Bottlestatus_Web extends StatelessWidget {
  final String title;
  final String filledCount;
  final String emptyCount;
  final String damagedCount;
  final bool? showDamagedSection;
  const Bottlestatus_Web(
      {super.key,
        required this.title,
        required this.filledCount,
        required this.emptyCount,
        required this.damagedCount,
        this.showDamagedSection});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      width: width / 2,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      //margin: const EdgeInsets.symmetric(horizontal: 16,),
      decoration: BoxDecoration(
          color: blue4E9E,
          borderRadius: BorderRadius.circular(17),
          image: const DecorationImage(
            image: AssetImage('assets/bottleStatusBG_Img.png'),
            fit: BoxFit.cover,
          )),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            color: whiteFFFF,
            fontSize: width / 80,
            fontweight: wt600,
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 14.2,
                        child: const Image(
                            image: AssetImage('assets/bottleFilled_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: filledCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Filled',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 16,
                        child: const Image(
                            image: AssetImage('assets/bottleEmpty_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: emptyCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Empty',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              showDamagedSection == true
                  ? SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 14.2,
                        child: const Image(
                            image: AssetImage(
                                'assets/bottleDamage_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: damagedCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Damaged',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
                  : SizedBox()
            ],
          )
        ],
      ),
    );
  }
}

Widget _buildItemContainer(double width, double height, Map<String, dynamic> item) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    margin: const EdgeInsets.symmetric(vertical: 5),
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: whiteFFFF,
    ),
    child: Row(
      children: [
        Container(
          height: height / 19,
          width: 50,
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: grey0D0D,
                blurRadius: 1,
                spreadRadius: 1,
              ),
            ],
            color: whiteFFFF,
          ),
          child: _buildProductImageBM(item['imageUrl']),
        ),
        Text_Widget(
          text: item['productName'],
          fontSize: font14,
        ),
        const Spacer(),
        Text_Widget(
          text: item['quantity'].toString(),
          fontSize: font16,
          fontweight: wt600,
        ),
      ],
    ),
  );
}
Widget _buildProductImageBM(String? imageUrl) {

  if (imageUrl != null && imageUrl.isNotEmpty) {
    String corsProxyUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$imageUrl';

    return Container(
      width: 50,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          corsProxyUrl,
          scale: 10,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            return Container(
              color: Colors.grey[200],
              child: const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[100],
              child: Image.asset(
                'assets/bottle_Img.png',
                fit: BoxFit.contain,
              ),
            );
          },
        ),
      ),
    );
  } else {
    return Image.asset(
      'assets/bottle_Img.png',
      fit: BoxFit.contain,
    );
  }
}
