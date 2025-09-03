import 'dart:async';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/ServiceAgrementProvider.dart';

// Helper class for Selector
class Tuple2<T1, T2> {
  final T1 item1;
  final T2 item2;
  Tuple2(this.item1, this.item2);
}

class ServiceAgremenScreen extends StatefulWidget {
  final String fromWhere;

  const ServiceAgremenScreen({required this.fromWhere, super.key});

  @override
  _ServiceAgremenScreenState createState() => _ServiceAgremenScreenState();
}

class _ServiceAgremenScreenState extends State<ServiceAgremenScreen> {
  bool _isLayoutReady = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _isLayoutReady = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final servicePro = Provider.of<ServiceAgreementProvider>(context, listen: false);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: Column(
          children: [
            Container(
              height: height / 10,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IgnorePointer(
                        ignoring: !_isLayoutReady,
                        child: InkWell(
                          onTap: _isLayoutReady ? () => back(context) : null,
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text_Widget(
                        text: "Service Agreement",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                      const SizedBox(width: 10),
                      IconDropDown(fromWhere: widget.fromWhere),
                      sizedBoxWT5,
                      Selector<ServiceAgreementProvider, Tuple2<DateTime?, DateTime?>>(
                        selector: (context, provider) => Tuple2(provider.fromDate, provider.toDate),
                        builder: (context, dateRange, child) {
                          return LayoutBuilder(
                            builder: (context, constraints) {
                              return IgnorePointer(
                                ignoring: !_isLayoutReady,
                                child: GestureDetector(
                                  onTap: constraints.maxWidth > 0 && _isLayoutReady
                                      ? () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text("Date"),
                                        content: SizedBox(
                                          height: 300,
                                          width: 300,
                                          child: SfDateRangePicker(
                                            maxDate: DateTime.now(),
                                            selectionMode: DateRangePickerSelectionMode.range,
                                            onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                              if (args.value is PickerDateRange) {
                                                servicePro.setActivityAllDate(args);
                                              }
                                            },
                                            initialSelectedRange: PickerDateRange(dateRange.item1, dateRange.item2),
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(context),
                                            child: const Text("OK"),
                                          ),
                                          TextButton(
                                            onPressed: () => servicePro.setActivityAllDateClear(),
                                            child: const Text("Clear"),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                      : null,
                                  child: Container(
                                    height: 40,
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey.shade400),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_month, size: 16, color: Colors.black26),
                                        const SizedBox(width: 5),
                                        Text(
                                          dateRange.item1 != null && dateRange.item2 != null
                                              ? "${dateRange.item1!.day}/${dateRange.item1!.month}/${dateRange.item1!.year} - ${dateRange.item2!.day}/${dateRange.item2!.month}/${dateRange.item2!.year}"
                                              : " Date ",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: dateRange.item1 != null && dateRange.item2 != null ? Colors.black : grey9B9B,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                      sizedBoxWT5,
                      Selector<ServiceAgreementProvider, String>(
                        selector: (context, provider) => provider.selectedWeek ?? 'Select Week',
                        builder: (context, selectedWeek, child) {
                          return Container(
                            width: width / 7,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Center(
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: grey4F4F,
                                        size: 20,
                                      ),
                                    ),
                                    isExpanded: true,
                                    items: servicePro.dateRangesdd.map((item) {
                                      return DropdownMenuItem(
                                        value: item,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: cl000000,
                                              ),
                                            ),
                                            const Divider(
                                              color: clF2F2F2,
                                              thickness: 1,
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    value: selectedWeek,
                                    onChanged: _isLayoutReady
                                        ? (value) {
                                      if (_debounce?.isActive ?? false) _debounce!.cancel();
                                      _debounce = Timer(const Duration(milliseconds: 300), () {
                                        servicePro.selectCusWeekDate(value!);
                                        servicePro.weekClear();
                                      });
                                    }
                                        : null,
                                    buttonStyleData: ButtonStyleData(width: width / 8),
                                    dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                                    menuItemStyleData: MenuItemStyleData(height: height / 12),
                                    selectedItemBuilder: (BuildContext context) {
                                      return servicePro.dateRangesdd.map((item) {
                                        return Container(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            item,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              color: selectedWeek == "Select Week" ? clB4B4B4 : cl000000,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                        );
                                      }).toList();
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxWT5,
                      Selector<ServiceAgreementProvider, String>(
                        selector: (context, provider) => provider.selectedMonth ?? 'Select Month',
                        builder: (context, selectedMonth, child) {
                          const months = [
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
                          ];
                          return Container(
                            width: width / 7,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Center(
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    iconStyleData: const IconStyleData(
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: grey4F4F,
                                        size: 20,
                                      ),
                                    ),
                                    isExpanded: true,
                                    items: months.map((item) {
                                      return DropdownMenuItem(
                                        value: item,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: cl000000,
                                              ),
                                            ),
                                            const Divider(
                                              color: clF2F2F2,
                                              thickness: 1,
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    value: selectedMonth,
                                    onChanged: _isLayoutReady
                                        ? (value) {
                                      if (_debounce?.isActive ?? false) _debounce!.cancel();
                                      _debounce = Timer(const Duration(milliseconds: 300), () {
                                        servicePro.selectMonth(value!);
                                        servicePro.updateWeeksForMonth(value);
                                        servicePro.monthClear();
                                      });
                                    }
                                        : null,
                                    buttonStyleData: ButtonStyleData(width: width / 8),
                                    dropdownStyleData: DropdownStyleData(maxHeight: height / 3),
                                    menuItemStyleData: const MenuItemStyleData(),
                                    selectedItemBuilder: (BuildContext context) {
                                      return months.map((item) {
                                        return Container(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            item,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              color: selectedMonth == "Select Month" ? clB4B4B4 : cl000000,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ),
                                          ),
                                        );
                                      }).toList();
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxWT5,
                    ],
                  ),
                  Selector<ServiceAgreementProvider, Tuple2<bool, String>>(
                    selector: (context, provider) => Tuple2(
                      provider.isAgreementFilterBool,
                      provider.tabOptions[provider.selectedTabIndex]['label'],
                    ),
                    builder: (context, data, child) {
                      final isFilterActive = data.item1;
                      final selectedLabel = data.item2;
                      return Row(
                        children: [
                          IgnorePointer(
                            ignoring: !_isLayoutReady,
                            child: InkWell(
                              onTap: _isLayoutReady
                                  ? () {

                                if (_debounce?.isActive ?? false) _debounce!.cancel();
                                _debounce = Timer(const Duration(milliseconds: 300), () {
                                  servicePro.fetchCountOfTotalAgreements(selectedLabel);
                                  servicePro.fetchInitalPendingTasks(selectedLabel, widget.fromWhere, context);
                                });
                              }
                                  : null,
                              child: Container(
                                height: 40,
                                width: 160,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: isFilterActive ? blue3F9D : clr818181,
                                  borderRadius: BorderRadius.circular(27),
                                ),
                                alignment: Alignment.center,
                                child: const Text_Widget(
                                  text: 'Apply',
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: whiteF4F4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          IgnorePointer(
                            ignoring: !_isLayoutReady,
                            child: InkWell(
                              onTap: _isLayoutReady
                                  ? () {
                                print("jjjjjjjjjjjjjjjjjjjjj selectedLabel $selectedLabel");
                                if (_debounce?.isActive ?? false) _debounce!.cancel();
                                _debounce = Timer(const Duration(milliseconds: 300), () async {

                                  servicePro.resetAndFetchPendingTaskProvider(selectedLabel, widget.fromWhere, context);

                                });
                              }
                                  : null,
                              child: Container(
                                width: 40,
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue3F9D,
                                ),
                                child: const Icon(
                                  Icons.replay,
                                  size: 20,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            sizedBoxHT8,
            Expanded(
              child: Selector<ServiceAgreementProvider, String>(
                selector: (context, provider) => provider.tabOptions[provider.selectedTabIndex]['label'],
                builder: (context, selectedLabel, child) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _buildTabContent(selectedLabel, widget.fromWhere),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(String selectedLabel, String fromWhere) {
    switch (selectedLabel) {
      case "New":
        return NewServiceAgreementScreen(key: const ValueKey('new'), fromWhere: fromWhere);
      case "Extra":
        return ExtraServiceAgreementScreen(key: const ValueKey('extra'), fromWhere: fromWhere);
      case "Return":
        return ReturnServiceAgreementScreen(key: const ValueKey('return'), fromWhere: fromWhere);
      case "Lost":
        return LostServiceAgreementScreen(key: const ValueKey('lost'), fromWhere: fromWhere);
      case "Cancel":
        return CancelServiceAgreementScreen(key: const ValueKey('cancel'), fromWhere: fromWhere);
      default:
        return NewServiceAgreementScreen(key: const ValueKey('new'), fromWhere: fromWhere);
    }
  }
}

class IconDropDown extends StatefulWidget {
  final String fromWhere;

  const IconDropDown({super.key, required this.fromWhere});

  @override
  State<IconDropDown> createState() => _IconDropDownState();
}

class _IconDropDownState extends State<IconDropDown> {
  bool _isInitialized = false;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_isInitialized) {
        Provider.of<ServiceAgreementProvider>(context, listen: false).initializeTabOptions(context, widget.fromWhere);
        _isInitialized = true;
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Selector<ServiceAgreementProvider, Tuple2<int, List<Map<String, dynamic>>>>(
      selector: (context, provider) => Tuple2(provider.selectedTabIndex, provider.tabOptions),
      builder: (context, data, child) {
        final selectedTabIndex = data.item1;
        final tabOptions = data.item2;
        return Container(
          height: 40,
          width: 180,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400, width: 1),
            borderRadius: BorderRadius.circular(30),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: selectedTabIndex,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: grey4F4F,
                size: 20,
              ),
              isExpanded: true,
              items: [
                const DropdownMenuItem<int>(
                  value: -1,
                  enabled: false,
                  child: Text(
                    'Service Agreement',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ...tabOptions.asMap().entries.map((entry) {
                  int index = entry.key;
                  Map<String, dynamic> option = entry.value;
                  return DropdownMenuItem<int>(
                    value: index,
                    child: Text(
                      option['label'],
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  );
                }).toList(),
              ],
              onChanged: (int? newIndex) {
                if (newIndex != null && newIndex != -1) {
                  if (_debounce?.isActive ?? false) _debounce!.cancel();
                  _debounce = Timer(const Duration(milliseconds: 300), () {
                    final provider = Provider.of<ServiceAgreementProvider>(context, listen: false);
                    provider.selectedTabIndex = newIndex;
                    provider.notifyListeners();
                    provider.tabOptions[newIndex]['action'](context, widget.fromWhere);
                  });
                }
              },
            ),
          ),
        );
      },
    );
  }
}