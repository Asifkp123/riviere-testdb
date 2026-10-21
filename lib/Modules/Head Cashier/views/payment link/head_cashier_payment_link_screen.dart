import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/bank%20transfer/head_cashier_bank_transfer_details_screen.dart';
import 'package:riviere/Modules/Head%20Cashier/views/bank%20transfer/head_cashier_transfer_common_widgets.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HeadCashierPaymentLinkScreen extends StatelessWidget {
  const HeadCashierPaymentLinkScreen({super.key});

  static const List<String> _statuses = ['PENDING', 'APPROVED', 'REJECTED'];
  static const List<String> _labels   = ['Pending', 'Approved', 'Rejected'];

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<HeadCashierProvider>(context, listen: false);
      if (provider.paymentLinkRegions.isEmpty) {
        provider.fetchPaymentLinkStaffRegions();
      }
      if (provider.paymentLinkSelectedRegion != null &&
          provider.paymentLinkRoutes.isEmpty &&
          !provider.isLoadingPaymentLinkRoutes) {
        provider.fetchPaymentLinkRoutesByRegion(
          provider.paymentLinkSelectedRegion!,
          regionId: provider.paymentLinkSelectedRegionId,
        );
      }
      if (!provider.hasFetchedPaymentLinks && !provider.isLoadingPaymentLinks) {
        provider.fetchPaymentLinks();
      }
    });

    final provider = Provider.of<HeadCashierProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Container(
        height: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              offset: const Offset(0, 4),
              blurRadius: 4,
              spreadRadius: -1,
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              offset: const Offset(0, 16),
              blurRadius: 16,
              spreadRadius: -2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilterBar(context, provider),
            const SizedBox(height: 12),
            _buildTabButtons(provider),
            const SizedBox(height: 10),
            Expanded(
              child: provider.isLoadingPaymentLinks
                  ? const Center(child: CircularProgressIndicator())
                  : _buildTable(context, provider),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context, HeadCashierProvider provider) {
    return Row(
      children: [
        Text_Widget(text: 'Payment Links', fontSize: 16, fontweight: wt600),
        const SizedBox(width: 24),
        // Search field
        _PaymentLinkSearchInput(
          initialValue: provider.paymentLinkSearchQuery,
          onChanged: (q) => provider.setPaymentLinkSearchQuery(q),
        ),
        const SizedBox(width: 12),

        // Region filter chip
        TransferRegionChip(
          label: provider.paymentLinkSelectedRegion ?? 'Region',
          active: provider.paymentLinkSelectedRegion != null,
          regions: provider.paymentLinkRegions,
          onSelected: (r) => provider.setPaymentLinkRegion(r == '__all__' ? null : r),
        ),
        const SizedBox(width: 12),

        // Route filter chip
        TransferRouteChip(
          label: provider.paymentLinkSelectedRoute ?? 'Route',
          active: provider.paymentLinkSelectedRoute != null,
          routes: provider.paymentLinkRoutes,
          isLoading: provider.isLoadingPaymentLinkRoutes,
          onSelected: (r) => provider.setPaymentLinkRoute(r == '__all__' ? null : r),
        ),

        // Date filter
        InkWell(
          onTap: () async {
            await showTransferDateRangePicker(
              context: context,
              startDate: provider.paymentLinkStartDate,
              endDate: provider.paymentLinkEndDate,
              onSelected: (start, end) {
                provider.setPaymentLinkDates(start, end);
              },
            );
          },
          child: Container(
            margin: const EdgeInsets.only(left: 10),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.5),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.black, width: 0.7),
              color: Colors.white,
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    provider.paymentLinkStartDate == null
                        ? 'Date Filter'
                        : provider.paymentLinkEndDate == null
                            ? "${DateFormat('dd MMM yyyy').format(provider.paymentLinkStartDate!)} - End Date"
                            : "${DateFormat('dd MMM yyyy').format(provider.paymentLinkStartDate!)} - ${DateFormat('dd MMM yyyy').format(provider.paymentLinkEndDate!)}",
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    height: 20,
                    width: 2,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.calendar_month,
                    size: 16,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        ),
        const Spacer(),
        // Excel download button
        InkWell(
          onTap: provider.isExportingPaymentLinkExcel
              ? null
              : () => provider.exportPaymentLinksToExcel(context),
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF27AE60), width: 1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                if (provider.isExportingPaymentLinkExcel)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF27AE60)),
                    ),
                  )
                else
                  Image.asset(
                    "assets/images/vscode-icons_file-type-excel.png",
                    width: 18,
                    height: 18,
                  ),
                const SizedBox(width: 6),
                Text_Widget(
                  text: 'Excel',
                  fontSize: 13,
                  fontweight: wt500,
                  color: const Color(0xFF27AE60),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Refresh button
        InkWell(
          onTap: () {
            provider.clearPaymentLinkFilters();
          },
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: blue3F9D, width: 1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                const Icon(Icons.refresh, size: 18, color: blue3F9D),
                const SizedBox(width: 6),
                Text_Widget(
                  text: 'Refresh',
                  fontSize: 13,
                  fontweight: wt500,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabButtons(HeadCashierProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: List.generate(_labels.length, (i) {
          final isSelected = provider.paymentLinkSelectedTab == i;

          final count = provider.paymentLinks.where((e) {
            if (e.status != _statuses[i]) return false;
            if (provider.paymentLinkSelectedRegion != null) {
              final targetId = provider.paymentLinkSelectedRegionId ?? provider.paymentLinkSelectedRegion;
              final targetName = provider.paymentLinkSelectedRegion!.toLowerCase();
              final matchesRegion = (targetId != null && targetId.isNotEmpty &&
                      (e.assignedRegionId == targetId || e.regionId == targetId)) ||
                  (e.assignedRegion.isNotEmpty && e.assignedRegion.toLowerCase() == targetName) ||
                  (e.assignedRegionId.isNotEmpty && e.assignedRegionId.toLowerCase() == targetName) ||
                  (e.region.isNotEmpty && e.region.toLowerCase() == targetName);
              if (!matchesRegion) return false;
            }
            if (provider.paymentLinkSelectedRoute != null && e.route.trim() != provider.paymentLinkSelectedRoute!.trim()) return false;
            if (provider.paymentLinkStartDate != null && e.date.isBefore(provider.paymentLinkStartDate!)) return false;
            if (provider.paymentLinkEndDate != null &&
                e.date.isAfter(provider.paymentLinkEndDate!.add(const Duration(days: 1)))) return false;
            if (provider.paymentLinkSearchQuery.isNotEmpty) {
              return e.customerName.toLowerCase().contains(provider.paymentLinkSearchQuery) ||
                  e.referenceNo.toLowerCase().contains(provider.paymentLinkSearchQuery) ||
                  e.bankName.toLowerCase().contains(provider.paymentLinkSearchQuery) ||
                  e.customerPhone.toLowerCase().contains(provider.paymentLinkSearchQuery) ||
                  e.customerId.toLowerCase().contains(provider.paymentLinkSearchQuery);
            }
            return true;
          }).length;

          return Expanded(
            child: GestureDetector(
              onTap: () => provider.setPaymentLinkTab(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF2C4BA6) : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _labels[i],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white.withValues(alpha: 0.25) : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected ? Colors.white : Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTable(BuildContext context, HeadCashierProvider provider) {
    final rows = provider.filteredPaymentLinks;
    final status = _statuses[provider.paymentLinkSelectedTab];

    Color statusColor;
    switch (status) {
      case 'APPROVED':
        statusColor = const Color(0xFF27AE60);
        break;
      case 'REJECTED':
        statusColor = const Color(0xFFE74C3C);
        break;
      default:
        statusColor = const Color(0xFFF39C12);
    }

    if (rows.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.link_off_outlined, size: 60, color: Colors.grey.shade300),
            const SizedBox(height: 12),
            Text(
              'No ${status.toLowerCase()} payment links found',
              style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Header row
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF2C4BA6).withValues(alpha: 0.07),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: _tableRow(
            cells: const [
              'sl', 'Customer name', 'Code', 'Phone number', 'Ref Code', 'route',
              'date', 'Amount', 'status'
            ],
            isHeader: true,
            statusColor: statusColor,
          ),
        ),

        // Body
        Expanded(
          child: ListView.separated(
            itemCount: rows.length,
            separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade200),
            itemBuilder: (context, i) {
              final e = rows[i];
              return InkWell(
                onTap: () {
                  callNext(
                    HeadCashierBankTransferDetailsScreen(
                      customerId: e.customerId,
                      customer: e,
                      moduleKey: 'payment_link',
                    ),
                    context,
                  );
                },
                child: _tableRow(
                  cells: [
                    '${i + 1}',
                    e.customerName,
                    e.customerCode.isNotEmpty ? e.customerCode : e.customerId,
                    e.customerPhone,
                    e.referenceNo.isNotEmpty ? e.referenceNo : '-',
                    e.route,
                    DateFormat('dd-MM-yyyy').format(e.date),
                    'AED ${NumberFormat('#,##0.00').format(e.amount)}',
                    e.status,
                  ],
                  isHeader: false,
                  statusColor: statusColor,
                  isEven: i.isEven,
                ),
              );
            },
          ),
        ),

        // Footer
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              Text(
                'Total: ${rows.length} record(s)',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
              const Spacer(),
              Text(
                'Total Amount: AED '
                '${NumberFormat('#,##0.00').format(rows.fold(0.0, (s, e) => s + e.amount))}',
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tableRow({
    required List<String> cells,
    required bool isHeader,
    required Color statusColor,
    bool isEven = false,
  }) {
    const flexes = [1, 3, 2, 3, 3, 2, 2, 3, 2];
    return Container(
      color: isHeader ? Colors.transparent : (isEven ? Colors.white : Colors.grey.shade50),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: List.generate(cells.length, (i) {
          if (!isHeader && i == cells.length - 1) {
            return Expanded(
              flex: flexes[i],
              child: TransferStatusBadge(status: cells[i], color: statusColor),
            );
          }
          return Expanded(
            flex: flexes[i],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  cells[i],
                  style: TextStyle(
                    fontSize: isHeader ? 12 : 13,
                    fontWeight: isHeader ? FontWeight.w700 : FontWeight.w400,
                    color: isHeader ? const Color(0xFF2C4BA6) : Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _PaymentLinkSearchInput extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const _PaymentLinkSearchInput({
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<_PaymentLinkSearchInput> createState() => _PaymentLinkSearchInputState();
}

class _PaymentLinkSearchInputState extends State<_PaymentLinkSearchInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant _PaymentLinkSearchInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != _controller.text && widget.initialValue.isEmpty) {
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 42,
      child: TextField(
        controller: _controller,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search, size: 20, color: Colors.grey),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                  onPressed: () {
                    _controller.clear();
                    widget.onChanged('');
                  },
                )
              : null,
          hintText: 'Search customer, ref, phone, code...',
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
          filled: true,
          fillColor: Colors.grey.shade50,
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Color(0xFF2C4BA6), width: 1.2),
          ),
        ),
      ),
    );
  }
}
