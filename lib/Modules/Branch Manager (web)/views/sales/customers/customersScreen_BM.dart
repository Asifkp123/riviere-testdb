import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'activeCustomersScreen_BM.dart';
import 'inactiveCustomersScreen_BM.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomersScreenBm extends StatefulWidget {
  final String? regionId;
  final String? regionName;
  const CustomersScreenBm({super.key, this.regionId, this.regionName});

  @override
  State<CustomersScreenBm> createState() => _CustomersScreenBmState();
}

class _CustomersScreenBmState extends State<CustomersScreenBm> {
  List<String> _assignedRegionNames = [];
  List<String> _assignedRegionIds = [];
  String _selectedRegionId = '';
  bool _isLoadingRegions = true;
  int currentPage = 1;
  int rowsPerPage = 50;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final custCareProvider =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      custCareProvider.customerPageSize = rowsPerPage;
    });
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
        print("Error fetching regions in CustomersScreenBm: $e");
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
        _isLoadingRegions = false;
      });

      _fetchCustomersForSelectedRegion();
    }
  }

  void _fetchCustomersForSelectedRegion() {
    final provider2 = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final custCareProvider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    custCareProvider.customerPageSize = rowsPerPage;

    String currentStatus = provider2.currentCustomerTab == 'Active Customers'
        ? 'ACTIVE'
        : (provider2.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');

    custCareProvider.refreshBmViewCustomers(currentStatus,
        regionId: _selectedRegionId, context: context);
  }

  void _onRegionSelected(String id, String name) {
    setState(() {
      _selectedRegionId = id;
      currentPage = 1;
    });
    _fetchCustomersForSelectedRegion();
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        final custCareProvider =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        custCareProvider.customerPageSize = rowsPerPage;
        _fetchCustomersForSelectedRegion();
      }
    });
  }

  Widget _buildPaginationRow(CustomerCareWebMainProvider custCareProvider) {
    final provider2 = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final String currentStatus = provider2.currentCustomerTab == 'Active Customers'
        ? 'ACTIVE'
        : (provider2.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');

    final int effectivePageSize = rowsPerPage > 0
        ? rowsPerPage
        : (custCareProvider.customerPageSize > 0 ? custCareProvider.customerPageSize : 50);

    final int totalPages = custCareProvider.customerDocCount > 0
        ? (custCareProvider.customerDocCount / effectivePageSize).ceil()
        : 1;
    final int currentPg = custCareProvider.customerDocCount > 0
        ? (custCareProvider.customerCurrentPageIndex + 1).clamp(1, totalPages)
        : currentPage.clamp(1, totalPages);

    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: effectivePageSize,
      onPageChanged: (page) {
        if (custCareProvider.isLoading) return;
        setState(() {
          currentPage = page;
        });
        custCareProvider.customerPageSize = effectivePageSize;
        custCareProvider.fetchCustomersAtPageBranchWise(
            page - 1, context, currentStatus);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  Widget _buildRegionDropdown() {
    if (_isLoadingRegions) {
      return Container(
        height: 44,
        width: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.withOpacity(0.34)),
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
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.withOpacity(0.34)),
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
                  const Icon(Icons.location_on_outlined, size: 16, color: blue3F9D),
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
    var width = MediaQuery.of(context).size.width;

    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(width / 106.66),
            border: Border.all(color: whiteEBEB)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            children: [
              FilterButtons(
                selectedRegionId: _selectedRegionId,
                regionDropdown: _buildRegionDropdown(),
                onResetPage: () {
                  setState(() {
                    currentPage = 1;
                  });
                },
              ),
              Expanded(
                child: provider.currentCustomerTab == 'Active Customers'
                    ? const ActiveCustomersScreenBm()
                    : const InactiveCustomersScreenBm(),
              ),
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, custCareProvider, child) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: _buildPaginationRow(custCareProvider),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomersScreenGM extends StatefulWidget {
  const CustomersScreenGM({super.key});

  @override
  State<CustomersScreenGM> createState() => _CustomersScreenGMState();
}

class _CustomersScreenGMState extends State<CustomersScreenGM> {
  int currentPage = 1;
  int rowsPerPage = 50;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final custCareProvider =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      custCareProvider.customerPageSize = rowsPerPage;
    });
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        final provider =
            Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
        final custCareProvider =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        custCareProvider.customerPageSize = rowsPerPage;
        String currentStatus = provider.currentCustomerTab == 'Active Customers'
            ? 'ACTIVE'
            : (provider.currentCustomerTab == 'On Vacation'
                ? 'VACATION'
                : 'INACTIVE');
        custCareProvider.refreshBmViewCustomersGM(currentStatus,
            context: context);
      }
    });
  }

  Widget _buildPaginationRow(CustomerCareWebMainProvider custCareProvider) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final String currentStatus = provider.currentCustomerTab == 'Active Customers'
        ? 'ACTIVE'
        : (provider.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');

    final int effectivePageSize = rowsPerPage > 0
        ? rowsPerPage
        : (custCareProvider.customerPageSize > 0 ? custCareProvider.customerPageSize : 50);

    final int totalPages = custCareProvider.customerDocCount > 0
        ? (custCareProvider.customerDocCount / effectivePageSize).ceil()
        : 1;
    final int currentPg = custCareProvider.customerDocCount > 0
        ? (custCareProvider.customerCurrentPageIndex + 1).clamp(1, totalPages)
        : currentPage.clamp(1, totalPages);

    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: effectivePageSize,
      onPageChanged: (page) {
        if (custCareProvider.isLoading) return;
        setState(() {
          currentPage = page;
        });
        custCareProvider.customerPageSize = effectivePageSize;
        custCareProvider.fetchCustomersAtPageBranchWiseGM(
            page - 1, context, currentStatus);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(width / 106.66),
            border: Border.all(color: whiteEBEB)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
              children: [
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

                    return Consumer<CustomerCareWebMainProvider>(
                      builder: (context, custPro, child) {
                        return Container(
                          height: 50,
                          margin: const EdgeInsets.only(bottom: 16),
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
                                    custPro.selectedRegionNameForCustomerGM ==
                                        region["name"];

                                return InkWell(
                                  hoverColor: Colors.transparent,
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  onTap: () async {
                                    setState(() {
                                      currentPage = 1;
                                    });
                                    String currentStatus = provider
                                                .currentCustomerTab ==
                                            'Active Customers'
                                        ? 'ACTIVE'
                                        : (provider.currentCustomerTab ==
                                                'On Vacation'
                                            ? 'VACATION'
                                            : 'INACTIVE');

                                    custPro.selectRegionForCustomerGM(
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
                FilterButtonsGM(
                  onResetPage: () {
                    setState(() {
                      currentPage = 1;
                    });
                  },
                ),
                Expanded(
                  child: provider.currentCustomerTab == 'Active Customers'
                      ? const ActiveCustomersScreenGM()
                      : const InactiveCustomersScreenGM(),
                ),
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, custCareProvider, child) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: _buildPaginationRow(custCareProvider),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
  }
}

class FilterButtons extends StatelessWidget {
  final String? selectedRegionId;
  final Widget? regionDropdown;
  final VoidCallback? onResetPage;

  FilterButtons({
    Key? key,
    this.selectedRegionId,
    this.regionDropdown,
    this.onResetPage,
  }) : super(key: key);

  final List<String> categories = [
    'Active Customers',
    'Inactive Customers',
    'On Vacation',
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(width / 106.66),
              border: Border.all(color: whiteEBEB),
            ),
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context,value,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categories.map((category) {
                      // Determine the status for this tab
                      String statusForCount = category == 'Active Customers' ? 'ACTIVE' : category == 'On Vacation' ? 'VACATION' : 'INACTIVE';

                      return Flexible(
                        fit: FlexFit.tight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () {
                              final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              filterProvider.updateCustomerTab(category);
                              onResetPage?.call();

                              provider.refreshBmViewCustomers(statusForCount,
                                  regionId: selectedRegionId, context: context);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: height / 120),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: whiteEBEB,
                                    spreadRadius: 0.5,
                                    blurRadius: 1,
                                    offset: Offset(1, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(width / 192),
                                color: filterProvider.currentCustomerTab == category
                                    ? blue3F9D
                                    : whiteF3F3,
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                      text: category,
                                      fontSize: width / 130,
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteFFFF
                                          : black0000,
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(left: 10),
                                      decoration: BoxDecoration(
                                        color: filterProvider.currentCustomerTab == category
                                            ? whiteop2FF
                                            : whiteF5F5,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                                      child: Center(
                                        child: Text_Widget(
                                          text: (value.counts[statusForCount] ?? 0).toString(),
                                          fontSize: width / 130,
                                          color: filterProvider.currentCustomerTab == category
                                              ? whiteFFFF
                                              : black0000,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList()
,
                );
              }
            ),
          ),
        ),
        if (regionDropdown != null) ...[
          const SizedBox(width: 12),
          regionDropdown!,
        ],
        const SizedBox(
          width: 12,
        ),
        Expanded(
          flex: 2,
          child: Row(
            children: [
              Expanded(
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value,child) {
                    return Container(
                      height: height / 18,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border:
                            Border.all(color: Color(0xFF9B9B9B).withOpacity(0.20)),
                      ),
                      child: TextField(
                        controller: value.searchCustomerCtrl,
                        onSubmitted: (submittedVal) {
                          final currentStatus = filterProvider.currentCustomerTab == 'Active Customers'
                              ? 'ACTIVE'
                              : (filterProvider.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');
                          onResetPage?.call();
                          value.setSearchQuery(submittedVal);
                          value.refreshBmViewCustomers(currentStatus,
                              regionId: selectedRegionId, context: context);
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText:
                              "Search Name, Phone Number , ID, Building Name ",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
                          filled: true,
                          fillColor: Colors.transparent,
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
              const SizedBox(width: 8),
              Consumer<CustomerCareWebMainProvider>(
                builder: (context11,provider,child) {
                  return InkWell(
                    onTap: (){
                      final currentStatus = filterProvider.currentCustomerTab == 'Active Customers'
                          ? 'ACTIVE'
                          : (filterProvider.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');
                      onResetPage?.call();
                      provider.setSearchQuery(provider.searchCustomerCtrl.text);
                      provider.refreshBmViewCustomers(currentStatus,
                          regionId: selectedRegionId, context: context);
                    },
                    child: Container(
                      width: 35,
                      height: 35,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                    ),
                  );
                }
              ),
              const SizedBox(width: 5),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context11,provider,child) {
                    return InkWell(
                      onTap: (){
                        CustomerCareWebMainProvider provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                        DashboardScreenProviderForAdmin provider2 = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

                        onResetPage?.call();
                        provider2.updateCustomerTab('Active Customers');
                        provider.refreshBmViewCustomers('ACTIVE',
                            regionId: selectedRegionId, resetFilters: true, context: context);
                      },
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue3F9D,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
              ),
            ],
          ),
        ),
      ],
    );
  }
}
class FilterButtonsGM extends StatelessWidget {
  final VoidCallback? onResetPage;

  FilterButtonsGM({
    Key? key,
    this.onResetPage,
  }) : super(key: key);

  final List<String> categories = [
    'Active Customers',
    'Inactive Customers',
    'On Vacation',
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(width / 106.66),
              border: Border.all(color: whiteEBEB),
            ),
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context,value,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categories.map((category) {
                      // Determine the status for this tab
                      String statusForCount = category == 'Active Customers' ? 'ACTIVE' : category == 'On Vacation' ? 'VACATION' : 'INACTIVE';

                      return Flexible(
                        fit: FlexFit.tight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () {
                              final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              filterProvider.updateCustomerTab(category);
                              onResetPage?.call();

                              provider.refreshBmViewCustomersGM(statusForCount,
                                  context: context);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: height / 120),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: whiteEBEB,
                                    spreadRadius: 0.5,
                                    blurRadius: 1,
                                    offset: Offset(1, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(width / 192),
                                color: filterProvider.currentCustomerTab == category
                                    ? blue3F9D
                                    : whiteF3F3,

                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: Text_Widget(
                                      text: category,
                                      fontSize: width / 130,
                                      maxLine: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteFFFF
                                          : black0000,
                                    ),
                                  ),

                                  Container(
                                    margin: EdgeInsets.only(left: 10),
                                    decoration: BoxDecoration(
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteop2FF
                                          : whiteF5F5,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),

                                    child: Text_Widget(
                                      text: (value.counts[statusForCount] ?? 0).toString(),
                                      fontSize: width / 130,
                                      maxLine: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteFFFF
                                          : black0000,
                                    ),
                                  ),
                                ],
                              ),

                            ),
                          ),
                        ),
                      );
                    }).toList()
,
                );
              }
            ),
          ),
        ),
        SizedBox(
          width: 30,
        ),
        Flexible(
          child: Row(
            children: [
              Expanded(
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value,child) {
                    return Container(
                      // width: width / 2.99,
                      height: height / 18,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border:
                            Border.all(color: Color(0xFF9B9B9B).withOpacity(0.20)),
                      ),
                      child: TextField(
                        controller: value.searchCustomerCtrl,
                        onSubmitted: (submittedVal) {
                          final currentStatus = filterProvider.currentCustomerTab == 'Active Customers'
                              ? 'ACTIVE'
                              : (filterProvider.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');
                          onResetPage?.call();
                          value.setSearchQuery(submittedVal);
                          value.refreshBmViewCustomersGM(currentStatus,
                              context: context);
                        },
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText:
                              "Search Name, Phone Number , ID, Building Name ",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
                          filled: true,
                          fillColor: Colors.transparent,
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
              Consumer<CustomerCareWebMainProvider>(
                builder: (context11,provider,child) {
                  return InkWell(
                    onTap: (){
                      final currentStatus = filterProvider.currentCustomerTab == 'Active Customers'
                          ? 'ACTIVE'
                          : (filterProvider.currentCustomerTab == 'On Vacation' ? 'VACATION' : 'INACTIVE');
                      onResetPage?.call();
                      provider.setSearchQuery(provider.searchCustomerCtrl.text);
                      provider.refreshBmViewCustomersGM(currentStatus,
                          context: context);
                    },
                    child: Container(
                      // margin: EdgeInsets.only(top: 10),
                      width: 35,
                      height: 35,
                      // padding: EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                    ),
                  );
                }
              ),
              SizedBox(width: 5,),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context11,provider,child) {
                    return InkWell(
                      onTap: (){
                        CustomerCareWebMainProvider provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                        DashboardScreenProviderForAdmin provider2 = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

                        onResetPage?.call();
                        provider2.updateCustomerTab('Active Customers');
                        provider.refreshBmViewCustomersGM('ACTIVE',
                            resetFilters: true, context: context);
                      },
                      child: Container(
                        // margin: EdgeInsets.only(top: 10),
                        width: 35,
                        height: 35,
                        // padding: EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue3F9D,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
              ),
              SizedBox(width: 5,),

            ],
          ),
        ),
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final FontWeight? fontweight;
  final String text1;
  final double radius;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  double? width2;
  double? height;
  double? fontSize;

  CustomButton({
    Key? key,
    required this.text,
    required this.text1,
    required this.radius,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width2,
    this.height,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentCustomerTab == text
                  ? Row(
                      children: [
                        Image(
                          image: AssetImage('assets/web/icons/documentSign.png'),
                          width: width / 180,
                          color: whiteFFFF,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3),
                          child: CircleAvatar(
                            backgroundColor: white24,
                            radius: radius,
                            child: Text_Widget(
                              text: text1,
                              fontSize: fontSize ?? font13,
                              color: textColor,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Text_Widget(
                      text: text,
                      fontSize: fontSize ?? font13,
                      fontweight: fontweight,
                      color: textColor,
                    ),
            ],
          );
        }),
      ),
    );
  }
}
