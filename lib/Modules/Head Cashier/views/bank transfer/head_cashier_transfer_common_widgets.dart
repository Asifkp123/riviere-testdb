import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

/// Reusable Route selection chip with popup menu for transfer / payment link screens.
class TransferRouteChip extends StatelessWidget {
  final String label;
  final bool active;
  final List<String> routes;
  final ValueChanged<String> onSelected;
  final bool isLoading;

  const TransferRouteChip({
    super.key,
    required this.label,
    required this.active,
    required this.routes,
    required this.onSelected,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        if (isLoading) return;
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
            if (active || routes.isNotEmpty)
              const PopupMenuItem(
                  value: '__all__', child: Text('All Routes')),
            if (routes.isEmpty && !active)
              const PopupMenuItem<String>(
                enabled: false,
                value: '',
                child: Text(
                  'No Routes Available',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ),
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
            if (isLoading)
              const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 1.8,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2C4BA6)),
                ),
              )
            else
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

/// Reusable Region selection chip with popup menu for transfer / payment link screens.
class TransferRegionChip extends StatelessWidget {
  final String label;
  final bool active;
  final List<String> regions;
  final ValueChanged<String> onSelected;

  const TransferRegionChip({
    super.key,
    required this.label,
    required this.active,
    required this.regions,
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
                value: '__all__', child: Text('All Regions')),
            ...regions.map(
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
            Icon(Icons.location_on_outlined,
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

/// Reusable Date Range Picker dialog for transfer / payment link screens.
Future<void> showTransferDateRangePicker({
  required BuildContext context,
  required DateTime? startDate,
  required DateTime? endDate,
  required void Function(DateTime start, DateTime end) onSelected,
}) async {
  PickerDateRange? pickedRange = startDate != null && endDate != null
      ? PickerDateRange(startDate, endDate)
      : null;

  await showDialog(
    context: context,
    builder: (dialogCtx) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Select Date Range",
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
                final start = pickedRange!.startDate!;
                final end = pickedRange!.endDate ?? start;
                onSelected(start, end);
              }
            },
            child: const Text("OK"),
          ),
        ],
      );
    },
  );
}

/// Reusable status badge widget for transfer / payment link tables.
class TransferStatusBadge extends StatelessWidget {
  final String status;
  final Color color;

  const TransferStatusBadge({
    super.key,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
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
