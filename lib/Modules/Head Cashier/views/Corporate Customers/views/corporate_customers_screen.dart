import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/abuDhabi_details_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/head_cashier_controllers.dart';

class CorporateCustomersScreen extends StatelessWidget {
  const CorporateCustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainPro = Provider.of<HeadCashierMainProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        return Container(
          height: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Corporate Customers',
                    fontSize: 16,
                    fontweight: wt500,
                  ),
                  InkWell(
                    onTap: () {
                      mainPro.poController.clear();
                      provider.showCorporateRequests();
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                      mainPro.fetchCorporateCustomersDateWiseRequests(firstDate, endDate);
                    },
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                          border: Border.all(color: blue3F9D, width: 1),
                          borderRadius: BorderRadius.circular(30)),
                      child: Row(
                        children: [
                          Image.asset(
                              'assets/finantialManager/corporaterequests.png',
                              scale: 4),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Corporate Requests',
                            fontSize: 14,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),

              Expanded(child: corporateCutomerList(context)),

              Consumer<HeadCashierMainProvider>(
                builder: (context, va, _) {
                  /// ❌ No pagination if no data
                  if (va.corporateDocCount <= 0) {
                    return const SizedBox();
                  }

                  /// 📄 Total pages
                  int totalPages =
                  (va.corporateDocCount / va.corporatePageSize).ceil();
                  if (totalPages < 1) totalPages = 1;

                  /// 🔢 Page range (1–10 style)
                  int startPage =
                  (va.corporateCurrentPageIndex + 1 - 4).clamp(1, totalPages);
                  int endPage =
                  (startPage + 9).clamp(startPage, totalPages);

                  return Container(
                    width: width,
                    height: height / 17,
                    padding: EdgeInsets.only(left: width / 185),
                    decoration: BoxDecoration(
                      color: clFFFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          offset: const Offset(0, -4),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: width / 10),

                        /// ⬅ BACK + PAGE NUMBERS + ➡ NEXT
                        Row(
                          children: [
                            /// ⬅ PREVIOUS
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                    va.corporateCurrentPageIndex <= 0
                                    ? null
                                    : () => va.fetchCorporateCustomerHeadAtPage(
                                  va.corporateCurrentPageIndex - 1,
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            /// 🔄 LOADER OR PAGE NUMBERS
                            if (va.isCorporateLoading)
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else
                              Row(
                                children: [
                                  for (int i = startPage; i <= endPage; i++)
                                    InkWell(
                                      onTap: () {
                                        if (va.corporateCurrentPageIndex + 1 != i) {
                                          va.fetchCorporateCustomerHeadAtPage(i - 1);
                                        }
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: width / 350),
                                        padding: EdgeInsets.all(width / 220),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            strokeAlign: 0.5,
                                            color: va.corporateCurrentPageIndex + 1 == i
                                                ? grey9B9B
                                                : Colors.transparent,
                                            width: 0.5,
                                          ),
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          '$i',
                                          style: TextStyle(
                                            color: va.corporateCurrentPageIndex + 1 == i
                                                ? cl000000
                                                : grey9B9B,
                                            fontSize: width / 125,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),

                            const SizedBox(width: 10),

                            /// ➡ NEXT
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                    (va.corporateCurrentPageIndex + 1) >=
                                        totalPages
                                    ? null
                                    : () => va.fetchCorporateCustomerHeadAtPage(
                                  va.corporateCurrentPageIndex + 1,
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: width / 10),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        );
      }),
    );
  }

}

class CorporateCustomersScreenBm extends StatefulWidget {
  final String regionId;
  final String? regionName;
  const CorporateCustomersScreenBm({
    super.key,
    required this.regionId,
    this.regionName,
  });

  @override
  State<CorporateCustomersScreenBm> createState() =>
      _CorporateCustomersScreenBmState();
}

class _CorporateCustomersScreenBmState
    extends State<CorporateCustomersScreenBm> {
  List<Map<String, String>> _assignedRegions = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';

  @override
  void initState() {
    super.initState();
    _selectedRegionId = widget.regionId;
    _selectedRegionName = widget.regionName ?? '';
    _loadAssignedRegions();
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId.isNotEmpty
          ? widget.regionId
          : (prefs.getString('regionId') ?? '');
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
        debugPrint("Error fetching regions in corporate_customers_screen: $e");
      }
    }

    List<Map<String, String>> regions = [];
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      final id =
          (i < ids.length && ids[i].trim().isNotEmpty) ? ids[i].trim() : name;
      regions.add({
        'name': name,
        'id': id,
      });
    }

    if (regions.isEmpty) {
      final fallbackName =
          widget.regionName ?? prefs.getString('region') ?? '';
      final fallbackId = widget.regionId.isNotEmpty
          ? widget.regionId
          : (prefs.getString('regionId') ?? '');
      if (fallbackName.isNotEmpty || fallbackId.isNotEmpty) {
        regions.add({
          'name': fallbackName.isNotEmpty ? fallbackName : fallbackId,
          'id': fallbackId.isNotEmpty ? fallbackId : fallbackName,
        });
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        if (_selectedRegionName.isEmpty && regions.isNotEmpty) {
          final match = regions.firstWhere(
            (r) =>
                (widget.regionId.isNotEmpty && r['id'] == widget.regionId) ||
                (widget.regionName != null &&
                    widget.regionName!.isNotEmpty &&
                    r['name'] == widget.regionName),
            orElse: () => regions.first,
          );
          _selectedRegionName = match['name'] ?? '';
          _selectedRegionId = match['id'] ?? '';
        }
      });
      if (_selectedRegionId.isNotEmpty) {
        _fetchData();
      }
    }
  }

  void _fetchData() {
    final mainPro =
        Provider.of<HeadCashierMainProvider>(context, listen: false);
    mainPro.clearCorporateSearch();
    mainPro.clearFiltersForPaymentStatus();
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    final regionToFetch =
        _selectedRegionId.isNotEmpty ? _selectedRegionId : widget.regionId;
    mainPro.fetchInitialCorporateCustomerBm(firstDate, endDate, regionToFetch);
  }

  Future<void> _onRegionSelected(Map<String, String> region) async {
    final newId = region['id'] ?? '';
    final newName = region['name'] ?? '';
    if (_selectedRegionId == newId && _selectedRegionName == newName) {
      return;
    }
    setState(() {
      _selectedRegionId = newId;
      _selectedRegionName = newName;
    });
    _fetchData();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final currentRegion =
        _selectedRegionId.isNotEmpty ? _selectedRegionId : widget.regionId;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        return Container(
          height: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Corporate Customers',
                    fontSize: 16,
                    fontweight: wt500,
                  ),
                ],
              ),
              sizedBoxHT10,
              if (_assignedRegions.isNotEmpty) ...[
                Container(
                  height: 50,
                  margin: const EdgeInsets.only(bottom: 10, left: 8, right: 8),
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
              ],
              sizedBoxHT5,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    width: width / 3.3,
                    height: height / 17,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFF9B9B9B).withOpacity(0.34),
                      ),
                    ),
                    child: Consumer<HeadCashierMainProvider>(
                      builder: (context, provider, child) {
                        return TextField(
                          onChanged: (value) {
                            provider.filterCorporateCustomers(value);
                          },
                          controller: provider.corporateSearchController,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search,
                                color: Colors.grey, size: 20),
                            suffixIcon: provider
                                        .filteredCorporateCustomerList.length !=
                                    provider.corporatesCustomerModelList.length
                                ? IconButton(
                                    icon: const Icon(Icons.close,
                                        color: Colors.grey, size: 20),
                                    onPressed: () {
                                      provider.clearCorporateSearch();
                                    },
                                  )
                                : null,
                            hintText: "Search Customer Name or Phone",
                            hintStyle: const TextStyle(
                                color: Colors.grey, fontSize: 13),
                            filled: true,
                            fillColor: Colors.transparent,
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 0, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Expanded(child: corporateCutomerListBm(context)),
              Consumer<HeadCashierMainProvider>(
                builder: (context, va, _) {
                  /// ❌ No pagination if no data
                  if (va.corporateDocCount <= 0) {
                    return const SizedBox();
                  }

                  /// 📄 Total pages
                  int totalPages =
                      (va.corporateDocCount / va.corporatePageSize).ceil();
                  if (totalPages < 1) totalPages = 1;

                  /// 🔢 Page range (1–10 style)
                  int startPage = (va.corporateCurrentPageIndex + 1 - 4)
                      .clamp(1, totalPages);
                  int endPage =
                      (startPage + 9).clamp(startPage, totalPages);

                  return Container(
                    width: width,
                    height: height / 17,
                    padding: EdgeInsets.only(left: width / 185),
                    decoration: BoxDecoration(
                      color: clFFFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          offset: const Offset(0, -4),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: width / 10),

                        /// ⬅ BACK + PAGE NUMBERS + ➡ NEXT
                        Row(
                          children: [
                            /// ⬅ PREVIOUS
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                        va.corporateCurrentPageIndex <= 0
                                    ? null
                                    : () =>
                                        va.fetchCorporateCustomerBmAtPage(
                                          va.corporateCurrentPageIndex - 1,
                                          currentRegion,
                                        ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            /// 🔄 LOADER OR PAGE NUMBERS
                            if (va.isCorporateLoading)
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20),
                                child: SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: CircularProgressIndicator(),
                                ),
                              )
                            else
                              Row(
                                children: [
                                  for (int i = startPage;
                                      i <= endPage;
                                      i++)
                                    InkWell(
                                      onTap: () {
                                        if (va.corporateCurrentPageIndex +
                                                1 !=
                                            i) {
                                          va.fetchCorporateCustomerBmAtPage(
                                              i - 1, currentRegion);
                                        }
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: width / 350),
                                        padding:
                                            EdgeInsets.all(width / 220),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            strokeAlign: 0.5,
                                            color: va.corporateCurrentPageIndex +
                                                        1 ==
                                                    i
                                                ? grey9B9B
                                                : Colors.transparent,
                                            width: 0.5,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          '$i',
                                          style: TextStyle(
                                            color: va.corporateCurrentPageIndex +
                                                        1 ==
                                                    i
                                                ? cl000000
                                                : grey9B9B,
                                            fontSize: width / 125,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),

                            const SizedBox(width: 10),

                            /// ➡ NEXT
                            SizedBox(
                              height: width / 50,
                              width: width / 50,
                              child: ElevatedButton(
                                onPressed: va.isCorporateLoading ||
                                        (va.corporateCurrentPageIndex + 1) >=
                                            totalPages
                                    ? null
                                    : () =>
                                        va.fetchCorporateCustomerBmAtPage(
                                          va.corporateCurrentPageIndex + 1,
                                          currentRegion,
                                        ),
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: cl000000,
                                  size: width / 142,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: width / 10),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        );
      }),
    );
  }
}
