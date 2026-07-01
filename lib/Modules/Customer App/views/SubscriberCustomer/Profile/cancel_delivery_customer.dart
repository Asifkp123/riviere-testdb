import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'previous_cancelled_delivery.dart';

class CancelDeliveryCustomerScreen extends StatelessWidget {
  final dynamic customerData;
  bool hasCancelled;
  String? reason;
  CancelDeliveryCustomerScreen({super.key, required this.customerData, required this.hasCancelled, required this.reason});

  final List<String> commonReasons = [
    "Out of town",
    "Still have stock",
    "No cash available",
    "Delivery not required today",
    "Other"
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: const Text_Widget(
            text: "Cancel Delivery", fontSize: 18, fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: const Color(0xFFF9F9F9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<CustomerProvider>(
        builder: (context, val, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: hasCancelled == false?Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: blueDBF3FF.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: blueDBF3FF),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: blue2C3F),
                      sizedBoxWT15,
                      Expanded(
                        child: Text(
                          "Please select a reason for cancelling today's delivery. This helps us improve our service.",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: blue2C3F,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,
                Center(
                  child: Consumer<CustomerProvider>(
                    builder: (context1, custPro, _) {
                      return InkWell(
                        onTap: () async {
                          if (custPro.isLoadingCancellations) {
                            return;
                          }
                          SharedPreferences prefs = await SharedPreferences.getInstance();
                          String? custId = prefs.getString("customerId");
                          if (custId != null) {
                            custPro.fetchCustomerCancellations(custId);
                          }
                          callNext(const PreviousCancelledDeliveryPage(), context);
                        },
                        child: Container(
                          height: MediaQuery.of(context).size.height / 16,
                          width: MediaQuery.of(context).size.width / 2.2,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: whiteFFFF),
                            boxShadow: [
                              BoxShadow(
                                color: whiteEBEB,
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text_Widget(
                              text: "Previous Cancelled",
                              fontSize: 12,
                              fontweight: FontWeight.w600,
                              color: blue3F9D,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                ),
                sizedBoxHT25,
                _buildDatePickerSection(context, val),
                sizedBoxHT25,
                const Text_Widget(
                  text: "Select Reason",
                  fontSize: 16,
                  fontweight: FontWeight.w600,
                ),
                sizedBoxHT15,
                ...commonReasons.map((reason) => _buildReasonTile(reason, val)).toList(),
                if (val.isOtherSelected) ...[
                  sizedBoxHT15,
                  TextField(
                    controller: val.otherReasonController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Enter your reason here...",
                      hintStyle: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF9F9F9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: blue2C3F),
                      ),
                    ),
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                ],
                sizedBoxHT40,
                Consumer<CustomerProvider>(
                  builder: (context,custPro,_) {
                    return InkWell(
                      onTap: () {
                        if(custPro.isDeliveryAdded)return;
                        String reason = custPro.isOtherSelected ? custPro.otherReasonController.text : (custPro.selectedCancelReason ?? "");
                        if (reason.isEmpty) {
                          showSnackbar(context, "Please select or enter a reason");
                          return;
                        }
                        custPro.cancelTodaysDelivery(reason, context);
                      },
                      child: Container(
                        width: width,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: redFF3010.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: custPro.isDeliveryAdded
                              ? const SizedBox(
                            height: 25,
                            width: 25,
                            child: CircularProgressIndicator(color: Colors.white,),
                          ):
                          Text(
                            "Submit",
                            style: GoogleFonts.poppins(
                              fontSize: font11,
                              fontWeight: wt600,
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ],
            ):
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: blueDBF3FF.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: blueDBF3FF),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: blue2C3F),
                        sizedBoxWT15,
                        Expanded(
                          child: Text(
                            "Your delivery for today has already been cancelled due to the reason: '$reason'.",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: blue2C3F,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT25,
                  Consumer<CustomerProvider>(
                    builder: (context1, custPro, _) {
                      return InkWell(
                        onTap: () async {
                          if (custPro.isLoadingCancellations) {
                            return;
                          }
                          SharedPreferences prefs = await SharedPreferences.getInstance();
                          String? custId = prefs.getString("customerId");
                          if (custId != null) {
                            custPro.fetchCustomerCancellations(custId);
                          }
                          callNext(const PreviousCancelledDeliveryPage(), context);
                        },
                        child: Container(
                          height: MediaQuery.of(context).size.height / 16,
                          width: MediaQuery.of(context).size.width / 2.2,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: whiteFFFF),
                            boxShadow: [
                              BoxShadow(
                                color: whiteEBEB,
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text_Widget(
                              text: "Previous Cancelled",
                              fontSize: 12,
                              fontweight: FontWeight.w600,
                              color: blue3F9D,
                              textAlign: TextAlign.center,
                            ),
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
      ),
    );
  }

  Widget _buildDatePickerSection(BuildContext context, CustomerProvider val) {
    final allowedWeekdays = _parseDeliveryDays(customerData.serviceDay);
    final hasDeliveryDays = allowedWeekdays.isNotEmpty;
    final DateTime today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    DateTime initialDate = val.selectedCancelDeliveryDate ?? _nextAllowedDate(today, allowedWeekdays);
    if (initialDate.isBefore(today)) {
      initialDate = _nextAllowedDate(today, allowedWeekdays);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "CANCELLED DATE",
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
        ),
        if (hasDeliveryDays)
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 4),
            child: Text(
              "Only delivery days are selectable",
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: blue2C3F.withOpacity(0.8),
                fontStyle: FontStyle.italic,
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 4),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded,
                    size: 13, color: Colors.orange.shade700),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    "No delivery days configured — date cannot be selected",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Colors.orange.shade700,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        sizedBoxHT5,
        InkWell(
          onTap: (!hasDeliveryDays)
              ? null
              : () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: initialDate,
                    firstDate: today,
                    lastDate: today.add(const Duration(days: 365)),
                    selectableDayPredicate: (day) => allowedWeekdays.contains(day.weekday),
                    builder: (context, child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: ColorScheme.light(
                            primary: blue2C3F,
                            onPrimary: Colors.white,
                            surface: Colors.white,
                            onSurface: Colors.black87,
                          ),
                          textButtonTheme: TextButtonThemeData(
                            style: TextButton.styleFrom(
                              foregroundColor: blue2C3F,
                            ),
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (picked != null && picked != initialDate) {
                    val.setSelectedCancelDeliveryDate(picked);
                  }
                },
          child: Opacity(
            opacity: hasDeliveryDays ? 1.0 : 0.4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: hasDeliveryDays ? Colors.white : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    DateFormat('yyyy-MM-dd').format(initialDate),
                    style: GoogleFonts.poppins(
                      color: hasDeliveryDays ? Colors.black87 : Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Icon(
                    Icons.calendar_today_outlined,
                    color: hasDeliveryDays ? blue2C3F : Colors.grey,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  static const Map<String, int> _dayNameToWeekday = {
    'monday': DateTime.monday,
    'tuesday': DateTime.tuesday,
    'wednesday': DateTime.wednesday,
    'thursday': DateTime.thursday,
    'friday': DateTime.friday,
    'saturday': DateTime.saturday,
    'sunday': DateTime.sunday,
  };

  Set<int> _parseDeliveryDays(String serviceDay) {
    if (serviceDay == '_' || serviceDay.isEmpty) return {};
    final List<String> days = serviceDay.split(',');
    final Set<int> result = {};
    for (final d in days) {
      final key = d.trim().toLowerCase();
      final weekday = _dayNameToWeekday[key];
      if (weekday != null) result.add(weekday);
    }
    return result;
  }

  DateTime _nextAllowedDate(DateTime from, Set<int> allowedWeekdays) {
    if (allowedWeekdays.isEmpty) return from;
    DateTime candidate = DateTime(from.year, from.month, from.day);
    for (int i = 0; i < 7; i++) {
      if (allowedWeekdays.contains(candidate.weekday)) return candidate;
      candidate = candidate.add(const Duration(days: 1));
    }
    return from;
  }

  Widget _buildReasonTile(String reason, CustomerProvider val) {
    bool isSelected = val.selectedCancelReason == reason;
    return InkWell(
      onTap: () {
        val.setSelectedCancelReason(reason);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? blue2C3F.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? blue2C3F : Colors.grey.shade200,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? blue2C3F : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue2C3F,
                        ),
                      ),
                    )
                  : null,
            ),
            sizedBoxWT15,
            Text(
              reason,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: isSelected ? blue2C3F : Colors.black,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
