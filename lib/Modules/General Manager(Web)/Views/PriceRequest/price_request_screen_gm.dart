import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Models/PriceRequestModelGM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

export 'package:riviere/Modules/General%20Manager(Web)/Models/PriceRequestModelGM.dart';

class PriceRequestScreenGM extends StatelessWidget {
  const PriceRequestScreenGM({super.key});

  void _handleStatusChange(
      BuildContext context, PriceRequestItemGM item, String newStatus) {
    final isApprove = newStatus == 'Approved';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          '$newStatus Price Request',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Are you sure you want to ${isApprove ? 'approve' : 'reject'} this price request for ${item.customerName}?',
          style: GoogleFonts.poppins(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: GoogleFonts.poppins(color: grey5454)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isApprove ? green34C7 : redFF3010,
              foregroundColor: whiteFFFF,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              context
                  .read<GeneralProvider>()
                  .updateGmPriceRequestStatus(item.id, newStatus);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Price request for ${item.customerName} ${isApprove ? "approved successfully" : "rejected"}.',
                    style: GoogleFonts.poppins(),
                  ),
                  backgroundColor: isApprove ? green34C7 : redFF3010,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(isApprove ? 'Approve' : 'Reject',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    double width = 170,
    bool isLoading = false,
  }) {
    if (isLoading) {
      return Container(
        width: width,
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: whiteF7F7,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: greyEBEB),
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
            ),
            const SizedBox(width: 8),
            Text('Loading...',
                style: GoogleFonts.poppins(fontSize: 12, color: grey5454)),
          ],
        ),
      );
    }

    return Container(
      width: width,
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: whiteF7F7,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: greyEBEB),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isDense: true,
          isExpanded: true,
          dropdownColor: whiteFFFF,
          borderRadius: BorderRadius.circular(8),
          value: items.contains(value) ? value : null,
          hint: Text(
            value ?? hint,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: value != null ? black1111 : grey5454,
              fontWeight: value != null ? FontWeight.w500 : FontWeight.w400,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          icon:
              const Icon(Icons.keyboard_arrow_down, size: 18, color: grey5454),
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(
                      e,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: black1111,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gmPro = Provider.of<GeneralProvider>(context);

    if (gmPro.gmRegionList.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        gmPro.fetchGMRegions();
      });
    }
    if (gmPro.gmPriceRequests.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        gmPro.loadGmPriceRequests();
      });
    }

    final list = gmPro.filteredGmPriceRequests;
    final statuses = ['Pending', 'Approved', 'Rejected'];

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Column(
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Text_Widget(
                  text: 'Price Request',
                  fontSize: 20,
                  fontweight: FontWeight.w600,
                  color: black1111,
                ),
                const Spacer(),

                // Region Dropdown (No icon, "All Regions" first)
                _buildDropdown(
                  hint: 'All Regions',
                  value: gmPro.selectedGmPriceRequestRegion ?? 'All Regions',
                  items: [
                    'All Regions',
                    ...gmPro.gmRegionList
                        .where((e) => e.isNotEmpty && e != 'All Regions')
                        .toSet(),
                  ],
                  onChanged: gmPro.setSelectedGmPriceRequestRegion,
                  width: 170,
                ),
                const SizedBox(width: 12),

                // Route Dropdown (No icon, "All Routes" first)
                _buildDropdown(
                  hint: 'All Routes',
                  value: gmPro.selectedGmPriceRequestRoute ?? 'All Routes',
                  items: [
                    'All Routes',
                    ...gmPro.gmPriceRequestRouteList
                        .where((e) => e.isNotEmpty && e != 'All Routes')
                        .toSet(),
                  ],
                  onChanged: gmPro.setSelectedGmPriceRequestRoute,
                  width: 160,
                  isLoading: gmPro.isLoadingGmPriceRequestRoutes,
                ),
                const SizedBox(width: 12),

                // Refresh Button
                Tooltip(
                  message: 'Refresh',
                  child: InkWell(
                    onTap: () => gmPro.refreshGmPriceRequestFilters(),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: blue3F9D,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: blue3F9D.withOpacity(0.25),
                            offset: const Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.refresh,
                        color: whiteFFFF,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          sizedBoxHT20,

          // Tabs: Pending | Approved | Rejected
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: statuses.map((status) {
                final isSelected = gmPro.gmPriceRequestTabStatus == status;
                final count = gmPro.gmPriceRequests
                    .where(
                        (r) => r.status.toLowerCase() == status.toLowerCase())
                    .length;

                return GestureDetector(
                  onTap: () => gmPro.setGmPriceRequestTabStatus(status),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: isSelected ? blue3F9D : whiteFFFF,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isSelected ? blue3F9D : greyEBEB,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          offset: const Offset(0, 3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            status,
                            style: GoogleFonts.poppins(
                              color: isSelected ? whiteFFFF : black1111,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? whiteFFFF.withOpacity(0.25)
                                  : greyF4F5,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              count.toString(),
                              style: GoogleFonts.poppins(
                                color: isSelected ? whiteFFFF : grey5454,
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          sizedBoxHT15,

          // List of Price Request Cards
          Expanded(
            child: list.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined,
                            size: 56, color: grey5454.withOpacity(0.6)),
                        sizedBoxHT10,
                        Text(
                          'No ${gmPro.gmPriceRequestTabStatus} price requests found',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: grey5454,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 25, top: 5),
                    itemCount: list.length,
                    separatorBuilder: (_, __) => sizedBoxHT15,
                    itemBuilder: (ctx, index) =>
                        _buildPriceRequestCard(ctx, list[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRequestCard(BuildContext context, PriceRequestItemGM item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyEBEB, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            offset: const Offset(0, 3),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Section: Customer Info & Date/Staff
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.customerName,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${item.customerCode} / ${item.customerId}',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: grey5454,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item.phone}, ${item.location}, ${item.buildingName}, ${item.buildingNumber}',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: black1111.withOpacity(0.85),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Text(
                          '${item.floor}, ${item.room}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ),
                        if (item.route != null && item.route!.isNotEmpty) ...[
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: blue3F9D.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.route!,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        ],
                        if (item.region != null && item.region!.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: greyF4F5,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.region!,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: grey5454,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item.date,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.staffName,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ],
          ),

          sizedBoxHT15,
          const Divider(color: greyEBEB, height: 1),
          sizedBoxHT15,

          // Products List
          Column(
            children: item.products.map((prod) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: blue3F9D,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            prod.name,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 140,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: whiteF7F7,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: greyB2B2, width: 1),
                      ),
                      alignment: Alignment.centerRight,
                      child: Text(
                        '${prod.amount} AED',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: black1111,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          // Actions / Status
          if (item.status == 'Pending') ...[
            sizedBoxHT15,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () => _handleStatusChange(context, item, 'Rejected'),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 26, vertical: 9),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: redFF3010, width: 1.2),
                    ),
                    child: Text(
                      'REJECT',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: redFF3010,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT12,
                InkWell(
                  onTap: () => _handleStatusChange(context, item, 'Approved'),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 26, vertical: 9),
                    decoration: BoxDecoration(
                      color: green34C7,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: green34C7.withOpacity(0.3),
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      'APPROVED',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: whiteFFFF,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    color: (item.status == 'Approved' ? green34C7 : redFF3010)
                        .withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: (item.status == 'Approved' ? green34C7 : redFF3010)
                          .withOpacity(0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.status == 'Approved'
                            ? Icons.check_circle_outline
                            : Icons.highlight_off,
                        size: 16,
                        color:
                            item.status == 'Approved' ? green34C7 : redFF3010,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        item.status.toUpperCase(),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              item.status == 'Approved' ? green34C7 : redFF3010,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
