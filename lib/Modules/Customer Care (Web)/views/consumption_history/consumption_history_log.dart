import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/modals.dart';
import '../../modalClass/Ticket.dart';

class ConsumptionHistoryLog extends StatelessWidget {
  final String customerId;
  const ConsumptionHistoryLog({super.key, required this.customerId});

  // Helper function to check if FOC is the only item (no other items present)
  static bool _shouldShowZeroForFOC(
    ConsumptionModel activity,
    Map<String, dynamic> filledFiveGallonDeposit,
    Map<String, dynamic> filledFiveGallonFacility,
    Map<String, dynamic> waterProduct,
    List<Map<String, dynamic>> productsList,
  ) {
    // If no FOC bottles, don't show 0
    if (activity.focBottles == null || activity.focBottles <= 0) {
      return false;
    }
    
    // Check if there are any other items besides FOC
    bool hasOtherItems = filledFiveGallonDeposit.isNotEmpty ||
                        filledFiveGallonFacility.isNotEmpty ||
                        waterProduct.isNotEmpty ||
                        productsList.isNotEmpty;
    
    // Show 0 only if FOC exists AND no other items
    return !hasOtherItems;
  }

  @override
  Widget build(BuildContext context) {
    print(customerId);
    print("customerIdcustomerId");
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          sizedBoxHT16,

          Container(
            height: height / 10,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
                color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child:      InkWell(
                          onTap: () {
                            back(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          )),),
                    const SizedBox(width: 10),
                    const Text_Widget(
                      text: "Consumption History",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                    const SizedBox(width: 10),

                    Consumer<CustomerCareWebMainProvider>(
                      builder: (context, provider, child) {
                        if (provider.dateRanges.isNotEmpty &&
                            !provider.dateRanges.contains(provider.selectedWeek)) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.selectCusWeekDate(provider.dateRanges.first);
                          });
                        }
                        if (!["Select Month", "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
                            .contains(provider.selectedMonth)) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            provider.selectMonth("Select Month");
                          });
                        }

                        return Row(
                          children: [
                            // Calendar Picker - same as your original code
                            Consumer<ServiceAgreementProvider>(
                              builder: (context, pendPro, child) {
                                return GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        bool isManual = false;

                                        final startController =
                                            TextEditingController(
                                          text: pendPro.fromDate != null
                                              ? "${pendPro.fromDate!.day.toString().padLeft(2, '0')}/${pendPro.fromDate!.month.toString().padLeft(2, '0')}/${pendPro.fromDate!.year}"
                                              : "",
                                        );
                                        final endController = TextEditingController(
                                          text: pendPro.toDate != null
                                              ? "${pendPro.toDate!.day.toString().padLeft(2, '0')}/${pendPro.toDate!.month.toString().padLeft(2, '0')}/${pendPro.toDate!.year}"
                                              : "",
                                        );

                                        String? startError;
                                        String? endError;

                                        return StatefulBuilder(
                                            builder: (context, setState) {
                                          // ✅ DD/MM/YYYY auto-format helper
                                          void autoFormat(
                                              TextEditingController controller,
                                              String value) {
                                            String digits =
                                                value.replaceAll('/', '');
                                            if (digits.length > 8)
                                              digits = digits.substring(0, 8);

                                            String formatted = '';
                                            for (int i = 0;
                                                i < digits.length;
                                                i++) {
                                              if (i == 2 || i == 4)
                                                formatted += '/';
                                              formatted += digits[i];
                                            }

                                            if (formatted != controller.text) {
                                              controller.value = TextEditingValue(
                                                text: formatted,
                                                selection: TextSelection.collapsed(
                                                    offset: formatted.length),
                                              );
                                            }
                                          }

                                          // ✅ Validate date string DD/MM/YYYY
                                          DateTime? parseDate(String text) {
                                            try {
                                              final parts = text.trim().split('/');
                                              if (parts.length != 3) return null;
                                              final day = int.parse(parts[0]);
                                              final month = int.parse(parts[1]);
                                              final year = int.parse(parts[2]);
                                              if (month < 1 || month > 12)
                                                return null;
                                              if (day < 1 || day > 31) return null;
                                              if (year < 2000 || year > 2100)
                                                return null;
                                              return DateTime(year, month, day);
                                            } catch (_) {
                                              return null;
                                            }
                                          }

                                          return AlertDialog(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(20)),
                                            title: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  isManual
                                                      ? "Enter Dates"
                                                      : "Select Date",
                                                  style:
                                                      const TextStyle(fontSize: 16),
                                                ),
                                                IconButton(
                                                  icon: Icon(
                                                    isManual
                                                        ? Icons.calendar_month
                                                        : Icons.edit,
                                                    color: Colors.blue,
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      isManual = !isManual;
                                                      startError = null;
                                                      endError = null;
                                                    });
                                                  },
                                                ),
                                              ],
                                            ),
                                            content: SizedBox(
                                              height: 300,
                                              width: 320,
                                              child: isManual
                                                  ? Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        const SizedBox(height: 20),

                                                        // ✅ From Date field
                                                        TextField(
                                                          controller:
                                                              startController,
                                                          keyboardType:
                                                              TextInputType.number,
                                                          decoration:
                                                              InputDecoration(
                                                            labelText:
                                                                "From Date (DD/MM/YYYY)",
                                                            hintText: "01/01/2025",
                                                            errorText: startError,
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(12),
                                                            ),
                                                          ),
                                                          onChanged: (value) {
                                                            autoFormat(
                                                                startController,
                                                                value);
                                                            setState(() =>
                                                                startError = null);
                                                          },
                                                        ),

                                                        const SizedBox(height: 20),

                                                        // ✅ To Date field
                                                        TextField(
                                                          controller: endController,
                                                          keyboardType:
                                                              TextInputType.number,
                                                          decoration:
                                                              InputDecoration(
                                                            labelText:
                                                                "To Date (DD/MM/YYYY)",
                                                            hintText: "30/01/2025",
                                                            errorText: endError,
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(12),
                                                            ),
                                                          ),
                                                          onChanged: (value) {
                                                            autoFormat(
                                                                endController,
                                                                value);
                                                            setState(() =>
                                                                endError = null);
                                                          },
                                                        ),
                                                      ],
                                                    )
                                                  : SfDateRangePicker(
                                                      selectionMode:
                                                          DateRangePickerSelectionMode
                                                              .range,
                                                      onSelectionChanged: (args) {
                                                        if (args.value
                                                            is PickerDateRange) {
                                                          pendPro
                                                              .setActivityAllDate(
                                                                  args);
                                                        }
                                                      },
                                                      initialSelectedRange:
                                                          PickerDateRange(
                                                              pendPro.fromDate,
                                                              pendPro.toDate),
                                                      maxDate: DateTime.now(),
                                                    ),
                                            ),
                                            actions: [
                                              // Clear button
                                              TextButton(
                                                onPressed: () {
                                                  pendPro.setActivityAllDateClear();
                                                  Navigator.pop(context);
                                                },
                                                child: const Text("Clear",
                                                    style: TextStyle(
                                                        color: Colors.red)),
                                              ),

                                              // OK button
                                              TextButton(
                                                onPressed: () {
                                                  if (isManual) {
                                                    final start = parseDate(
                                                        startController.text);
                                                    final end = parseDate(
                                                        endController.text);

                                                    bool hasError = false;

                                                    if (start == null) {
                                                      setState(() => startError =
                                                          "Invalid date (DD/MM/YYYY)");
                                                      hasError = true;
                                                    }
                                                    if (end == null) {
                                                      setState(() => endError =
                                                          "Invalid date (DD/MM/YYYY)");
                                                      hasError = true;
                                                    }
                                                    if (!hasError &&
                                                        end!.isBefore(start!)) {
                                                      setState(() => endError =
                                                          "End date must be after start date");
                                                      hasError = true;
                                                    }
                                                    if (!hasError &&
                                                        start!.isAfter(
                                                            DateTime.now())) {
                                                      setState(() => startError =
                                                          "Start date cannot be future date");
                                                      hasError = true;
                                                    }

                                                    if (hasError) return;

                                                    pendPro.setActivityAllDate(
                                                      DateRangePickerSelectionChangedArgs(
                                                        PickerDateRange(
                                                            start!, end!),
                                                      ),
                                                    );
                                                  }
                                                  Navigator.pop(context);
                                                },
                                                child: const Text("OK",
                                                    style: TextStyle(
                                                        color: Colors.blue)),
                                              ),
                                            ],
                                          );
                                        });
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: const Color(0xfff9B9B9B)),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_month,
                                            size: 16, color: Colors.black),
                                        const SizedBox(width: 5),
                                          Text(
                                            pendPro.fromDate != null &&
                                                    pendPro.toDate != null
                                                ? "${pendPro.fromDate!.day.toString().padLeft(2, '0')}/${pendPro.fromDate!.month.toString().padLeft(2, '0')}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day.toString().padLeft(2, '0')}/${pendPro.toDate!.month.toString().padLeft(2, '0')}/${pendPro.toDate!.year}"
                                                : "Date",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: pendPro.fromDate != null &&
                                                      pendPro.toDate != null
                                                  ? Colors.black
                                                  : grey9B9B,
                                            ),
                                          ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        pendPro.setActivityAllDateClear();
                                      },
                                      child: const Icon(Icons.replay_rounded,
                                          size: 20, color: Colors.blue),
                                    ),
                                  ],
                                ),
                              ),
                            );
                              },
                            ),
                          ],
                        );

                        },
                    ),
                    const SizedBox(width: 10),
                    Consumer<CustomerCareWebMainProvider>(
                      builder: (context,carePro,child) {
                        return buildProductDropdownField(
                          'Products',
                          carePro
                              .allProductNames, // List of categories
                          carePro
                              .selectedProductName, // ValueNotifier for selected category
                              (value) {
                            carePro.selectedProductName.value =
                                value; // Update selected category
                          },
                          150, // Width
                          40, // Height
                          width / 125, // Font size
                          16, // Icon size
                        );
                      }
                    )
                  ],
                ),
                Consumer2<CustomerCareWebMainProvider,ServiceAgreementProvider>(
                    builder: (context, provider, servPro, child) {
                      return Row(children: [  ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () async {
                          // print("search clicked...... provider.fromDate ${servPro.fromDate}");
                          // provider.filterConsumptionByDate(DateTimeRange(
                          //   start: servPro.fromDate!,
                          //   end: servPro.toDate ?? servPro.fromDate!,
                          // ));
                          await provider.fetchInitialConsumptionHistory(
                            customerId,
                            fromDate: servPro.fromDate!,
                            toDate: servPro.toDate ?? servPro.fromDate!,
                            productName: provider.selectedProductName.value?.productName
                          );
                        },
                        child: Container(
                          width: width / 11.5,
                          height: 35,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                              BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                            ],
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search, color: whiteFFFF, size: width / 50),
                              sizedBoxWT5,
                              Text_Widget(text: "Search", fontSize: width / 118, fontweight: wt500, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                        sizedBoxWT5,
                        // Reset Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            servPro.setActivityAllDateClear();
                            provider.resetConsumptionHistory(customerId);
                            // provider.resetAndFetchActivityLogProvider(provider.tabOptions[ provider. selectedTabIndex]['tab']);
                          },
                          child: Container(
                            width: width / 40,
                            height: height / 17,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: blue3F9D,
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(Icons.replay, color: whiteFFFF, size: width / 50),
                          ),
                        ),
                        sizedBoxWT20,
                        InkWell(
                          onTap: () {
                            provider.exportActivityReportToExcelForCunsumption("consumption history");
                          },
                          child: Container(
                            height: height / 17,
                            width:30,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/images/excel icon.png", scale: 4.5,color: Colors.black,),
                                // sizedBoxWT5,
                                // Text_Widget(text: "Download", fontSize: width / 108, fontweight: wt500, color: Colors.white),
                              ],
                            ),
                          ),
                        ),],);
                    }
                )
              ],
            ),
          ),
          sizedBoxHT16,
          Consumer2<CustomerCareWebMainProvider,ServiceAgreementProvider>(
            builder: (context11, provider, servPro, child) {
              // Defer state updates for dropdowns
              if (provider.dateRanges.isNotEmpty &&
                  !provider.dateRanges.contains(provider.selectedWeek)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  provider.selectCusWeekDate(provider.dateRanges.first);
                });
              }
              if (![
                "Select Month",
                "January",
                "February",
                "March",
                "April",
                "May",
                "June",
                "July",
                "August",
                "September",
                "October",
                "November",
                "December"
              ].contains(provider.selectedMonth)) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  provider.selectMonth("Select Month");
                });
              }

              return Column(
                children: [

                  Container(
                    height: height / 1.2,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          fit: FlexFit.tight,
                          child: Consumer<CustomerCareWebMainProvider>(
                            builder: (context, val, child) {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(color: tableblue, borderRadius: BorderRadius.circular(8)),
                                      height: 54,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: width / 9.5,
                                            child: Text("  SL.No", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text("Product", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Quantity", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),

                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Sale Type", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8.5,
                                            child: Text("Amount", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 7,
                                            child: Text("Total Amount", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),
                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Date", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),

                                          SizedBox(
                                            width: width / 8,
                                            child: Text("Time", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                          ),

                                        ],
                                      ),
                                    ),
                                    Flexible(
                                      fit: FlexFit.tight,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.vertical,
                                        child: Consumer<CustomerCareWebMainProvider>(
                                          builder: (context, tValue, _) {

                                            if (tValue.isLoadingConsumption) {
                                              return Container(
                                                height: height / 2,
                                                width: width,
                                                alignment: Alignment.center,
                                                child: const Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Center(
                                                      child: CircularProgressIndicator(color: Colors.blue,),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                            else if (tValue.filterConsumptionList.isEmpty) {
                                              return Container(
                                                height: height / 2,
                                                width: width,
                                                alignment: Alignment.center,
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "No records found",
                                                      style: GoogleFonts.poppins(
                                                        color: Colors.black54,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: width / 80,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            } else {
                                              return Table(
                                                columnWidths: {
                                                  0: FixedColumnWidth(width / 12.5), // SL.No
                                                  1: FixedColumnWidth(width / 6), // Product
                                                  2: FixedColumnWidth(width / 8), // Quantity
                                                  3 : FixedColumnWidth(width / 7.6), // Payment Type
                                                  4 : FixedColumnWidth(width / 8), // Amount
                                                  5 : FixedColumnWidth(width / 8), // Total Amount
                                                  6 : FixedColumnWidth(width / 8), // Date
                                                  7 : FixedColumnWidth(width / 8), // Time

                                                  },
                                                children: List.generate(tValue.filterConsumptionList.length, (index) {
                                                  // print(tValue.fiveGallonListNew.length.toString() +"kaakakakakakak");
                                                  ConsumptionModel activity = tValue.filterConsumptionList[index];

                                                  // print("khkjkjhkj ${tValue.filterConsumptionList[index].productModel.first.productName}");
                                                  // print("11111111 ${tValue.filterConsumptionList[index].productModel.first.productID}");
                                                  //
                                                  // print(tValue.petBottlesListNew);
                                                  // print(tValue.fiveGallonListNew);
                                                  Color colorRow = index.isEven ? Colors.white : whiteF4F4;

                                                  final startIndex = tValue.consumptionCurrentPageIndex * tValue.consumptionPageSize;
                                                  // Collect all products with non-zero quantities
                                                  List<Map<String, dynamic>> productsList = [];

                                                  // Separate filled five gallon by Deposit and Facility
                                                  Map<String, dynamic> filledFiveGallonDeposit = {};
                                                  Map<String, dynamic> filledFiveGallonFacility = {};
                                                  Map<String, dynamic> waterProduct = {};

                                                  // EXACTLY LIKE SERVICE AGREEMENT: Check fiveGallonBottle map first
                                                  if (activity.fiveGallonBottle != null && activity.fiveGallonBottle!.isNotEmpty) {
                                                    print("Using fiveGallonBottle map: ${activity.fiveGallonBottle}");

                                                    // Check for DEPOSIT
                                                    if (activity.fiveGallonBottle!.containsKey('DEPOSIT') &&
                                                        (double.tryParse(activity.fiveGallonBottle!['DEPOSIT']!.toString() ?? '0') ?? 0) > 0) {
                                                      filledFiveGallonDeposit = {
                                                        'name': 'Five Gallon (Deposit)',
                                                        'quantity': activity.fiveGallonBottle!['DEPOSIT']?.toString() ?? "0",
                                                        'price': ((double.tryParse(activity.fiveGallonBottle!['DEPOSIT_PRICE']?.toString() ?? '0') ?? 0) *
                                                                 (double.tryParse(activity.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ?? 0)),
                                                        'saleType': 'Deposit',
                                                      };
                                                    }

                                                    // Check for FACILITY
                                                    if (activity.fiveGallonBottle!.containsKey('FACILITY') &&
                                                        (double.tryParse(activity.fiveGallonBottle!['FACILITY']!.toString() ?? '0') ?? 0) > 0) {
                                                      filledFiveGallonFacility = {
                                                        'name': 'Five Gallon (Facility)',
                                                        'quantity': activity.fiveGallonBottle!['FACILITY']?.toString() ?? "0",
                                                        'price': 0, // Facility has no amount
                                                        'saleType': 'Facility',
                                                      };
                                                    }

                                                    // Add Water row if TOTAL_COUNT exists and > 0
                                                    if (activity.fiveGallonBottle!.containsKey('TOTAL_COUNT') &&
                                                        (double.tryParse(activity.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0) > 0) {
                                                      double totalCount = double.tryParse(activity.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0;
                                                      double customerPrice = double.tryParse(activity.customerPrice) ?? 0;
                                                      waterProduct = {
                                                        'name': 'Water',
                                                        'quantity': totalCount.toStringAsFixed(0),
                                                        'price': (customerPrice * totalCount).toStringAsFixed(0),
                                                        'saleType': 'Sale',
                                                      };
                                                    }
                                                  } else {
                                                    // Fallback: Use filledFiveGallonCount if fiveGallonBottle map doesn't exist
                                                    if (activity.filledFiveGallonCount != "" && activity.filledFiveGallonCount != '0') {
                                                      double calculatedPrice = ((double.tryParse(activity.customerPrice) ?? 0) *
                                                                               (double.tryParse(activity.filledFiveGallonCount) ?? 0));

                                                      if (calculatedPrice > 0) {
                                                        // Has price = Deposit
                                                        filledFiveGallonDeposit = {
                                                          'name': 'Five Gallon (Deposit)',
                                                          'quantity': activity.filledFiveGallonCount.toString(),
                                                          'price': calculatedPrice,
                                                          'saleType': 'Deposit',
                                                        };
                                                      } else {
                                                        // No price = Facility
                                                        filledFiveGallonFacility = {
                                                          'name': 'Five Gallon (Facility)',
                                                          'quantity': activity.filledFiveGallonCount.toString(),
                                                          'price': 0,
                                                          'saleType': 'Facility',
                                                        };
                                                      }
                                                    }
                                                  }

                                                  // Add all OTHER products from activity.productModel (excluding Five Gallon bottles)
                                                  for (var product in activity.productModel) {
                                                    // Check if it's a Five Gallon product
                                                    bool isFiveGallon = product.productName.toUpperCase().contains('FIVE GALLON') ||
                                                                        product.productCategory.toUpperCase().contains('FIVE GALLON');

                                                    // Skip Five Gallon bottles as they're handled separately above
                                                    if (product.quantity > 0 && !isFiveGallon) {
                                                      productsList.add({
                                                        'name': product.productName,
                                                        'quantity': product.quantity.toString(),
                                                        'price': product.productPlan == 'Facility'
                                                            ? '0'
                                                            : '${(product.quantity * product.productPrice).toStringAsFixed(0)}',
                                                        'saleType': product.productPlan ?? 'Facility',
                                                      });
                                                    }
                                                  }

                                                  // Add all coupons from activity.couponData
                                                  if (activity.couponData != null && activity.couponData.isNotEmpty) {
                                                    for (var coupon in activity.couponData) {
                                                      productsList.add({
                                                        'name': coupon.name,
                                                        'quantity': coupon.quantity.toString(),
                                                        'price': (coupon.quantity * coupon.price).toString(),
                                                        'saleType': 'Sale', // Coupons are typically deposit
                                                      });
                                                    }
                                                  }

                                                  // Add FOC Bottles if exists
                                                  Map<String, dynamic> focBottlesProduct = {};
                                                  if (activity.focBottles != null && activity.focBottles > 0) {
                                                    focBottlesProduct = {
                                                      'name': 'FOC Bottles',
                                                      'quantity': activity.focBottles.toString(),
                                                      'price': '0', // FOC is free
                                                      'saleType': 'FOC',
                                                    };
                                                    print("FOC Bottles found: ${activity.focBottles}, product map: $focBottlesProduct");
                                                  }

                                                  // Calculate row height based on number of products and coupons - including both deposit and facility and water and FOC
                                                  int totalProductCount = productsList.length +
                                                                          (filledFiveGallonDeposit.isNotEmpty ? 1 : 0) +
                                                                          (filledFiveGallonFacility.isNotEmpty ? 1 : 0) +
                                                                          (waterProduct.isNotEmpty ? 1 : 0) +
                                                                          (focBottlesProduct.isNotEmpty ? 1 : 0);
                                                  double rowHeight = totalProductCount > 0 ? (totalProductCount * (height / 25)) : (height / 15);

                                                  // print("ioiuhjkjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjjj $productsList");

                                                  return TableRow(
                                                    decoration: BoxDecoration(color: colorRow),
                                                    children: [

                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: Text("    ${startIndex + index + 1}", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 120)),
                                                        ),
                                                      ),
                                                      /// Products Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 6,
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: (filledFiveGallonDeposit.isNotEmpty || filledFiveGallonFacility.isNotEmpty || waterProduct.isNotEmpty || focBottlesProduct.isNotEmpty || productsList.isNotEmpty)
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              // Filled Five Gallon Deposit - FIRST
                                                              if(filledFiveGallonDeposit.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonDeposit['name'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Filled Five Gallon Facility - SECOND
                                                              if(filledFiveGallonFacility.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonFacility['name'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Water - THIRD
                                                              if(waterProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    waterProduct['name'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // FOC Bottles - FOURTH
                                                              if(focBottlesProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    focBottlesProduct['name']?.toString() ?? 'FOC Bottles',
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // All OTHER Products from productsList (Accessories, Coupons, Pet Bottles, etc.)
                                                              ...productsList.map((item) {
                                                                return Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    item['name'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                );
                                                              }).toList()
                                                            ],
                                                          )
                                                              : Text(
                                                            "No Products",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.grey,
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: width / 140,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      /// Quantity Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 8,
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: (filledFiveGallonDeposit.isNotEmpty || filledFiveGallonFacility.isNotEmpty || waterProduct.isNotEmpty || focBottlesProduct.isNotEmpty || productsList.isNotEmpty)
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              // Filled Five Gallon Deposit Quantity
                                                              if(filledFiveGallonDeposit.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonDeposit['quantity'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Filled Five Gallon Facility Quantity
                                                              if(filledFiveGallonFacility.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonFacility['quantity'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Water Quantity
                                                              if(waterProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    waterProduct['quantity'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // FOC Bottles Quantity
                                                              if(focBottlesProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    focBottlesProduct['quantity']?.toString() ?? '0',
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // All Quantities from productsList
                                                              ...productsList.map((item) {
                                                                return Padding(
                                                                  padding: EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    item['quantity'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    textAlign: TextAlign.center,
                                                                  ),
                                                                );
                                                              }).toList(),
                                                            ]
                                                          )
                                                              : Text(
                                                            "—",
                                                            style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                          ),
                                                        ),
                                                      ),
                                                      /// Sale Type Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 8,
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: (filledFiveGallonDeposit.isNotEmpty || filledFiveGallonFacility.isNotEmpty || waterProduct.isNotEmpty || focBottlesProduct.isNotEmpty || productsList.isNotEmpty)
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              // Filled Five Gallon Deposit Sale Type
                                                              if(filledFiveGallonDeposit.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonDeposit['saleType'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Filled Five Gallon Facility Sale Type
                                                              if(filledFiveGallonFacility.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonFacility['saleType'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Water Sale Type
                                                              if(waterProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    waterProduct['saleType'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // FOC Bottles Sale Type
                                                              if(focBottlesProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    focBottlesProduct['saleType']?.toString() ?? 'FOC',
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // All Sale Types from productsList
                                                              ...productsList.map((item) {
                                                                return Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    item['saleType'].toString(),
                                                                    style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                                    textAlign: TextAlign.center,
                                                                  ),
                                                                );
                                                              }).toList(),
                                                            ],
                                                          )
                                                              : Text(
                                                            "—",
                                                            style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
                                                          ),
                                                        ),
                                                      ),
                                                      /// Amount Column
                                                      TableCell(
                                                        child: Container(
                                                          width: width / 10,
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: (filledFiveGallonDeposit.isNotEmpty || filledFiveGallonFacility.isNotEmpty || waterProduct.isNotEmpty || focBottlesProduct.isNotEmpty || productsList.isNotEmpty)
                                                              ? Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisSize: MainAxisSize.min,
                                                            children: [
                                                              // Filled Five Gallon Deposit Price
                                                              if(filledFiveGallonDeposit.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonDeposit['price'].toString(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Filled Five Gallon Facility Price
                                                              if(filledFiveGallonFacility.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    filledFiveGallonFacility['price'].toString(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // Water Price
                                                              if(waterProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    waterProduct['price'].toString(),
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // FOC Bottles Price
                                                              if(focBottlesProduct.isNotEmpty)
                                                                Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    focBottlesProduct['price']?.toString() ?? '0',
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              // All Prices from productsList
                                                              ...productsList.map((item) {
                                                                return Padding(
                                                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                                                  child: Text(
                                                                    item['price']?.toString() ?? '0',
                                                                    style: GoogleFonts.poppins(
                                                                      color: Colors.black,
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: width / 135,
                                                                    ),
                                                                    textAlign: TextAlign.center,
                                                                  ),
                                                                );
                                                              }).toList(),
                                                            ],
                                                          )
                                                              : Text(
                                                            "—",
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: width / 135,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      /// Total Amount Column - Show 0 if FOC bottles ONLY (no other items), otherwise show GRAND_TOTAL
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: Text(
                                                            _shouldShowZeroForFOC(activity, filledFiveGallonDeposit, filledFiveGallonFacility, waterProduct, productsList)
                                                                ? "0"
                                                                : activity.totalAmount.toString(),
                                                            style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135)
                                                          ),
                                                        ),
                                                      ),

                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: Text(activity.date, style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135)),
                                                        ),
                                                      ),
                                                      TableCell(
                                                        child: Container(
                                                          alignment: Alignment.centerLeft,
                                                          height: rowHeight,
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          child: Text(activity.time, style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135)),
                                                        ),
                                                      ),

                                                    ],
                                                  );
                                                }),
                                              );
                                            }

                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        // ---------------- PAGINATION ----------------
                        if (!provider.isLoadingConsumption)
                          Builder(
                            builder: (context) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      onPressed: provider.hasPreviousPage
                                          ? () => provider.fetchPreviousConsumptionPage(customerId,
                                        fromDate: servPro.fromDate!,
                                        toDate: servPro.toDate ?? servPro.fromDate!,)
                                          : null,
                                      icon: const Icon(Icons.arrow_back_ios),
                                    ),
                                    Row(
                                      children: List.generate(
                                        provider.totalConsumptionPages,
                                            (index) => GestureDetector(
                                          onTap: () {
                                            provider.goToConsumptionPage(customerId,index + 1,
                                              fromDate: servPro.fromDate!,
                                              toDate: servPro.toDate ?? servPro.fromDate!, );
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
                                          ? () => provider.fetchNextConsumptionPage(customerId,
                                        fromDate: servPro.fromDate!,
                                        toDate: servPro.toDate ?? servPro.fromDate!,)
                                          : null,
                                      icon: const Icon(Icons.arrow_forward_ios),
                                    ),
                                  ],
                                ),
                              );
                            }
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),

    );
  }
  Widget tableCellText(String text, double width, double height, {double? customHeight}) {
    return TableCell(
      child: Container(
        alignment: Alignment.centerLeft,
        height: customHeight ?? height / 15,
        child: Text(
          text,
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w500, fontSize: width / 135),
        ),
      ),
    );
  }
  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "From Date";
  }
}



