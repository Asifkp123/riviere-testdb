import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Route/staticViewList.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../Providers/MainProvider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import 'normalViewList.dart';

class NormalAndStatic extends StatefulWidget {
  final String? regionId;
  final String? regionName;
  const NormalAndStatic({super.key, this.regionId, this.regionName});

  @override
  State<NormalAndStatic> createState() => _NormalAndStaticState();
}

class _NormalAndStaticState extends State<NormalAndStatic> {
  List<Map<String, String>> _assignedRegions = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';

  @override
  void initState() {
    super.initState();
    if (widget.regionId != null && widget.regionId!.isNotEmpty) {
      _selectedRegionId = widget.regionId!;
    }
    if (widget.regionName != null && widget.regionName!.isNotEmpty) {
      _selectedRegionName = widget.regionName!;
    }
    _loadAssignedRegions();
  }

  Future<void> _loadAssignedRegions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> names = prefs.getStringList('bmRegionNames') ?? [];
    List<String> ids = prefs.getStringList('bmRegionIds') ?? [];

    if (names.isEmpty) {
      final singleRegion = widget.regionName ?? prefs.getString('region') ?? '';
      final singleId = widget.regionId ?? prefs.getString('regionId') ?? '';
      if (singleRegion.isNotEmpty || singleId.isNotEmpty) {
        if (singleRegion.isNotEmpty) names = [singleRegion];
        if (singleId.isNotEmpty) ids = [singleId];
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
        print("Error fetching regions in NormalAndStatic: $e");
      }
    }

    List<Map<String, String>> regions = [];
    final Set<String> seenIds = {};
    for (int i = 0; i < names.length; i++) {
      final name = names[i].trim();
      final id = (i < ids.length && ids[i].trim().isNotEmpty) ? ids[i].trim() : name;
      if (name.isNotEmpty && !seenIds.contains(id)) {
        seenIds.add(id);
        regions.add({
          'name': name,
          'id': id,
        });
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegions = regions;
        if (regions.isNotEmpty) {
          final prefRegionId = prefs.getString('regionId') ?? '';
          final prefRegionName = prefs.getString('region') ?? '';
          final targetId = _selectedRegionId.isNotEmpty
              ? _selectedRegionId
              : ((widget.regionId != null && widget.regionId!.isNotEmpty)
                  ? widget.regionId!
                  : prefRegionId);
          final targetName = _selectedRegionName.isNotEmpty
              ? _selectedRegionName
              : ((widget.regionName != null && widget.regionName!.isNotEmpty)
                  ? widget.regionName!
                  : prefRegionName);

          final matchById = regions.firstWhere(
            (r) => (r['id']?.isNotEmpty ?? false) && r['id'] == targetId,
            orElse: () => {},
          );
          if (matchById.isNotEmpty) {
            _selectedRegionId = matchById['id'] ?? '';
            _selectedRegionName = matchById['name'] ?? '';
          } else {
            final matchByName = regions.firstWhere(
              (r) => (r['name']?.isNotEmpty ?? false) && r['name'] == targetName,
              orElse: () => {},
            );
            if (matchByName.isNotEmpty) {
              _selectedRegionId = matchByName['id'] ?? '';
              _selectedRegionName = matchByName['name'] ?? '';
            } else {
              _selectedRegionId = regions.first['id'] ?? '';
              _selectedRegionName = regions.first['name'] ?? '';
            }
          }
        }
      });

      _fetchRoutes();
    }
  }

  void _onRegionSelected(Map<String, String> region) {
    if (_selectedRegionId == region['id'] && _selectedRegionName == region['name']) {
      return;
    }
    setState(() {
      _selectedRegionName = region['name'] ?? '';
      _selectedRegionId = region['id'] ?? '';
    });
    _fetchRoutes();
  }

  void _fetchRoutes() {
    if (!mounted) return;
    final bmSalesProvider =
        Provider.of<BranchManagerSalesProvider>(context, listen: false);
    bmSalesProvider.fetchRegionWiseAll(regionId: _selectedRegionId);
  }

  Widget _buildRegionDropdown() {
    final List<Map<String, String>> dropdownRegions = [];
    final Set<String> seenIds = {};

    for (final r in _assignedRegions) {
      final id = r['id'] ?? '';
      final name = r['name'] ?? '';
      if (id.isNotEmpty && seenIds.add(id)) {
        dropdownRegions.add({'id': id, 'name': name.isNotEmpty ? name : id});
      }
    }

    if (_selectedRegionId.isNotEmpty && seenIds.add(_selectedRegionId)) {
      dropdownRegions.add({
        'id': _selectedRegionId,
        'name': _selectedRegionName.isNotEmpty
            ? _selectedRegionName
            : _selectedRegionId,
      });
    }

    final bool hasSelected =
        dropdownRegions.any((r) => r['id'] == _selectedRegionId);
    final String? currentValue =
        hasSelected && _selectedRegionId.isNotEmpty ? _selectedRegionId : null;

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: grey5454.withOpacity(0.2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.white,
          isExpanded: true,
          value: currentValue,
          hint: Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 18, color: grey5454),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _selectedRegionName.isNotEmpty
                      ? _selectedRegionName
                      : "Region",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: grey5454,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: grey5454,
            size: 20,
          ),
          
          borderRadius: BorderRadius.circular(14),
          items: dropdownRegions.map((region) {
            return DropdownMenuItem<String>(
              value: region['id'],
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 16, color: blue3F9D),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      region['name'] ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: black0000,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (String? newRegionId) {
            if (newRegionId != null) {
              final selected = dropdownRegions.firstWhere(
                (r) => r['id'] == newRegionId,
                orElse: () => {'id': newRegionId, 'name': newRegionId},
              );
              _onRegionSelected(selected);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<BranchProvider>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color:
                              CupertinoColors.inactiveGray.withOpacity(0.34)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 250,
                                  child: _buildRegionDropdown(),
                                ),
                                sizedBoxWT30,
                                Flexible(
                                  child: Consumer<BranchManagerSalesProvider>(
                                    builder: (context, data, child) {
                                      return Container(
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(17),
                                          border: Border.all(
                                              color: const Color(0xFF9B9B9B)
                                                  .withOpacity(0.23)),
                                        ),
                                        child: TextField(
                                          onChanged: (txt) {
                                            data.searchBranchRoutes(txt);
                                          },
                                          decoration: InputDecoration(
                                            prefixIcon: const Icon(Icons.search,
                                                color: grey9B9B, size: 20),
                                            hintText: "Search Route",
                                            hintStyle: const TextStyle(
                                                color: grey9B9B, fontSize: 16),
                                            filled: true,
                                            fillColor: Colors.transparent,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 0, horizontal: 16),
                                            alignLabelWithHint: true,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            normalViewList(context, branchValue, _selectedRegionId),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
    });
  }
}



class NormalAndStaticGM extends StatelessWidget {

  NormalAndStaticGM({super.key,});
  String selectedCategory = 'Normal View';

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<BranchProvider>(builder: (context, branchValue, child) {
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Consumer<MainProvider>(
                  builder: (context, regionProvider, child) {
                    if (regionProvider.isLoadingRegions) {
                      return Container(
                        height: 50,
                        margin: const EdgeInsets.symmetric(horizontal: 30),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(),
                      );
                    }

                    if (regionProvider.regions.isEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (!regionProvider.isLoadingRegions &&
                            regionProvider.regions.isEmpty) {
                          regionProvider.fetchRegionsForGM();
                        }
                      });
                      return const SizedBox(
                        height: 50,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    return Consumer<BranchManagerSalesProvider>(
                      builder: (context, routePro, child) {
                        return Container(
                          height: 50,
                          margin: const EdgeInsets.symmetric(horizontal: 17),
                          width: double.infinity,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Wrap(
                              spacing: 10.0,
                              runSpacing: 8.0,
                              alignment: WrapAlignment.start,
                              children: regionProvider.regions.map((region) {
                                final isSelected =
                                    routePro.selectedRegionNameForRoute ==
                                        region["name"];

                                return InkWell(
                                  hoverColor: Colors.transparent,
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  onTap: () async {
                                    routePro.selectRegionForRouteGM(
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
                                          color: isSelected
                                              ? blue3F9D
                                              : whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(14),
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
                                            color: isSelected
                                                ? whiteFFFF
                                                : grey5454,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8),
                                        child: Image.asset(
                                          "assets/images/location.png",
                                          color: isSelected
                                              ? blue3F9D
                                              : black1111,
                                          height: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color:
                              CupertinoColors.inactiveGray.withOpacity(0.34)),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Flexible(
                                //   child: SizedBox(
                                //       child: CustomToggleMissingExcess(
                                //     categories: const [
                                //       'Normal View',
                                //       'Static View'
                                //     ],
                                //     selectedCategory: selectedCategory,
                                //     selectedContainerColor:
                                //         blueECFF, // Your color constant
                                //     onCategorySelected: (category) {
                                //       branchValue
                                //           .setSelectedCategoryForNormalAndExcess(
                                //               category);
                                //     },
                                //     onToggleIndexChanged: (index) {
                                //       // Handle index change if needed
                                //       branchValue
                                //           .setPageIndexForNormalExcess(index);
                                //     },
                                //   )),
                                // ),
                                sizedBoxWT30,
                                Flexible(
                                  child: Consumer<BranchManagerSalesProvider>(
                                    builder: (context,data,child) {
                                      return Container(
                                        height: 48,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(17),
                                          border: Border.all(
                                              color: Color(0xFF9B9B9B)
                                                  .withOpacity(0.23)),
                                        ),
                                        child: TextField(
                                          onChanged: (txt){
                                            data.searchBranchRoutesGM(txt);
                                          },
                                          decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.search,
                                                color: grey9B9B, size: 20),
                                            hintText: "Search Route",
                                            hintStyle: TextStyle(
                                                color: grey9B9B, fontSize: 16),
                                            filled: true,
                                            fillColor: Colors.transparent,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 0, horizontal: 16),
                                            alignLabelWithHint: true,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              borderSide: BorderSide.none,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            normalViewListGM(context, branchValue,)
                            // branchValue.selectedCategoryForNormalExcess ==
                            //         "Normal View"
                            //     ? normalViewList(context, branchValue)
                            //     : staticList(context, allRows, allDays),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));
    });
  }
}

class CustomToggleMissingExcess extends StatefulWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color selectedContainerColor;

  const CustomToggleMissingExcess({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor = const Color(0xFF0095E5),
  }) : super(key: key);

  @override
  State<CustomToggleMissingExcess> createState() =>
      _CustomToggleMissingExcessState();
}

class _CustomToggleMissingExcessState extends State<CustomToggleMissingExcess> {
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      height: 45,
      decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: CupertinoColors.inactiveGray.withOpacity(0.45),
              width: 0.20)),
      child: Row(
        children: widget.categories.asMap().entries.map((entry) {
          final index = entry.key;
          final category = entry.value;
          final isSelected = _selectedCategory == category;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategory = category;
                });
                widget.onCategorySelected(category);
                widget.onToggleIndexChanged(index);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? widget.selectedContainerColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.black : grey5454,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
