import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class AllEnquiriesPage extends StatefulWidget {
  final List<AdminEnquiryModel> enquiries;
  final String? routeNumber;
  final String? regionId;

  const AllEnquiriesPage({
    super.key,
    required this.enquiries,
    this.routeNumber,
    this.regionId,
  });

  @override
  State<AllEnquiriesPage> createState() => _AllEnquiriesPageState();
}

class _AllEnquiriesPageState extends State<AllEnquiriesPage> {
  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  bool _hasFiltered = false;

  void _showDateRangeDialog(
    BuildContext context,
    AdminWebProvider adminPro,
    String targetRegionId,
    String targetRouteNo,
  ) {
    bool isManual = false;
    PickerDateRange? tempRange =
        (_selectedFromDate != null && _selectedToDate != null)
            ? PickerDateRange(_selectedFromDate, _selectedToDate)
            : null;

    final startController = TextEditingController(
      text: _selectedFromDate != null
          ? "${_selectedFromDate!.day.toString().padLeft(2, '0')}/${_selectedFromDate!.month.toString().padLeft(2, '0')}/${_selectedFromDate!.year}"
          : "",
    );
    final endController = TextEditingController(
      text: _selectedToDate != null
          ? "${_selectedToDate!.day.toString().padLeft(2, '0')}/${_selectedToDate!.month.toString().padLeft(2, '0')}/${_selectedToDate!.year}"
          : "",
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isManual ? "Enter Dates" : "Select Date Range",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isManual ? Icons.calendar_today : Icons.edit,
                      color: Colors.blue,
                    ),
                    onPressed: () =>
                        setDialogState(() => isManual = !isManual),
                  ),
                ],
              ),
              content: SizedBox(
                height: 300,
                width: 300,
                child: isManual
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 20),
                          TextField(
                            controller: startController,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                              DateInputFormatter(),
                            ],
                            decoration: InputDecoration(
                              labelText: "From Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: endController,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                              DateInputFormatter(),
                            ],
                            decoration: InputDecoration(
                              labelText: "To Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      )
                    : SfDateRangePicker(
                        selectionMode: DateRangePickerSelectionMode.range,
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          if (args.value is PickerDateRange) {
                            tempRange = args.value as PickerDateRange;
                          }
                        },
                        initialSelectedRange: tempRange ??
                            PickerDateRange(
                              _selectedFromDate,
                              _selectedToDate,
                            ),
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () async {
                    Navigator.pop(dialogContext);
                    setState(() {
                      _selectedFromDate = null;
                      _selectedToDate = null;
                      _hasFiltered = true;
                    });
                    if (targetRegionId.isNotEmpty &&
                        targetRouteNo.isNotEmpty) {
                      await adminPro.fetchSavedEnquiriesForRegionAndRoute(
                        targetRegionId,
                        targetRouteNo,
                        null,
                        null,
                        pageIndex: 0,
                        pageSize: 100,
                        isNewQuery: true,
                      );
                    }
                  },
                  child: const Text(
                    "Clear",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    DateTime? start;
                    DateTime? end;

                    if (isManual) {
                      try {
                        List<String> d1 = startController.text.split('/');
                        List<String> d2 = endController.text.split('/');
                        start = DateTime(
                          int.parse(d1[2]),
                          int.parse(d1[1]),
                          int.parse(d1[0]),
                          0,
                          0,
                          0,
                        );
                        end = DateTime(
                          int.parse(d2[2]),
                          int.parse(d2[1]),
                          int.parse(d2[0]),
                          23,
                          59,
                          59,
                          999,
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text("Invalid date format! Use DD/MM/YYYY"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                    } else if (tempRange != null &&
                        tempRange!.startDate != null) {
                      final s = tempRange!.startDate!;
                      final e = tempRange!.endDate ?? s;
                      start = DateTime(s.year, s.month, s.day, 0, 0, 0);
                      end = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                    }

                    if (start != null && end != null) {
                      Navigator.pop(dialogContext);
                      setState(() {
                        _selectedFromDate = start;
                        _selectedToDate = end;
                        _hasFiltered = true;
                      });
                      if (targetRegionId.isNotEmpty &&
                          targetRouteNo.isNotEmpty) {
                        await adminPro.fetchSavedEnquiriesForRegionAndRoute(
                          targetRegionId,
                          targetRouteNo,
                          start,
                          end,
                          pageIndex: 0,
                          pageSize: 100,
                          isNewQuery: true,
                        );
                      }
                    } else {
                      Navigator.pop(dialogContext);
                    }
                  },
                  child: const Text(
                    "OK",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminWebProvider>(context);
    final String targetRegionId =
        (widget.regionId != null && widget.regionId!.isNotEmpty)
            ? widget.regionId!
            : (adminPro.setRegionId.isNotEmpty
                ? adminPro.setRegionId
                : (adminPro.currentRegionId ?? ''));
    final String targetRouteNo =
        (widget.routeNumber != null && widget.routeNumber!.isNotEmpty)
            ? widget.routeNumber!
            : ((adminPro.selectedRoute != null && adminPro.selectedRoute!.isNotEmpty)
                ? adminPro.selectedRoute!
                : (adminPro.currentRouteNo ?? ''));

    final displayedEnquiries = _hasFiltered
        ? adminPro.filteradminEnquiriesList
        : (adminPro.filteradminEnquiriesList.isNotEmpty
            ? adminPro.filteradminEnquiriesList
            : widget.enquiries);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(
          "Enquiries",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: blue8ED0,
        centerTitle: true,
      ),
      body: adminPro.isenquiryListLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Top Bar: Calendar Date Filter Pill & Enquiry Count Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: whiteEBEB),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Calendar UI identical to routeDetailScreen_for_admin
                          GestureDetector(
                            onTap: () => _showDateRangeDialog(
                              context,
                              adminPro,
                              targetRegionId,
                              targetRouteNo,
                            ),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                border: Border.all(color: grey),
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              height: 40,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.calendar_today,
                                      size: 16, color: Colors.grey),
                                  const SizedBox(width: 8),
                                  Text(
                                    _selectedFromDate != null &&
                                            _selectedToDate != null
                                        ? "${_selectedFromDate!.day.toString().padLeft(2, '0')}/${_selectedFromDate!.month.toString().padLeft(2, '0')}/${_selectedFromDate!.year} - ${_selectedToDate!.day.toString().padLeft(2, '0')}/${_selectedToDate!.month.toString().padLeft(2, '0')}/${_selectedToDate!.year}"
                                        : "Select Date Range",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: _selectedFromDate != null &&
                                              _selectedToDate != null
                                          ? Colors.black
                                          : grey9B9B,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Enquiry Count Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F4F8),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: const Color(0xFFD5D9DF)),
                            ),
                            child: Text(
                              "Total Enquiries: ${displayedEnquiries.length}",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF334155),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,

                    // Header Row
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: whiteEBEB),
                      ),
                      child: Consumer<AdminProvider>(
                        builder: (context, value, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: _buildHeaderItems(
                                MediaQuery.of(context).size.width),
                          );
                        },
                      ),
                    ),
                    sizedBoxHT10,

                    // Enquiry Cards List or Empty State
                    displayedEnquiries.isEmpty
                        ? Container(
                            margin: const EdgeInsets.only(top: 30),
                            padding: const EdgeInsets.all(32),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: whiteEBEB),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.event_busy_outlined,
                                  size: 44,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  "No enquiries found",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: grey5454,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: displayedEnquiries.length,
                            itemBuilder: (context, index) {
                              final enquiry = displayedEnquiries[index];
                              return _buildEnquiryCard(
                                  context, enquiry, provider, adminPro);
                            },
                          ),
                  ],
                ),
              ),
            ),
    );
  }
}

Widget _buildEnquiryCard(BuildContext context, AdminEnquiryModel enquiry,
    DashboardScreenProviderForAdmin provider, AdminWebProvider adminPro) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: InkWell(
      onTap: () async {
        provider.setSelectedEnquiry(enquiry);
        provider.showEnquiryDetailScreen();
        await adminPro.fetchAndAssignEnquiryData(enquiry.enquiryId);
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: whiteEBEB),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/web/icons/personWithCircle.png',
                          width: MediaQuery.of(context).size.width / 67.36),
                      sizedBoxWT10,
                      Text(
                        enquiry.customerName,
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: black0000),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset('assets/icons/buildingblackicon.png',
                              width: MediaQuery.of(context).size.width / 67.36),
                          sizedBoxWT10,
                          Text(enquiry.buildingName,
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: 16,
                                      fontWeight: wt600,
                                      color: black1111))),
                        ],
                      ),
                      Row(
                        children: [
                          Image.asset('assets/web/icons/mage_building-b.png',
                              width: MediaQuery.of(context).size.width / 67.36),
                          sizedBoxWT3,
                          Text(enquiry.buildingNumber,
                              style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                      fontSize: 16, color: black1111))),
                          sizedBoxWT10,
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: _buildDetailsRow(
                        MediaQuery.of(context).size.width, enquiry),
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Text('Enquiry -',
                          style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                  fontSize: 16,
                                  color: grey5454,
                                  fontWeight: FontWeight.w400))),
                      sizedBoxWT3,
                      Text(enquiry.salesman,
                          style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500))),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  enquiry.enquiryDate != null
                      ? DateFormat('dd/MM/yyyy HH:mm:a')
                          .format(enquiry.enquiryDate!)
                      : "-",
                  style: GoogleFonts.poppins(
                      textStyle:
                          const TextStyle(fontSize: 13, color: Colors.grey)),
                ),
                sizedBoxHT10,
                _buildStatusBadge(enquiry.enquiryStatus),
                sizedBoxHT10,
                Text_Widget(
                  text: enquiry.addedType,
                  fontSize: 14,
                  fontweight: wt400,
                  color: black1111,
                ),
                sizedBoxHT5,
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildStatusBadge(String? status) {
  final statusUpper = (status ?? '').trim().toUpperCase();
  Color bgColor;
  Color textColor;
  String displayName;

  switch (statusUpper) {
    case 'SALE':
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF2E7D32);
      displayName = 'Saled';
      break;
    case 'SAVED':
      bgColor = const Color(0xFFE3F2FD);
      textColor = const Color(0xFF1565C0);
      displayName = 'Saved';
      break;
    case 'FOLLOW_UP':
      bgColor = const Color(0xFFFFF3E0);
      textColor = const Color(0xFFE65100);
      displayName = 'Follow Up';
      break;
    case 'CANCELLED':
      bgColor = const Color(0xFFFFEBEE);
      textColor = const Color(0xFFC62828);
      displayName = 'Cancelled';
      break;
    case 'NOT_REQUIRED':
      bgColor = const Color(0xFFECEFF1);
      textColor = const Color(0xFF37474F);
      displayName = 'Not Required';
      break;
    case 'COMPLETED':
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF2E7D32);
      displayName = 'Completed';
      break;
    default:
      bgColor = const Color(0xFFF5F5F5);
      textColor = const Color(0xFF616161);
      displayName = statusUpper.isEmpty ? 'Pending' : (status ?? '');
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: textColor.withValues(alpha: 0.3)),
    ),
    child: Text(
      displayName,
      style: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    ),
  );
}

List<Widget> _buildHeaderItems(double width) {
  final List<Map<String, String>> items = [
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
  ];

  return items
      .expand((item) => [
            Row(
              children: [
                Image.asset(item['icon']!, width: width / 67.36),
                sizedBoxWT5,
                Text(item['text']!,
                    style: GoogleFonts.poppins(
                        textStyle: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w400)))),
                sizedBoxWT5,
              ],
            ),
          ])
      .toList();
}

List<Widget> _buildDetailsRow(double width, AdminEnquiryModel enquiry) {
  final List<Map<String, dynamic>> details = [
    {
      'icon': 'assets/icons/call.png',
      'text': enquiry.customerPhone.isNotEmpty
          ? enquiry.customerPhone.join(', ')
          : 'N/A', // Join list into string
      'isBlue': false,
    },
    {
      'icon': 'assets/web/icons/emptyGallonBottleNew.png',
      'text': enquiry.requiredBottles.toString(),
      'isBlue': false,
    },
    {
      'icon': 'assets/icons/floor.png',
      'text': enquiry.floor ?? 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/images/bed.png',
      'text': enquiry.roomNumber ?? 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/images/location.png',
      'text': enquiry.region ?? 'N/A',
      'isBlue': true,
    },
    {
      'icon': 'assets/icons/routeIcon.png',
      'text': enquiry.route ?? 'N/A',
      'isBlue': false,
    },
  ];

  return details
      .expand((detail) => [
            Image.asset(
              detail['icon'],
              width: width / 67.36,
              color: detail['isBlue'] ? blue8ED0 : null,
            ),
            sizedBoxWT5,
            Text(
              detail['text'],
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: detail['isBlue'] ? blue8ED0 : black1111,
                ),
              ),
            ),
            sizedBoxWT5,
          ])
      .toList();
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll('/', '');
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }
    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

