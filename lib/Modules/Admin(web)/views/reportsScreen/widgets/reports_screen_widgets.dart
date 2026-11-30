import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/report_filter_model.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// ==================================================================
// 1. REPORT HEADER WIDGET
// ==================================================================

class ReportHeaderWidget extends StatelessWidget {
  final String title;
  final bool isSidebarVisible;
  final VoidCallback onToggleSidebar;

  const ReportHeaderWidget({
    super.key,
    required this.title,
    required this.isSidebarVisible,
    required this.onToggleSidebar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.12),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isSidebarVisible) ...[
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: onToggleSidebar,
              child: Container(
                height: 20,
                width: 40,
                decoration: BoxDecoration(
                  color: whiteF4F5,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Image.asset(
                    'assets/web/arrow-right-double.png',
                    scale: 4,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
          ],
          Text_Widget(
            text: title,
            fontSize: 18,
             fontweight: wt500,
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// 2. CIRCULAR ACTION BUTTON (Refresh, Export, etc.)
// ==================================================================

class ReportActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  final String? tooltip;

  const ReportActionButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 36,
    this.iconSize = 19,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final button = InkWell(
      borderRadius: BorderRadius.circular(size / 2),
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.grey.shade300,
          ),
        ),
        child: Icon(
          icon,
          size: iconSize,
          color: Colors.black87,
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        child: button,
      );
    }
    return button;
  }
}

// == == == ============================================================
// 3. FILTER TRIGGER BUTTON
// == == ==  ============================================================

class ReportFilterButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool hasActiveFilters;

  const ReportFilterButton({
    super.key,
    required this.onTap,
    this.hasActiveFilters = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: hasActiveFilters ? const Color(0xFFE7F4FF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: hasActiveFilters
                ? const Color(0xFF3150A8)
                : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Filter',
              style: TextStyle(
                fontSize: 11,
                color: hasActiveFilters
                    ? const Color(0xFF3150A8)
                    : Colors.grey.shade600,
                fontWeight:
                    hasActiveFilters ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
            const SizedBox(width: 5),
            Icon(
              Icons.filter_alt_outlined,
              size: 18,
              color: hasActiveFilters
                  ? const Color(0xFF3150A8)
                  : Colors.grey.shade600,
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================================
// 4. REPORT SEARCH BUTTON
// ==================================================================

class ReportSearchButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final double height;

  const ReportSearchButton({
    super.key,
    required this.onTap,
    this.text = 'Search',
    this.height = 36,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(height / 2),
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF3150A8),
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.search,
              size: 16,
              color: Colors.white,
            ),
            const SizedBox(width: 6),
            Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================================
// 5. APPLIED FILTERS PILLS WIDGET
// ==================================================================

class ReportAppliedFiltersWidget extends StatelessWidget {
  final ReportFilterModel? appliedFilters;
  final bool showRegion;
  final String? staffLabel;
  final String? staffTypeLabel;
  final String? dateLabel;

  const ReportAppliedFiltersWidget({
    super.key,
    this.appliedFilters,
    this.showRegion = true,
    this.staffLabel,
    this.staffTypeLabel,
    this.dateLabel,
  });

  @override
  Widget build(BuildContext context) {
    if (appliedFilters == null) return const SizedBox.shrink();

    final List<String> activeFilters = [];

    if (showRegion &&
        appliedFilters!.region != null &&
        appliedFilters!.region!.trim().isNotEmpty) {
      activeFilters.add('Region: ${appliedFilters!.region}');
    }
    if (appliedFilters!.route != null &&
        appliedFilters!.route!.trim().isNotEmpty) {
      activeFilters.add('Route: ${appliedFilters!.route}');
    }
    if (appliedFilters!.shiftedRegion != null &&
        appliedFilters!.shiftedRegion!.trim().isNotEmpty) {
      activeFilters.add('Shifted Region: ${appliedFilters!.shiftedRegion}');
    }
    if (appliedFilters!.shiftedRoute != null &&
        appliedFilters!.shiftedRoute!.trim().isNotEmpty) {
      activeFilters.add('Shifted Route: ${appliedFilters!.shiftedRoute}');
    }
    if (appliedFilters!.serviceDays.isNotEmpty) {
      activeFilters.add(
          'Service Day: ${appliedFilters!.serviceDays.join(', ')}');
    } else if (appliedFilters!.serviceDay != null &&
        appliedFilters!.serviceDay!.trim().isNotEmpty) {
      activeFilters.add('Service Day: ${appliedFilters!.serviceDay}');
    }
    if (appliedFilters!.location != null &&
        appliedFilters!.location!.trim().isNotEmpty) {
      activeFilters.add('Location: ${appliedFilters!.location}');
    }
    if (appliedFilters!.staff != null &&
        appliedFilters!.staff!.trim().isNotEmpty) {
      activeFilters.add('${staffLabel ?? 'Staff'}: ${appliedFilters!.staff}');
    }
    if (appliedFilters!.product != null &&
        appliedFilters!.product!.trim().isNotEmpty) {
      activeFilters.add('Product: ${appliedFilters!.product}');
    }
    if (appliedFilters!.customerCategory != null &&
        appliedFilters!.customerCategory!.trim().isNotEmpty) {
      activeFilters.add('Customer Category: ${appliedFilters!.customerCategory}');
    }
    if (appliedFilters!.customerType != null &&
        appliedFilters!.customerType!.trim().isNotEmpty) {
      activeFilters.add('Customer Type: ${appliedFilters!.customerType}');
    }
    if (appliedFilters!.staffType != null &&
        appliedFilters!.staffType!.trim().isNotEmpty) {
      activeFilters.add(
          '${staffTypeLabel ?? 'Staff Type'}: ${appliedFilters!.staffType}');
    }
    if (appliedFilters!.addedByStaffType != null &&
        appliedFilters!.addedByStaffType!.trim().isNotEmpty) {
      activeFilters.add(
          'Added By Staff Type: ${appliedFilters!.addedByStaffType}');
    }
    if (appliedFilters!.addedByStaff != null &&
        appliedFilters!.addedByStaff!.trim().isNotEmpty) {
      activeFilters.add('Added By: ${appliedFilters!.addedByStaff}');
    }
    if (appliedFilters!.complaintType != null &&
        appliedFilters!.complaintType!.trim().isNotEmpty) {
      activeFilters.add('Complaint: ${appliedFilters!.complaintType}');
    }
    if (appliedFilters!.serviceStatus != null &&
        appliedFilters!.serviceStatus!.trim().isNotEmpty) {
      activeFilters.add('Service Status: ${appliedFilters!.serviceStatus}');
    }
    if (appliedFilters!.coolerCategory != null &&
        appliedFilters!.coolerCategory!.trim().isNotEmpty) {
      activeFilters.add('Cooler Category: ${appliedFilters!.coolerCategory}');
    }
    if (appliedFilters!.standbyStatus != null &&
        appliedFilters!.standbyStatus!.trim().isNotEmpty) {
      activeFilters.add('Standby Status: ${appliedFilters!.standbyStatus}');
    }
    if (appliedFilters!.customerName != null &&
        appliedFilters!.customerName!.trim().isNotEmpty) {
      activeFilters.add('Customer: ${appliedFilters!.customerName}');
    }
    if (appliedFilters!.status != null &&
        appliedFilters!.status!.trim().isNotEmpty) {
      activeFilters.add('Status: ${appliedFilters!.status}');
    }
    if (appliedFilters!.cancelType != null &&
        appliedFilters!.cancelType!.trim().isNotEmpty) {
      activeFilters.add('Cancel Type: ${appliedFilters!.cancelType}');
    }
    if (appliedFilters!.buildingName != null &&
        appliedFilters!.buildingName!.trim().isNotEmpty) {
      activeFilters.add('Building: ${appliedFilters!.buildingName}');
    }
    if (appliedFilters!.buildingNumber != null &&
        appliedFilters!.buildingNumber!.trim().isNotEmpty) {
      activeFilters.add('Building No: ${appliedFilters!.buildingNumber}');
    }
    if (appliedFilters!.isOneTimeCustomer) {
      activeFilters.add('One Time Customer');
    }
    if (appliedFilters!.isPetBottleCustomer) {
      activeFilters.add('Pet Bottle Customer');
    }
    if (appliedFilters!.isPetBottleFoc) {
      final qty = appliedFilters!.petBottleFocQty;
      activeFilters.add(qty != null && qty.trim().isNotEmpty
          ? 'Pet Bottle FOC: $qty'
          : 'Pet Bottle FOC');
    }
    if (appliedFilters!.isMfoc) {
      final qty = appliedFilters!.mfocQty;
      activeFilters
          .add(qty != null && qty.trim().isNotEmpty ? 'MFOC: $qty' : 'MFOC');
    }
    if (appliedFilters!.isFoc) {
      final qty = appliedFilters!.focQty;
      activeFilters
          .add(qty != null && qty.trim().isNotEmpty ? 'FOC: $qty' : 'FOC');
    }
    if (appliedFilters!.consumptionBottle != null &&
        appliedFilters!.consumptionBottle!.trim().isNotEmpty) {
      activeFilters
          .add('Consumption Bottle: ${appliedFilters!.consumptionBottle}');
    }
    if (appliedFilters!.createdDateRange != null) {
      final start = appliedFilters!.createdDateRange!.start;
      final end = appliedFilters!.createdDateRange!.end;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add(
        'Created Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear',
      );
    }
    if (appliedFilters!.purchaseDateRange != null) {
      final start = appliedFilters!.purchaseDateRange!.start;
      final end = appliedFilters!.purchaseDateRange!.end;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add(
        'Purchase Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear',
      );
    }
    if (appliedFilters!.dsrBottles != null &&
        appliedFilters!.dsrBottles!.trim().isNotEmpty) {
      activeFilters.add('DSR Bottles: ${appliedFilters!.dsrBottles}');
    }
    if (appliedFilters!.price != null &&
        appliedFilters!.price!.trim().isNotEmpty) {
      activeFilters.add('Price: ${appliedFilters!.price}');
    }
    if (appliedFilters!.reactiveDateRange != null) {
      final start = appliedFilters!.reactiveDateRange!.start;
      final end = appliedFilters!.reactiveDateRange!.end;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add(
        'Re-Active Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear',
      );
    }
    if (appliedFilters!.inactiveDateRange != null) {
      final start = appliedFilters!.inactiveDateRange!.start;
      final end = appliedFilters!.inactiveDateRange!.end;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add(
        'Inactive Date: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear',
      );
    }
    if (appliedFilters!.dateRange != null) {
      final start = appliedFilters!.dateRange!.start;
      final end = appliedFilters!.dateRange!.end;
      final startDay = start.day.toString().padLeft(2, '0');
      final startMonth = start.month.toString().padLeft(2, '0');
      final startYear = start.year.toString();
      final endDay = end.day.toString().padLeft(2, '0');
      final endMonth = end.month.toString().padLeft(2, '0');
      final endYear = end.year.toString();
      activeFilters.add(
        '${dateLabel ?? 'Date'}: $startDay/$startMonth/$startYear - $endDay/$endMonth/$endYear',
      );
    }

    if (activeFilters.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: activeFilters.map((filterText) {
            return Container(
              height: 28,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 9),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFD9DEE5),
                ),
              ),
              child: Text(
                filterText,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF4B5563),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ==================================================================
// 5. CUSTOMERS REPORT TABLE WIDGET
// ==================================================================

class ReportTableHeaderCell extends StatelessWidget {
  final String title;
  final double width;

  const ReportTableHeaderCell({
    super.key,
    required this.title,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 7),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }
}

class ReportTableDataCell extends StatelessWidget {
  final String value;
  final double width;

  const ReportTableDataCell({
    super.key,
    required this.value,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 7),
      alignment: Alignment.centerLeft,
      child: Text(
        value,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFF333333),
        ),
      ),
    );
  }
}

class ReportCustomerTableWidget extends StatelessWidget {
  final List<Map<String, String>> customers;

  const ReportCustomerTableWidget({
    super.key,
    required this.customers,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        children: [
          // Table Header
          Container(
            height: 34,
            decoration: const BoxDecoration(
              color: Color(0xFFDDF4FF),
            ),
            child: const Row(
              children: [
                ReportTableHeaderCell(title: 'SL', width: 68),
                ReportTableHeaderCell(title: 'Region', width: 100),
                ReportTableHeaderCell(title: 'Routes', width: 84),
                ReportTableHeaderCell(title: 'Customer Type', width: 165),
                ReportTableHeaderCell(title: 'Customer Name', width: 165),
                ReportTableHeaderCell(title: 'Customer ID', width: 120),
              ],
            ),
          ),

          // Table Rows
          Expanded(
            child: ListView.builder(
              itemCount: customers.length,
              itemBuilder: (context, index) {
                final customer = customers[index];
                final isEven = (index + 1).isEven;

                return Container(
                  height: 31,
                  decoration: BoxDecoration(
                    color: isEven ? const Color(0xFFF5F5F5) : Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.grey.shade200,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      ReportTableDataCell(
                        value: '${index + 1}',
                        width: 68,
                      ),
                      ReportTableDataCell(
                        value: customer['region'] ?? '',
                        width: 100,
                      ),
                      ReportTableDataCell(
                        value: customer['route'] ?? '',
                        width: 84,
                      ),
                      ReportTableDataCell(
                        value: customer['type'] ?? '',
                        width: 165,
                      ),
                      ReportTableDataCell(
                        value: customer['name'] ?? '',
                        width: 165,
                      ),
                      ReportTableDataCell(
                        value: customer['id'] ?? '',
                        width: 120,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// 6. REPORT PAGINATION WIDGET
// ==================================================================

class ReportPaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int rowsPerPage;
  final ValueChanged<int> onPageChanged;
  final void Function(TapDownDetails details)? onRowsPerPageTap;

  const ReportPaginationWidget({
    super.key,
    required this.currentPage,
    this.totalPages = 35,
    required this.rowsPerPage,
    required this.onPageChanged,
    this.onRowsPerPageTap,
  });

  Widget _buildPageNumber(int page) {
    final bool selected = currentPage == page;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => onPageChanged(page),
        child: Container(
          height: 28,
          constraints: const BoxConstraints(minWidth: 28),
          padding: const EdgeInsets.symmetric(horizontal: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: selected ? const Color(0xFFE8F6FC) : Colors.transparent,
          ),
          child: Text(
            '$page',
            style: TextStyle(
              fontSize: 12,
              color: selected ? Colors.black : Colors.grey.shade600,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildArrow(
    IconData icon, {
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(15),
      child: Icon(
        icon,
        size: 20,
        color: enabled ? Colors.black87 : Colors.grey.shade300,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pageWidgets = [];

    if (totalPages <= 7) {
      for (int i = 1; i <= totalPages; i++) {
        pageWidgets.add(_buildPageNumber(i));
      }
    } else {
      pageWidgets.add(_buildPageNumber(1));

      int start = (currentPage - 2).clamp(2, totalPages - 1);
      int end = (currentPage + 2).clamp(2, totalPages - 1);

      if (currentPage <= 3) {
        start = 2;
        end = (5).clamp(2, totalPages - 1);
      } else if (currentPage >= totalPages - 2) {
        start = (totalPages - 4).clamp(2, totalPages - 1);
        end = totalPages - 1;
      }

      if (start > 2) {
        pageWidgets.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Text('...', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        );
      }

      for (int i = start; i <= end; i++) {
        pageWidgets.add(_buildPageNumber(i));
      }

      if (end < totalPages - 1) {
        pageWidgets.add(
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Text('...', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        );
      }

      pageWidgets.add(_buildPageNumber(totalPages));
    }

    return Container(
      height: 48,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: [
          // Row count
          InkWell(
            onTapDown: onRowsPerPageTap,
            child: Row(
              children: [
                Text(
                  '$rowsPerPage',
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(width: 5),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 18,
                ),
              ],
            ),
          ),

          const Spacer(),

          // Previous button
          _buildArrow(
            Icons.chevron_left,
            enabled: currentPage > 1,
            onTap: () => onPageChanged(currentPage - 1),
          ),

          const SizedBox(width: 8),

          // Dynamic Pages
          ...pageWidgets,

          const SizedBox(width: 8),

          // Next button
          _buildArrow(
            Icons.chevron_right,
            enabled: currentPage < totalPages,
            onTap: () => onPageChanged(currentPage + 1),
          ),
        ],
      ),
    );
  }
}
