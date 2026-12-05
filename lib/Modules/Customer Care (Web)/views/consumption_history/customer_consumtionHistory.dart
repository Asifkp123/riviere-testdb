import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../modalClass/Ticket.dart';

class ConsumptionHistoryLogScreen extends StatefulWidget {
  final String customerId;

  const ConsumptionHistoryLogScreen({Key? key, required this.customerId})
      : super(key: key);

  @override
  State<ConsumptionHistoryLogScreen> createState() =>
      _ConsumptionHistoryLogScreenState();
}

class _ConsumptionHistoryLogScreenState
    extends State<ConsumptionHistoryLogScreen> {
  DateTimeRange? _selectedDateRange;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<CustomerCareWebMainProvider>()
          .fetchInitialConsumptionHistory(widget.customerId);
    });
  }

  String _formatDateRange(DateTimeRange? range) {
    if (range == null) return "Select Date";
    final df = DateFormat("dd-MMM-yyyy");
    if (range.start == range.end) {
      return df.format(range.start);
    } else {
      return "${df.format(range.start)} to ${df.format(range.end)}";
    }
  }

  void _openDatePicker() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: SizedBox(
            height: 350,
            width: 400,
            child: SfDateRangePicker(
              selectionMode: DateRangePickerSelectionMode.range,
              showActionButtons: true,
              onCancel: () {
                Navigator.pop(context);
              },
              onSubmit: (value) {
                if (value is PickerDateRange) {
                  setState(() {
                    _selectedDateRange = DateTimeRange(
                      start: value.startDate!,
                      end: value.endDate ?? value.startDate!,
                    );
                  });
                }
                Navigator.pop(context);
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(title: const Text("Consumption History")),
          body: Column(
            children: [
              // ---------------- FILTER PANEL ----------------
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _openDatePicker,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            _formatDateRange(_selectedDateRange),
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        provider.filterConsumptionByDate(_selectedDateRange);
                      },
                      child: const Text("Search"),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _selectedDateRange = null;
                        });
                        provider.fetchInitialConsumptionHistory(
                            widget.customerId);
                      },
                      child: const Text("Reset"),
                    ),
                  ],
                ),
              ),

              // ---------------- TABLE ----------------
              Expanded(
                child: provider.isLoadingConsumption
                    ? const Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor:
                    MaterialStateProperty.all(Colors.grey[200]),
                    columns: const [
                      DataColumn(label: Text("SL. No")),
                      DataColumn(label: Text("Order Number")),
                      DataColumn(label: Text("Date")),
                      DataColumn(label: Text("DSR Bottles")),
                      DataColumn(label: Text("Sale Count")),
                      DataColumn(label: Text("Payment Type")),
                      DataColumn(label: Text("Total Amount")),
                    ],
                    rows: List.generate(
                      provider.filterConsumptionList.length,
                          (index) {
                        final ConsumptionModel item =
                        provider.filterConsumptionList[index];
                        // final slNo = (provider.consumptionCurrentPageIndex - 1) *
                        //     provider.consumptionPageSize +
                        //     (index + 1); // continues across pages
                        final startIndex = provider.consumptionCurrentPageIndex * provider.consumptionPageSize;
                        return DataRow(
                          cells: [
                            DataCell(Text((startIndex + index + 1).toString())), // SL Number
                            DataCell(Text(item.orderNumber)),
                            DataCell(Text(DateFormat("dd-MMM-yyyy")
                                .format(item.addedDate))),
                            DataCell(Text(item.dsrCount.toString())),
                            DataCell(Text(item.saledCount.toString())),
                            DataCell(Text(item.paymentType)),
                            DataCell(Text(item.totalAmount)),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),

              // ---------------- PAGINATION ----------------
              if (!provider.isLoadingConsumption)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: provider.hasPreviousPage
                            ? () => provider.fetchPreviousConsumptionPage(
                            widget.customerId)
                            : null,
                        icon: const Icon(Icons.arrow_back),
                      ),
                      Row(
                        children: List.generate(
                          provider.totalPages,
                              (index) => GestureDetector(
                            onTap: () {
                              provider.goToConsumptionPage(widget.customerId,index + 1, );
                            },
                            child: Container(
                              margin:
                              const EdgeInsets.symmetric(horizontal: 4.0),
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: provider.consumptionCurrentPageIndex == index + 1
                                    ? Colors.blue
                                    : Colors.grey[300],
                              ),
                              child: Text(
                                "${index + 1}",
                                style: TextStyle(
                                  color: provider.consumptionCurrentPageIndex == index + 1
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: provider.hasNextPage
                            ? () => provider.fetchNextConsumptionPage(
                            widget.customerId)
                            : null,
                        icon: const Icon(Icons.arrow_forward),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
