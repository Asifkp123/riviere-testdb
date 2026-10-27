import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../Branch Controller/branchProvider.dart';
import '../Provider/branchManager_sales_provider.dart';
import 'Widgets/salesManActiveList.dart';
import 'Widgets/salesManInactiveList.dart';
import 'Widgets/salesManLeaveList.dart';
import 'Widgets/salesManVacationList.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SalesMenToggle extends StatefulWidget {
  final String? regionId;
  final String? regionName;
  const SalesMenToggle({super.key, this.regionId, this.regionName});

  @override
  State<SalesMenToggle> createState() => _SalesMenToggleState();
}

class _SalesMenToggleState extends State<SalesMenToggle> {
  int selectedIndex = 0;
  List<String> _assignedRegionNames = [];
  List<String> _assignedRegionIds = [];
  String _selectedRegionId = '';
  String _selectedRegionName = '';
  bool _isLoadingRegions = true;

  @override
  void initState() {
    super.initState();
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
        print("Error fetching regions in SalesMenToggle: $e");
      }
    }

    String initialId = widget.regionId ?? prefs.getString('regionId') ?? '';
    String initialName = widget.regionName ?? prefs.getString('region') ?? '';

    if (initialId.isEmpty && ids.isNotEmpty) {
      initialId = ids.first;
      initialName = names.isNotEmpty ? names.first : '';
    } else if (initialName.isEmpty && names.isNotEmpty) {
      int idx = ids.indexOf(initialId);
      if (idx != -1 && idx < names.length) {
        initialName = names[idx];
      } else {
        initialName = names.first;
      }
    }

    if (mounted) {
      setState(() {
        _assignedRegionNames = names;
        _assignedRegionIds = ids;
        _selectedRegionId = initialId;
        _selectedRegionName = initialName;
        _isLoadingRegions = false;
      });

      _fetchDataForSelectedRegion();
    }
  }

  void _fetchDataForSelectedRegion() {
    final branchController = Provider.of<BranchProvider>(context, listen: false);
    final bmSalesProvider = Provider.of<BranchManagerSalesProvider>(context, listen: false);

    String status = 'ACTIVE';
    if (branchController.selectedSalesmenBmIndex == 1) {
      status = 'VACATION';
    } else if (branchController.selectedSalesmenBmIndex == 2) {
      status = 'INACTIVE';
    }

    bmSalesProvider.fetchBranchWiseSalesMan(status, regionId: _selectedRegionId);
  }

  void _onRegionSelected(String id, String name) {
    setState(() {
      _selectedRegionId = id;
      _selectedRegionName = name;
    });
    _fetchDataForSelectedRegion();
  }

  Widget _buildRegionDropdown() {
    if (_isLoadingRegions) {
      return Container(
        height: 48,
        width: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.34)),
        ),
        child: const Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (_assignedRegionIds.isEmpty) {
      return const SizedBox();
    }

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.34)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          dropdownColor: Colors.white,
          value: _assignedRegionIds.contains(_selectedRegionId)
              ? _selectedRegionId
              : (_assignedRegionIds.isNotEmpty ? _assignedRegionIds.first : null),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.black87),
          elevation: 2,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          onChanged: (String? newId) {
            if (newId != null && newId != _selectedRegionId) {
              int index = _assignedRegionIds.indexOf(newId);
              String newName = (index != -1 && index < _assignedRegionNames.length)
                  ? _assignedRegionNames[index]
                  : '';
              _onRegionSelected(newId, newName);
            }
          },
          items: List.generate(_assignedRegionIds.length, (index) {
            final id = _assignedRegionIds[index];
            final name = index < _assignedRegionNames.length
                ? _assignedRegionNames[index]
                : id;
            return DropdownMenuItem<String>(
              value: id,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on_outlined, size: 16, color: Color(0xFF3F51B5)),
                  const SizedBox(width: 6),
                  Text(
                    name,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                height: 55,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34))),
                                child: Center(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          0,
                                          'Active',
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          1,
                                          'Vacation',
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          2,
                                          'Inactive',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _buildRegionDropdown(),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: Consumer<BranchManagerSalesProvider>(
                                builder: (context, value, child) {
                                  return Container(
                                    height: 55,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: const Color(0xFF9B9B9B).withOpacity(0.20),
                                      ),
                                    ),
                                    child: TextField(
                                      onChanged: (txt) {
                                        value.searchBranchSalesMan(txt);
                                      },
                                      decoration: InputDecoration(
                                        prefixIcon: const Icon(Icons.search,
                                            color: grey9B9B, size: 20),
                                        hintText: "Search Name, EMP ID",
                                        hintStyle: const TextStyle(
                                            color: grey9B9B, fontSize: 14),
                                        contentPadding: const EdgeInsets.symmetric(
                                            vertical: 0, horizontal: 16),
                                        alignLabelWithHint: true,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(30),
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
                        sizedBoxHT12,
                        Text(
                          "Salesmen",
                          style: GoogleFonts.poppins(
                            fontSize: font14,
                            fontWeight: wt500,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Consumer<BranchProvider>(
                            builder: (context, branchController, _) {
                          final selectedIndex =
                              branchController.selectedSalesmenBmIndex;
                          if (selectedIndex == 0) {
                            return SalesMenBuildActiveGrid(context);
                          } else if (selectedIndex == 1) {
                            return SalesMenbuildVacationGrid(context);
                          } else if (selectedIndex == 2) {
                            return SalesMenBuildInactiveGrid(context);
                          }
                          return const SizedBox();
                        }),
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
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final branchController = Provider.of<BranchProvider>(context);
    final isSelected = branchController.selectedSalesmenBmIndex == index;
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);
    return GestureDetector(
      onTap: () {
        branchController.updateSelectedSalesmenBmIndex(index);
        String status = _getStatusFromText(text);
        bmSalesProvider.fetchBranchWiseSalesMan(status, regionId: _selectedRegionId);
      },
      child: Container(
        height: 37,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14),
            ),
            const SizedBox(width: 8),
            Consumer<BranchManagerSalesProvider>(
              builder: (context, value, child) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withOpacity(0.2)
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    value.countMap[_getStatusFromText(text)].toString(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
class SalesMenToggleGM extends StatelessWidget {
  SalesMenToggleGM({super.key});

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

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
                  builder: (context, bmPro, child) {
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
                                bmPro.selectedRegionNameForSalesMan ==
                                    region["name"];

                            return InkWell(
                              hoverColor: Colors.transparent,
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              onTap: () async {
                                final branchController =
                                    Provider.of<BranchProvider>(context,
                                        listen: false);
                                String currentStatus = branchController
                                            .selectedSalesmenBmIndex ==
                                        0
                                    ? 'ACTIVE'
                                    : (branchController
                                                .selectedSalesmenBmIndex ==
                                            1
                                        ? 'VACATION'
                                        : 'INACTIVE');

                                bmPro.selectRegionForSalesManGM(
                                  region["name"]!,
                                  region["id"]!,
                                  currentStatus,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    decoration: BoxDecoration(
                                      color:
                                          isSelected ? blue3F9D : whiteFFFF,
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
                                    padding: const EdgeInsets.only(left: 8),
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
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
              child: Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                height: 55,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34))),
                                child: Center(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          0,
                                          'Active',
                                          count: 50,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          1,
                                          'Vacation',
                                          count: 50,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: _buildToggleButton(
                                          context,
                                          2,
                                          'Inactive',
                                          count: 50,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Consumer<BranchManagerSalesProvider>(
                                builder: (context,value,child) {
                                  return Container(
                                    height: height / 15,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xFF9B9B9B).withOpacity(0.20),
                                      ),
                                    ),
                                    child: TextField(
                                      controller: value.salesManSearchController,
                                      onChanged: (txt){
                                        value.searchBranchSalesManGM(txt);
                                      },
                                      decoration: InputDecoration(
                                        prefixIcon: Icon(Icons.search,
                                            color: grey9B9B, size: 20),
                                        hintText: "Search Name, EMP ID",
                                        hintStyle: TextStyle(
                                            color: grey9B9B, fontSize: 14),
                                        contentPadding: const EdgeInsets.symmetric(
                                            vertical: 0, horizontal: 16),
                                        alignLabelWithHint: true,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(30),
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
                        sizedBoxHT12,
                        Text(
                          "Salesmen",
                          style: GoogleFonts.poppins(
                            fontSize: font14,
                            fontWeight: wt500,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Consumer<BranchProvider>(
                            builder: (context, branchController, _) {
                          final selectedIndex =
                              branchController.selectedSalesmenBmIndex;
                          if (selectedIndex == 0) {
                            return SalesMenBuildActiveGridgm(context);
                          } else if (selectedIndex == 1) {
                            return SalesMenbuildVacationGrid(context);
                          } else if (selectedIndex == 2) {
                            return SalesMenBuildInactiveGridgm(context);
                          }
                          return const SizedBox();
                        }),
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
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    final branchController = Provider.of<BranchProvider>(context);
    final isSelected = branchController.selectedSalesmenBmIndex == index;
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);
    return GestureDetector(
      onTap: () {
        bmSalesProvider.salesManSearchController.clear();
        branchController.updateSelectedSalesmenBmIndex(index);
        String status=_getStatusFromText(text);
        bmSalesProvider.fetchBranchWiseSalesManGM(status);

      },
      child: Container(
        height: 37,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14),
            ),

              const SizedBox(width: 8),
              Consumer<BranchManagerSalesProvider>(
                builder: (context,value,child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(0.2)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      value.countMap[_getStatusFromText(text)].toString(),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
              ),
          ],
        ),
      ),
    );
  }
}
String _getStatusFromText(String text) {
  switch (text) {
    case 'Active':
      return 'ACTIVE';
    case 'Vacation':
      return 'VACATION';
    case 'Inactive':
      return 'INACTIVE';
    default:
      return 'ACTIVE';
  }
}
