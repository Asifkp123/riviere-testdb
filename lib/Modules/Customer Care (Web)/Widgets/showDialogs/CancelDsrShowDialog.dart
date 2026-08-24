import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';

class CancelDsrShowDialog extends StatefulWidget {
  final String cusId, route, routeId;
  final Map<String, dynamic>? customerDetails;

  const CancelDsrShowDialog({
    super.key,
    required this.cusId,
    required this.route,
    required this.routeId,
    this.customerDetails,
  });

  @override
  State<CancelDsrShowDialog> createState() => _CancelDsrShowDialogState();
}

class _CancelDsrShowDialogState extends State<CancelDsrShowDialog> {
  late DateTime _selectedDate;
  String _selectedReason = 'Financial Constraints';
  bool _isLoading = false;

  /// Pre-computed set of allowed weekday integers (1=Mon … 7=Sun)
  /// computed once in initState — O(1) lookup in selectableDayPredicate.
  late final Set<int> _allowedWeekdays;

  static const Map<String, int> _dayNameToWeekday = {
    'monday': DateTime.monday,
    'tuesday': DateTime.tuesday,
    'wednesday': DateTime.wednesday,
    'thursday': DateTime.thursday,
    'friday': DateTime.friday,
    'saturday': DateTime.saturday,
    'sunday': DateTime.sunday,
  };

  final List<String> _reasons = [
    'Financial Constraints',
    'Dissatisfied with delivery time',
    'Customer On Vacation',
    'Other Reason',
    'No Need',
    'Next Week',
    'Already delivered',
  ];

  @override
  void initState() {
    super.initState();
    _allowedWeekdays = _parseDeliveryDays();
    _selectedDate = _nextAllowedDate(DateTime.now());
  }

  /// Parses the customer's DELIVERY_DAY field into a set of weekday ints.
  Set<int> _parseDeliveryDays() {
    final raw = widget.customerDetails?['DELIVERY_DAY'];
    if (raw == null) return {};
    final List<dynamic> days = raw is List ? raw : [raw];
    final Set<int> result = {};
    for (final d in days) {
      final key = d.toString().trim().toLowerCase();
      final weekday = _dayNameToWeekday[key];
      if (weekday != null) result.add(weekday);
    }
    return result;
  }

  /// Returns [date] itself if it's an allowed delivery day,
  /// otherwise advances to the next allowed day (max 7 days ahead).
  DateTime _nextAllowedDate(DateTime from) {
    if (_allowedWeekdays.isEmpty) return from;
    DateTime candidate = DateTime(from.year, from.month, from.day);
    for (int i = 0; i < 7; i++) {
      if (_allowedWeekdays.contains(candidate.weekday)) return candidate;
      candidate = candidate.add(const Duration(days: 1));
    }
    return from; // fallback (should never reach here)
  }

  /// Convenience getter — true only when delivery days are known.
  bool get _hasDeliveryDays => _allowedWeekdays.isNotEmpty;

  /// Used by showDatePicker to disable non-delivery days.
  bool _isSelectableDay(DateTime day) {
    // If no delivery days are configured, nothing is selectable.
    if (_allowedWeekdays.isEmpty) return false;
    return _allowedWeekdays.contains(day.weekday);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _buildRadioOption(String value) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedReason = value;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<String>(
              value: value,
              groupValue: _selectedReason,
              activeColor: blue3F9D,
              onChanged: (val) {
                setState(() {
                  _selectedReason = val!;
                });
              },
            ),
            Flexible(
              child: Text(
                value,
                style: TextStyle(
                  fontSize: font11,
                  fontWeight: wt400,
                  color: Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const formElementWidth = 800.0;

    return WillPopScope(
      onWillPop: () async => !_isLoading,
      child: AlertDialog(
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: SizedBox(
          width: width / 2,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sizedBoxHT10,
              Center(
                child: Text_Widget(
                  text: "Cancel DSR",
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
              ),
              sizedBoxHT15,

              // Customer Message Field
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, ccProvider, child) {
                  return Container(
                    width: width / 2,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black45, width: 1),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 5, top: 5),
                          child: Text_Widget(
                            text: "   Customer Message",
                            fontSize: font13,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ),
                        TextFormField(
                          controller: ccProvider.messageController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: whiteFFFF,
                            contentPadding: const EdgeInsets.only(left: 10, top: 7),
                            hoverColor: whiteFFFF,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              sizedBoxHT15,

              // Date Picker
              Text_Widget(
                text: "CANCELLED DATE",
                fontSize: font10,
                fontweight: wt500,
                color: Colors.black54,
              ),
              if (_hasDeliveryDays)
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 2),
                  child: Text(
                    "Only delivery days are selectable",
                    style: TextStyle(
                      fontSize: font10,
                      fontWeight: wt400,
                      color: blue3F9D.withOpacity(0.8),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 2),
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          size: 13, color: Colors.orange.shade700),
                      const SizedBox(width: 4),
                      Text(
                        "No delivery days configured — date cannot be selected",
                        style: TextStyle(
                          fontSize: font10,
                          fontWeight: wt400,
                          color: Colors.orange.shade700,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              sizedBoxHT5,
              // Block tap entirely when no delivery days are configured
              InkWell(
                onTap: (_isLoading || !_hasDeliveryDays)
                    ? null
                    : () async {
                        final DateTime today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
                        if (_selectedDate.isBefore(today)) {
                          _selectedDate = _nextAllowedDate(today);
                        }
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: today,
                          lastDate: today.add(const Duration(days: 365)),
                          // Only delivery days are enabled — O(1) per day, no lag
                          selectableDayPredicate: _isSelectableDay,
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.light(
                                  primary: blue3F9D,
                                  onPrimary: Colors.white,
                                  surface: Colors.white,
                                  onSurface: Colors.black87,
                                ),
                                textButtonTheme: TextButtonThemeData(
                                  style: TextButton.styleFrom(
                                    foregroundColor: blue3F9D,
                                  ),
                                ),
                              ),
                              child: child!,
                            );
                          },
                        );
                        if (picked != null && picked != _selectedDate) {
                          setState(() {
                            _selectedDate = picked;
                          });
                        }
                      },
                child: Opacity(
                  // Visually dim the picker when disabled
                  opacity: _hasDeliveryDays ? 1.0 : 0.4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    decoration: BoxDecoration(
                      color: _hasDeliveryDays ? Colors.white : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          DateFormat('yyyy-MM-dd').format(_selectedDate),
                          style: TextStyle(
                            color: _hasDeliveryDays ? Colors.black87 : Colors.grey,
                            fontSize: font12,
                            fontWeight: wt500,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Icon(
                          Icons.calendar_today_outlined,
                          color: _hasDeliveryDays ? blue3F9D : Colors.grey,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxHT15,

              // Reasons Radio Section
              Text_Widget(
                text: "REASON",
                fontSize: font10,
                fontweight: wt500,
                color: Colors.black54,
              ),
              sizedBoxHT5,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRadioOption('Financial Constraints'),
                        _buildRadioOption('Dissatisfied with delivery time'),
                        _buildRadioOption('No Need'),
                        _buildRadioOption('Already delivered'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRadioOption('Customer On Vacation'),
                        _buildRadioOption('Other Reason'),
                        _buildRadioOption('Next Week'),
                      ],
                    ),
                  ),
                ],
              ),
              sizedBoxHT20,

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Cancel Button
                  GestureDetector(
                    onTap: _isLoading
                        ? null
                        : () {
                            Navigator.pop(context);
                          },
                    child: Container(
                      height: height / 15,
                      width: formElementWidth / 3.5,
                      margin: const EdgeInsets.only(right: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 5,
                          )
                        ],
                        border: Border.all(
                          color: black0000.withAlpha(20),
                        ),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: "Cancel",
                          fontSize: font11,
                          fontweight: wt600,
                          color: blue3F9D,
                        ),
                      ),
                    ),
                  ),

                   // Submit Button
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context1, ccProvider, child) {
                      return _isLoading
                          ? const CircularProgressIndicator()
                          : GestureDetector(
                              onTap: () async {
                                if (ccProvider.messageController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please enter a customer message."),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                  return;
                                }

                                if (widget.customerDetails == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Customer details are unavailable."),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                  return;
                                }

                                // --- Confirmation dialog (mirrors OrderCancellationConfirmation) ---
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    backgroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    title: const Text(
                                      "Confirmation",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16,
                                      ),
                                    ),
                                    content: const Text(
                                      "Would you like to proceed with canceling the DSR?",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    actions: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: OutlinedButton(
                                              onPressed: () => Navigator.pop(ctx, false),
                                              style: OutlinedButton.styleFrom(
                                                foregroundColor: blue3F9D,
                                                side: BorderSide(color: blue3F9D),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(25),
                                                ),
                                              ),
                                              child: const Text("No"),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: ElevatedButton(
                                              onPressed: () => Navigator.pop(ctx, true),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: blue3F9D,
                                                foregroundColor: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(25),
                                                ),
                                              ),
                                              child: const Text("Yes"),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );

                                if (confirmed != true) return;

                                setState(() {
                                  _isLoading = true;
                                });

                                try {
                                  Map<String, dynamic> cData = Map<String, dynamic>.from(widget.customerDetails ?? {});
                                  if (!cData.containsKey('CUSTOMER_ID') || (cData['CUSTOMER_ID']?.toString().isEmpty ?? true)) {
                                    cData['CUSTOMER_ID'] = widget.cusId;
                                  }
                                  await ccProvider.cancelDsrByCustomerCare(
                                    customerData: cData,
                                    cancellationReason: _selectedReason,
                                    customerMessage: ccProvider.messageController.text,
                                    selectedDate: _selectedDate,
                                    route: widget.route,
                                    routeId: widget.routeId,
                                    context: context,
                                  );

                                  if (mounted) {
                                    Navigator.pop(context);
                                    ccProvider.messageController.clear();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("DSR Cancelled Successfully"),
                                        backgroundColor: Colors.green,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Failed to cancel DSR: $e"),
                                        backgroundColor: Colors.red,
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                } finally {
                                  if (mounted) {
                                    setState(() {
                                      _isLoading = false;
                                    });
                                  }
                                }
                              },
                              child: Container(
                                height: height / 15,
                                width: formElementWidth / 3.5,
                                decoration: BoxDecoration(
                                  color: blue3F9D,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurStyle: BlurStyle.outer,
                                      blurRadius: 5,
                                    )
                                  ],
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Center(
                                  child: Text_Widget(
                                    text: "Submit",
                                    fontSize: font11,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
