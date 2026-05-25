import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/Route_Controllers.dart';
import 'package:riviere/Modules/Sales Manager (web)/controllers/salesManagerWebProvider.dart';
import 'package:riviere/Modules/SalesManager/modalClass/Focrequest.dart';
import 'package:riviere/Modules/SalesManager/modalClass/MissingAndExcessModel.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

class FocRequestsWebScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;

  const FocRequestsWebScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
  });

  @override
  State<FocRequestsWebScreen> createState() => _FocRequestsWebScreenState();
}

class _FocRequestsWebScreenState extends State<FocRequestsWebScreen> {
  String _selectedSubTab = 'Pending'; // Pending, Approved, Rejected

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesManagerPro =
          Provider.of<SalesManagerWebProvider>(context, listen: false);
      salesManagerPro.setSelectedFocType('FOC');
      salesManagerPro.selectRouteNumber("All",
          displayName: 'All', type: 'route');
      salesManagerPro.getSalesManagerRoutesAndExecutives(widget.addedRegionId);
      salesManagerPro.fetchFOCRequestOverView(widget.addedRegion);
      _fetchDataForCategory(_selectedSubTab);
    });
  }

  void _fetchDataForCategory(String subTab) {
    final salesManagerPro =
        Provider.of<SalesManagerWebProvider>(context, listen: false);
    salesManagerPro.setLoading(true);
    salesManagerPro.clearFocData();
    salesManagerPro.errorMessage = '';

    DateTime? fromDate = salesManagerPro.salesReportFromDateTime;
    DateTime? toDate = salesManagerPro.salesReportToDateTime;
    DateTime day = DateTime.now();
    DateTime firstDate = fromDate ?? DateTime(day.year, day.month, day.day);
    DateTime endDate = toDate ??
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    if (salesManagerPro.selectedFocType == 'MARKETING_FOC') {
      salesManagerPro.fetchMarketingFOCStatusWiseData(
        widget.addedRegion,
        subTab.toUpperCase(),
        firstDate,
        endDate,
        context,
      );
    } else if (salesManagerPro.selectedFocType == 'PETBOTTLE_FOC') {
      salesManagerPro.fetchPetBottleFOCStatusWiseData(
        widget.addedRegion,
        subTab.toUpperCase(),
        firstDate,
        endDate,
        context,
      );
    } else {
      salesManagerPro.fetchFOCStatusWiseData(
        widget.addedRegion,
        subTab.toUpperCase(),
        firstDate,
        endDate,
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: Appbar_Widget(
        title: "FOC Requests Approval",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // FOC Overview Panel
              Consumer<SalesManagerWebProvider>(
                builder: (context, pro, _) {
                  final pending = pro.focRequestOverViewList
                      .where((e) => e.status == 'PENDING')
                      .length;
                  final approved = pro.focRequestOverViewList
                      .where((e) => e.status == 'APPROVED')
                      .length;
                  final rejected = pro.focRequestOverViewList
                      .where((e) => e.status == 'REJECTED')
                      .length;

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C4BA6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildOverviewCol(
                            "Pending Requests", pending.toString()),
                        const SizedBox(width: 8),
                        _buildOverviewCol("Approved", approved.toString()),
                        const SizedBox(width: 8),
                        _buildOverviewCol("Rejected", rejected.toString()),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Filter Controls: FOC Types Selection
              Consumer<SalesManagerWebProvider>(
                builder: (context, salesManagerPro, _) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFocTypeButton(
                            "Standard FOC", 'FOC', salesManagerPro),
                        const SizedBox(width: 8),
                        _buildFocTypeButton(
                            "Marketing FOC", 'MARKETING_FOC', salesManagerPro),
                        const SizedBox(width: 8),
                        _buildFocTypeButton(
                            "Pet Bottle FOC", 'PETBOTTLE_FOC', salesManagerPro),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // Sub tabs: Pending, Approved, Rejected
              Row(
                children: [
                  _buildSubTabButton('Pending'),
                  const SizedBox(width: 8),
                  _buildSubTabButton('Approved'),
                  const SizedBox(width: 8),
                  _buildSubTabButton('Rejected'),
                ],
              ),
              const SizedBox(height: 16),

              // Dynamic Search & Date Picker
              _buildFilterSection(isDesktop),
              const SizedBox(height: 20),

              // Request list grid
              Expanded(
                child: Consumer2<SalesManagerWebProvider, RouteProvider>(
                  builder: (context, val, routePro, _) {
                    if (val.isLoading) {
                      return const Center(
                          child: CircularProgressIndicator(
                              color: Color(0xFF2C4BA6)));
                    }
                    if (val.originalList.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.folder_open,
                                size: 64, color: Color(0xFF94A3B8)),
                            const SizedBox(height: 12),
                            Text(
                              "No FOC Requests Found",
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF64748B)),
                            ),
                            Text(
                              "Try relaxing filters or shifting dates.",
                              style: GoogleFonts.poppins(
                                  fontSize: 13, color: const Color(0xFF94A3B8)),
                            ),
                          ],
                        ),
                      );
                    }
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isDesktop ? 2 : 1,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: isDesktop ? 1.6 : 1.15,
                      ),
                      itemCount: val.originalList.length,
                      itemBuilder: (context, index) {
                        final item = val.originalList[index];
                        return _buildFocDetailCard(
                          context: context,
                          customerType: item,
                          index: index,
                          routeProvider: routePro,
                          salesManagerPro: val,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewCol(String title, String count) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
              color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          count,
          style: GoogleFonts.poppins(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _buildFocTypeButton(
      String title, String type, SalesManagerWebProvider pro) {
    final isSelected = pro.selectedFocType == type;
    return InkWell(
      onTap: () {
        pro.setSelectedFocType(type);
        pro.selectRouteNumber("All", displayName: 'All', type: 'route');
        _fetchDataForCategory(_selectedSubTab);
        pro.fetchFOCRequestOverView(widget.addedRegion);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2C4BA6) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF2C4BA6)),
        ),
        child: Text(
          title,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.white : const Color(0xFF2C4BA6),
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildSubTabButton(String tab) {
    final isSelected = _selectedSubTab == tab;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedSubTab = tab;
          });
          _fetchDataForCategory(tab);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color:
                isSelected ? const Color(0xFF10B981) : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              tab,
              style: GoogleFonts.poppins(
                color: isSelected ? Colors.white : const Color(0xFF475569),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterSection(bool isDesktop) {
    final salesManagerPro = Provider.of<SalesManagerWebProvider>(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.01),
              blurRadius: 6,
              spreadRadius: 1)
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Autocomplete<RouteOrExecutiveModel>(
                    optionsBuilder: (TextEditingValue textEditingValue) {
                      final pattern = textEditingValue.text.toLowerCase();
                      if (pattern.isEmpty ||
                          pattern ==
                              salesManagerPro.selectedRoute.toLowerCase()) {
                        return salesManagerPro.combinedRouteAndStaffList;
                      }
                      return salesManagerPro.combinedRouteAndStaffList
                          .where((item) =>
                              item.displayName.toLowerCase().contains(pattern))
                          .toList();
                    },
                    displayStringForOption: (RouteOrExecutiveModel option) =>
                        option.displayName,
                    fieldViewBuilder:
                        (context, controller, focusNode, onFieldSubmitted) {
                      if (controller.text != salesManagerPro.selectedName) {
                        controller.text =
                            salesManagerPro.selectedName.isNotEmpty
                                ? salesManagerPro.selectedName
                                : '';
                      }
                      return TextField(
                        controller: controller,
                        focusNode: focusNode,
                        style: GoogleFonts.poppins(fontSize: 13),
                        onTap: () {
                          if (controller.text == salesManagerPro.selectedName) {
                            controller.clear();
                          }
                        },
                        decoration: const InputDecoration(
                          hintText: "Route / Executive",
                          border: InputBorder.none,
                          suffixIcon: Icon(Icons.arrow_drop_down),
                        ),
                      );
                    },
                    onSelected: (RouteOrExecutiveModel suggestion) {
                      if (suggestion.type == 'route') {
                        salesManagerPro.selectRouteNumber(
                            suggestion.displayName,
                            type: suggestion.type,
                            displayName: suggestion.displayName);
                        salesManagerPro.reloadFOCData(
                            widget.addedRegion,
                            suggestion.displayName,
                            suggestion.type,
                            _selectedSubTab.toUpperCase(),
                            context);
                      } else {
                        salesManagerPro.selectRouteNumber(suggestion.id,
                            type: suggestion.type,
                            displayName: suggestion.displayName);
                        salesManagerPro.reloadFOCData(
                            widget.addedRegion,
                            suggestion.id,
                            suggestion.type,
                            _selectedSubTab.toUpperCase(),
                            context);
                      }
                      FocusScope.of(context).unfocus();
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildDatePicker(
                  title: salesManagerPro.salesReportFromDate.isNotEmpty
                      ? salesManagerPro.salesReportFromDate
                      : "From Date",
                  onTap: () {
                    selectDateDialogue(
                      context: context,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(2015),
                      initialDate: DateTime.now(),
                      iconColor: const Color(0xFF2C4BA6),
                      onDateSelected: (DateTime date) {
                        salesManagerPro.setSalesReportFromDate(date);
                        _triggerDataFetch();
                      },
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDatePicker(
                  title: salesManagerPro.salesReportToDate.isNotEmpty
                      ? salesManagerPro.salesReportToDate
                      : "To Date",
                  onTap: () {
                    selectDateDialogue(
                      context: context,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(2015),
                      initialDate: DateTime.now(),
                      iconColor: const Color(0xFF2C4BA6),
                      onDateSelected: (DateTime date) {
                        salesManagerPro.setSalesReportToDate(date);
                        _triggerDataFetch();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDatePicker(
      {required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCBD5E1)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: GoogleFonts.poppins(
                    fontSize: 12, color: const Color(0xFF334155))),
            const Icon(Icons.calendar_month_outlined,
                size: 16, color: Color(0xFF2C4BA6)),
          ],
        ),
      ),
    );
  }

  void _triggerDataFetch() {
    final salesManagerPro =
        Provider.of<SalesManagerWebProvider>(context, listen: false);
    if (salesManagerPro.salesReportFromDateTime != null &&
        salesManagerPro.salesReportToDateTime != null) {
      _fetchDataForCategory(_selectedSubTab);
    }
  }

  Widget _buildFocDetailCard({
    required BuildContext context,
    required FOCCombinedModel customerType,
    required int index,
    required RouteProvider routeProvider,
    required SalesManagerWebProvider salesManagerPro,
  }) {
    final homePro =
        Provider.of<SalesManagerWebProvider>(context, listen: false);
    final isPending = _selectedSubTab == 'Pending';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              spreadRadius: 1)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  customerType.customerCategory ?? 'Residence',
                  style: GoogleFonts.poppins(
                      color: const Color(0xFF3B82F6),
                      fontWeight: FontWeight.w600,
                      fontSize: 11),
                ),
              ),
              Text(
                (isPending
                            ? customerType.addedDate
                            : customerType.requestedDate)
                        ?.toString() ??
                    '',
                style: GoogleFonts.poppins(
                    fontSize: 11, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            customerType.buildingName ?? 'Unknown Building',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: const Color(0xFF1E293B)),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.pin_drop, size: 14, color: Color(0xFF94A3B8)),
              const SizedBox(width: 4),
              Text(
                "Room: ${customerType.roomNumber} | Floor: ${customerType.floorNumber} | Route: ${customerType.routeNumber}",
                style: GoogleFonts.poppins(
                    fontSize: 12, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // FOC products or quantity selector
          if (customerType.petBottleProducts != null &&
              customerType.petBottleProducts!.isNotEmpty) ...[
            Text(
              "Pet Bottle Products:",
              style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2C4BA6)),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                children: customerType.petBottleProducts!.entries.map((entry) {
                  final key = entry.key;
                  final data = entry.value as Map<String, dynamic>;
                  final currentQty =
                      routeProvider.petBottleFocCounts[index]?[key] ?? 0;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(data['NAME'] ?? key,
                            style: GoogleFonts.poppins(fontSize: 11)),
                        if (isPending)
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline,
                                    size: 18),
                                onPressed: () => routeProvider
                                    .decrementPetBottleFoc(index, key),
                              ),
                              Text(currentQty.toString(),
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline,
                                    size: 18),
                                onPressed: () => routeProvider
                                    .incrementPetBottleFoc(index, key),
                              ),
                            ],
                          )
                        else
                          Text("Qty: ${data['FOC_QUANTITY'] ?? 0}",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ] else ...[
            Expanded(
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Gallons Requested: ",
                      style: GoogleFonts.poppins(
                          fontSize: 13, color: const Color(0xFF475569)),
                    ),
                    if (isPending)
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline,
                                color: Color(0xFFEF4444)),
                            onPressed: () =>
                                routeProvider.decrementMissingFoc(index),
                          ),
                          Text(
                            (index < routeProvider.valuesMissingCountFoc.length
                                    ? routeProvider.valuesMissingCountFoc[index]
                                    : 0)
                                .toString(),
                            style: GoogleFonts.poppins(
                                fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline,
                                color: Color(0xFF10B981)),
                            onPressed: () =>
                                routeProvider.incrementMissingFoc(index),
                          ),
                        ],
                      )
                    else
                      Text(
                        customerType.numberOfBottles.toString(),
                        style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1E293B)),
                      ),
                  ],
                ),
              ),
            ),
          ],

          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Added By: ${customerType.addedByName ?? 'N/A'}",
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: const Color(0xFF64748B))),
              if (customerType.remarks != null &&
                  customerType.remarks!.isNotEmpty)
                Text("Remarks: ${customerType.remarks}",
                    style:
                        GoogleFonts.poppins(fontSize: 11, color: Colors.red)),
            ],
          ),

          if (isPending) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: () async {
                      final confirm =
                          await _showActionConfirm(context, "reject");
                      if (confirm == true) {
                        Map<String, dynamic>? updatedPetBottleProducts;
                        if (customerType.petBottleProducts != null) {
                          updatedPetBottleProducts = {};
                          customerType.petBottleProducts!.forEach((key, value) {
                            final currentQty =
                                routeProvider.petBottleFocCounts[index]?[key] ??
                                    0;
                            final data = Map<String, dynamic>.from(
                                value as Map<String, dynamic>);
                            data['FOC_QUANTITY'] = currentQty;
                            data['FOC_APPROVAL_STATUS'] = 'REJECTED';
                            updatedPetBottleProducts![key] = data;
                          });
                        }
                        await salesManagerPro.changeStatusOfFocReject(
                          customerType.enquiryId ?? "",
                          customerType.id.toString(),
                          widget.addedById,
                          widget.addedByName,
                          widget.addedByPhone,
                          updatedPetBottleProducts,
                        );
                        homePro.clearApprovalStatus(customerType.id.toString());
                        _fetchDataForCategory(_selectedSubTab);
                      }
                    },
                    child: Text("Reject",
                        style: GoogleFonts.poppins(
                            color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: () async {
                      final confirm =
                          await _showActionConfirm(context, "approve");
                      if (confirm == true) {
                        final updatedCount =
                            index < routeProvider.valuesMissingCountFoc.length
                                ? routeProvider.valuesMissingCountFoc[index]
                                : 0;
                        Map<String, dynamic>? updatedPetBottleProducts;
                        if (customerType.petBottleProducts != null) {
                          updatedPetBottleProducts = {};
                          customerType.petBottleProducts!.forEach((key, value) {
                            final currentQty =
                                routeProvider.petBottleFocCounts[index]?[key] ??
                                    0;
                            final data = Map<String, dynamic>.from(
                                value as Map<String, dynamic>);
                            data['FOC_QUANTITY'] = currentQty;
                            data['FOC_APPROVAL_STATUS'] = 'APPROVED';
                            updatedPetBottleProducts![key] = data;
                          });
                        }
                        homePro
                            .toggleApprovalStatus(customerType.id.toString());
                        await salesManagerPro.changeStatusOfFocPending(
                          customerType.enquiryId ?? "",
                          customerType.id.toString(),
                          widget.addedById,
                          widget.addedByName,
                          widget.addedByPhone,
                          context,
                          widget.addedRegion,
                          updatedCount,
                          customerType.customerId ?? "",
                          customerType.requestFrom ?? "",
                          updatedPetBottleProducts: updatedPetBottleProducts,
                        );
                        await salesManagerPro.removeApprovedItem(
                            customerType.id.toString(), index, context);
                        homePro.clearApprovalStatus(customerType.id.toString());
                        _fetchDataForCategory(_selectedSubTab);
                      }
                    },
                    child: Text("Approve",
                        style: GoogleFonts.poppins(
                            color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<bool?> _showActionConfirm(BuildContext context, String action) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          "Confirm ${action.toUpperCase()}",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        content: Text("Are you sure you want to $action this FOC request?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: action == 'approve'
                    ? const Color(0xFF10B981)
                    : const Color(0xFFEF4444)),
            onPressed: () => Navigator.pop(context, true),
            child: Text("Confirm", style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
