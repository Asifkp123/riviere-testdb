import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head Cashier/views/bank transfer/head_cashier_bank_transfer_details_screen.dart';
import 'package:riviere/Modules/Head Cashier/model/BankTransferModel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Head Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head Cashier/Controllers/headCashierDashboardScreenController.dart';

  class HeadCashierBankTransferScreen extends StatefulWidget {
  const HeadCashierBankTransferScreen({super.key});

  @override
  State<HeadCashierBankTransferScreen> createState() =>
      _HeadCashierBankTransferScreenState();
}

class _HeadCashierBankTransferScreenState
    extends State<HeadCashierBankTransferScreen> {
  // Filters
  final TextEditingController _searchCtrl = TextEditingController();

  static const List<String> _statuses = ['PENDING', 'APPROVED', 'REJECTED'];
  static const List<String> _labels   = ['Pending', 'Approved', 'Rejected'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<HeadCashierProvider>(context, listen: false);
      provider.clearBankTransferFilters();
      _searchCtrl.clear();
      _searchCtrl.addListener(() {
        provider.setBankTransferSearchQuery(_searchCtrl.text);
      });
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            _buildFilterBar(provider),
            const SizedBox(height: 12),

            _buildTabButtons(provider),
            const SizedBox(height: 10),

            Expanded(
              child: provider.isLoadingBankTransfers
                  ? const Center(child: CircularProgressIndicator())
                  : _buildTable(provider),
            ),
          ],
        ),
      ),
    );
  }

 Widget _buildFilterBar(HeadCashierProvider provider) {
    return Row(
      children: [
        Text_Widget(text: 'Bank Transfers', fontSize: 16, fontweight: wt600),
        const SizedBox(width: 24),
        // Search field
        SizedBox(
          width: 220,
          height: 42,
          child: TextField(
            controller: _searchCtrl,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, size: 20, color: Colors.grey),
              suffixIcon: provider.bankTransferSearchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18, color: Colors.grey),
                      onPressed: () {
                        _searchCtrl.clear();
                        provider.setBankTransferSearchQuery('');
                      },
                    )
                  : null,
              hintText: 'Search customer, ref, bank, phone, code...',
              hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
              filled: true,
              fillColor: Colors.grey.shade50,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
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
                borderSide:
                    const BorderSide(color: Color(0xFF2C4BA6), width: 1.2),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Route filter chip
        _RouteChip(
          label: provider.bankTransferSelectedRoute ?? 'Route',
          active: provider.bankTransferSelectedRoute != null,
          routes: provider.bankTransferRoutes,
          onSelected: (r) => provider.setBankTransferRoute(r == '__all__' ? null : r),
        ),
        
        // Date filter
        InkWell(
          onTap: () async {
            PickerDateRange? pickedRange = provider.bankTransferStartDate != null && provider.bankTransferEndDate != null
                ? PickerDateRange(provider.bankTransferStartDate!, provider.bankTransferEndDate!)
                : null;

            await showDialog(
              context: context,
              builder: (dialogCtx) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Select Date Range",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  content: SizedBox(
                    width: 320,
                    height: 300,
                    child: SfDateRangePicker(
                      showNavigationArrow: true,
                      selectionMode: DateRangePickerSelectionMode.range,
                      initialSelectedRange: pickedRange,
                      minDate: DateTime(2020),
                      maxDate: DateTime.now(),
                      onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                        pickedRange = args.value;
                      },
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogCtx),
                      child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (pickedRange != null && pickedRange!.startDate != null) {
                          Navigator.pop(dialogCtx);
                          provider.setBankTransferDates(
                            pickedRange!.startDate,
                            pickedRange!.endDate ?? pickedRange!.startDate
                          );
                        }
                      },
                      child: const Text("OK"),
                    ),
                  ],
                );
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
                    provider.bankTransferStartDate == null
                        ? 'Date Filter'
                        : provider.bankTransferEndDate == null
                            ? "${DateFormat('dd MMM yyyy').format(provider.bankTransferStartDate!)} - End Date"
                            : "${DateFormat('dd MMM yyyy').format(provider.bankTransferStartDate!)} - ${DateFormat('dd MMM yyyy').format(provider.bankTransferEndDate!)}",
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
        // Refresh button
        InkWell(
          onTap: provider.clearBankTransferFilters,
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: blue3F9D, width: 1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Icon(Icons.refresh, size: 18, color: blue3F9D),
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
          final isSelected = provider.bankTransferSelectedTab == i;
          
          // To get the count for the specific tab, we filter the master list
          final count = provider.bankTransfers.where((e) {
            if (e.status != _statuses[i]) return false;
            if (provider.bankTransferSelectedRoute != null && e.route != provider.bankTransferSelectedRoute) return false;
            if (provider.bankTransferStartDate != null && e.date.isBefore(provider.bankTransferStartDate!)) return false;
            if (provider.bankTransferEndDate != null &&
                e.date.isAfter(provider.bankTransferEndDate!.add(const Duration(days: 1)))) return false;
            if (provider.bankTransferSearchQuery.isNotEmpty) {
              return e.customerName.toLowerCase().contains(provider.bankTransferSearchQuery) ||
                  e.referenceNo.toLowerCase().contains(provider.bankTransferSearchQuery) ||
                  e.bankName.toLowerCase().contains(provider.bankTransferSearchQuery);
            }
            return true;
          }).length;
          
          return Expanded(
            child: GestureDetector(
              onTap: () => provider.setBankTransferTab(i),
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.25)
                            : Colors.grey.shade300,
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

  Widget _buildTable(HeadCashierProvider provider) {
    final rows = provider.filteredBankTransfers;
    final status = _statuses[provider.bankTransferSelectedTab];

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
            Icon(Icons.inbox_outlined, size: 60, color: Colors.grey.shade300),
            const SizedBox(height: 12),
            Text(
              'No ${status.toLowerCase()} transfers found',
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
              'sl', 'Customer name', 'Code', 'Phone number', 'route',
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
            separatorBuilder: (_, __) =>
                Divider(height: 1, color: Colors.grey.shade200),
            itemBuilder: (context, i) {
              final e = rows[i];
              return InkWell(
                onTap: () {
                  callNext(
                    HeadCashierBankTransferDetailsScreen(
                      customerId: e.customerId,
                      customer: e,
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
                    e.route,
                    DateFormat('dd MMM yyyy').format(e.date),
                    'AED ${NumberFormat('#,##0.00').format(e.amount)}',
                    e.status,
                  ],
                  isHeader: false,
                  statusColor: statusColor,
                  isEven: i.isEven,
                  referenceCode: e.referenceNo,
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
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ——————————————————————————————————————————————————————————————————————————————
  // Row builder
  // ——————————————————————————————————————————————————————————————————————————————
  Widget _tableRow({
    required List<String> cells,
    required bool isHeader,
    required Color statusColor,
    bool isEven = false,
    String referenceCode = '',
  }) {
    const flexes = [1, 3, 2, 3, 2, 2, 3, 2];
    return Container(
      color: isHeader
          ? Colors.transparent
          : (isEven ? Colors.white : Colors.grey.shade50),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: List.generate(cells.length, (i) {
          if (!isHeader && i == cells.length - 1) {
            return Expanded(
              flex: flexes[i],
              child: _statusBadge(cells[i], statusColor),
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
                if (!isHeader && i == 1 && referenceCode.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      'Ref Code: $referenceCode',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade600,
                      ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _statusBadge(String status, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 0.8),
      ),
      child: Text(
        status,
        style: TextStyle(
            color: color, fontSize: 11, fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
      ),
    );
  }
}

// Route filter chip (DropdownButton-style popup)
class _RouteChip extends StatelessWidget {
  final String label;
  final bool active;
  final List<String> routes;
  final ValueChanged<String> onSelected;

  const _RouteChip({
    required this.label,
    required this.active,
    required this.routes,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final RenderBox overlay =
            Overlay.of(context).context.findRenderObject() as RenderBox;
        final Offset topLeft =
            box.localToGlobal(Offset.zero, ancestor: overlay);
        final result = await showMenu<String>(
          context: context,
          position: RelativeRect.fromLTRB(
            topLeft.dx,
            topLeft.dy + box.size.height + 4,
            topLeft.dx + 160,
            0,
          ),
          items: [
            const PopupMenuItem(
                value: '__all__', child: Text('All Routes')),
            ...routes.map(
                (r) => PopupMenuItem(value: r, child: Text(r))),
          ],
        );
        if (result != null) onSelected(result);
      },
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: active
              ? const Color(0xFF2C4BA6).withValues(alpha: 0.08)
              : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: active
                ? const Color(0xFF2C4BA6)
                : Colors.grey.shade300,
            width: active ? 1.2 : 1,
          ),
          boxShadow: [
            if (!active)
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.15),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.alt_route,
                size: 16,
                color: active
                    ? const Color(0xFF2C4BA6)
                    : Colors.grey.shade600),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                    active ? FontWeight.w600 : FontWeight.w400,
                color: active
                    ? const Color(0xFF2C4BA6)
                    : Colors.grey.shade700,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down,
                size: 16,
                color: active
                    ? const Color(0xFF2C4BA6)
                    : Colors.grey.shade500),
          ],
        ),
      ),
    );
  }
}

