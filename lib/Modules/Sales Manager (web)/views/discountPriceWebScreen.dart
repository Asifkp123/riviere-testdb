import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales Manager (web)/controllers/salesManagerWebProvider.dart';
import 'package:riviere/Modules/SalesManager/modalClass/discountPriceModel.dart';
import 'package:riviere/Modules/SalesManager/modalClass/discountProductModelClass.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

final DateFormat dateTimeFormat = DateFormat('dd-MM-yyyy hh:mm a');

class DiscountPriceWebScreen extends StatefulWidget {
  final String regionId;
  final String addedRegion;
  final String addedById;

  const DiscountPriceWebScreen({
    super.key,
    required this.regionId,
    required this.addedRegion,
    required this.addedById,
  });

  @override
  State<DiscountPriceWebScreen> createState() => _DiscountPriceWebScreenState();
}

class _DiscountPriceWebScreenState extends State<DiscountPriceWebScreen> {
  String _selectedSubTab = 'Pending'; // Pending, Approved, Reject

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final pro = Provider.of<SalesManagerWebProvider>(context, listen: false);
      pro.setSelectedDiscountPriceType('WATER_PRICE');
      pro.updateDiscountPrice('Pending');
      pro.fetchDiscountPriceOverView();
      _fetchDataForType('WATER_PRICE', 'Pending');
    });
  }

  void _fetchDataForType(String type, String subTab) {
    final pro = Provider.of<SalesManagerWebProvider>(context, listen: false);
    
    DateTime? fromDate = pro.dpFromDateTime;
    DateTime? toDate = pro.dpToDateTime;
    DateTime day = DateTime.now();
    
    DateTime firstDate = fromDate ?? DateTime(day.year, day.month, day.day);
    DateTime endDate = toDate ??
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

    pro.setDpFromDate(firstDate);
    pro.setDpTODate(endDate);

    final String statusString = subTab == 'Pending'
        ? 'PENDING'
        : subTab == 'Approved'
            ? 'APPROVED'
            : 'REJECTED';

    if (type == 'WATER_PRICE') {
      pro.fetchDiscountPrice(statusString, firstDate, endDate);
    } else {
      pro.updatePetBottleDiscountStatus(subTab);
      pro.fetchPetBottleDiscountApprovals(statusString, firstDate, endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: Appbar_Widget(
        title: "Discount Price Approval",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Overview Status Counts
              Consumer<SalesManagerWebProvider>(
                builder: (context, pro, _) {
                  final pending = pro.discountPriceOverViewList
                      .where((s) => s == 'PENDING')
                      .length;
                  final approved = pro.discountPriceOverViewList
                      .where((s) => s == 'APPROVED')
                      .length;
                  final rejected = pro.discountPriceOverViewList
                      .where((s) => s == 'REJECTED')
                      .length;

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C4BA6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildOverviewCol(
                            "Pending Discounts", pending.toString()),
                        const SizedBox(width: 8),
                        _buildOverviewCol("Approved", approved.toString()),
                        const SizedBox(width: 8),
                        _buildOverviewCol("Rejected", rejected.toString()),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Category Selector Tabs
              Consumer<SalesManagerWebProvider>(
                builder: (context, salesManagerPro, _) {
                  return Row(
                    children: [
                      Expanded(
                        child: _buildTypeButton(
                            "Water Price", 'WATER_PRICE', salesManagerPro),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildTypeButton(
                            "Pet Bottle", 'PET_BOTTLE', salesManagerPro),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // Sub-Tabs Pending, Approved, Rejected
              Row(
                children: [
                  _buildSubTabButton('Pending'),
                  const SizedBox(width: 8),
                  _buildSubTabButton('Approved'),
                  const SizedBox(width: 8),
                  _buildSubTabButton('Reject'),
                ],
              ),
              const SizedBox(height: 16),

              // From / To Date Pickers
              _buildDatePickerRow(),
              const SizedBox(height: 20),

              // List of Discount Price Cards
              Expanded(
                child: Consumer<SalesManagerWebProvider>(
                  builder: (context, smHPro, _) {
                    final isPetBottle = smHPro.selectedDiscountPriceType == 'PET_BOTTLE';

                    if (isPetBottle) {
                      if (smHPro.isFetchingPetBottleDiscounts) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF2C4BA6),
                          ),
                        );
                      }
                      if (smHPro.petBottleDiscountApprovalList.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.money_off,
                                  size: 64, color: Color(0xFF94A3B8)),
                              const SizedBox(height: 12),
                              Text(
                                "No Discount Requests Found",
                                style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF64748B)),
                              ),
                            ],
                          ),
                        );
                      }
                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isDesktop ? 2 : 1,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: isDesktop ? 1.75 : 1.25,
                        ),
                        itemCount: smHPro.petBottleDiscountApprovalList.length,
                        itemBuilder: (context, index) {
                          final item = smHPro.petBottleDiscountApprovalList[index];
                          return _buildPetBottleDiscountCard(
                            context: context,
                            customerType: item,
                            smHPro: smHPro,
                          );
                        },
                      );
                    } else {
                      if (smHPro.discountPriceDataList.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.money_off,
                                  size: 64, color: Color(0xFF94A3B8)),
                              const SizedBox(height: 12),
                              Text(
                                "No Discount Requests Found",
                                style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF64748B)),
                              ),
                            ],
                          ),
                        );
                      }
                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isDesktop ? 2 : 1,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: isDesktop ? 1.95 : 1.45,
                        ),
                        itemCount: smHPro.discountPriceDataList.length,
                        itemBuilder: (context, index) {
                          final item = smHPro.discountPriceDataList[index];
                          return _buildDiscountCard(
                            context: context,
                            customerType: item,
                            smHPro: smHPro,
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewCol(String title, String count) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
              color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          count,
          style: GoogleFonts.poppins(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _buildTypeButton(
      String title, String type, SalesManagerWebProvider pro) {
    final isSelected = pro.selectedDiscountPriceType == type;
    return InkWell(
      onTap: () {
        pro.setSelectedDiscountPriceType(type);
        pro.fetchDiscountPriceOverView();
        _fetchDataForType(type, _selectedSubTab);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2C4BA6) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF2C4BA6)),
        ),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: isSelected ? Colors.white : const Color(0xFF2C4BA6),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubTabButton(String tab) {
    final isSelected = _selectedSubTab == tab;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedSubTab = tab;
          });
          final pro =
              Provider.of<SalesManagerWebProvider>(context, listen: false);
          pro.updateDiscountPrice(tab);
          _fetchDataForType(pro.selectedDiscountPriceType, tab);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color:
                isSelected ? const Color(0xFF10B981) : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              tab == 'Reject' ? 'Rejected' : tab,
              style: GoogleFonts.poppins(
                color: isSelected ? Colors.white : const Color(0xFF475569),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePickerRow() {
    final smHPro = Provider.of<SalesManagerWebProvider>(context);

    return Row(
      children: [
        Expanded(
          child: _buildDatePicker(
            title:
                smHPro.dpFromDate.isNotEmpty ? smHPro.dpFromDate : "From Date",
            onTap: () {
              selectDateDialogue(
                context: context,
                lastDate: DateTime.now(),
                firstDate: DateTime(2015),
                initialDate: DateTime.now(),
                iconColor: const Color(0xFF2C4BA6),
                onDateSelected: (DateTime date) {
                  smHPro.setDpFromDate(date);
                  smHPro.fetchDiscountPriceOverView();
                  _triggerDataFetch();
                },
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDatePicker(
            title: smHPro.dpToDate.isNotEmpty ? smHPro.dpToDate : "To Date",
            onTap: () {
              selectDateDialogue(
                context: context,
                lastDate: DateTime.now(),
                firstDate: DateTime(2015),
                initialDate: DateTime.now(),
                iconColor: const Color(0xFF2C4BA6),
                onDateSelected: (DateTime date) {
                  if (smHPro.dpFromDateTime != null) {
                    smHPro.setDpTODate(date);
                    smHPro.fetchDiscountPriceOverView();
                    _triggerDataFetch();
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker(
      {required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFCBD5E1)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: GoogleFonts.poppins(
                    fontSize: 12, color: const Color(0xFF334155))),
            const Icon(Icons.calendar_month_outlined,
                size: 16, color: Color(0xFF2C4BA6)),
          ],
        ),
      ),
    );
  }

  void _triggerDataFetch() {
    final pro = Provider.of<SalesManagerWebProvider>(context, listen: false);
    final String statusString = _selectedSubTab == 'Pending'
        ? 'PENDING'
        : _selectedSubTab == 'Approved'
            ? 'APPROVED'
            : 'REJECTED';

    if (pro.dpFromDateTime != null && pro.dpToDateTime != null) {
      if (pro.selectedDiscountPriceType == 'WATER_PRICE') {
        pro.fetchDiscountPrice(
            statusString, pro.dpFromDateTime!, pro.dpToDateTime!);
      } else {
        pro.fetchPetBottleDiscountApprovals(
            statusString, pro.dpFromDateTime!, pro.dpToDateTime!);
      }
    }
  }

  Widget _buildDiscountCard({
    required BuildContext context,
    required DiscountPriceModel customerType,
    required SalesManagerWebProvider smHPro,
  }) {
    final isPending = _selectedSubTab == 'Pending';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              spreadRadius: 1)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  customerType.customerCategory ?? 'Residence',
                  style: GoogleFonts.poppins(
                      color: const Color(0xFF10B981),
                      fontWeight: FontWeight.w600,
                      fontSize: 11),
                ),
              ),
              Text(
                () {
                  final status = customerType.approvalStatus;
                  if (status == "PENDING") {
                    return dateTimeFormat.format(customerType.enquiryDate);
                  } else if (status == "APPROVED") {
                    return dateTimeFormat.format(customerType.approvedDate);
                  } else {
                    return dateTimeFormat.format(customerType.rejectedDate);
                  }
                }(),
                style: GoogleFonts.poppins(
                    fontSize: 11, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            customerType.buildingName,
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: const Color(0xFF1E293B)),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.corporate_fare_outlined,
                  size: 14, color: Color(0xFF94A3B8)),
              const SizedBox(width: 4),
              Text(
                "Room: ${customerType.roomNumber} | Floor: ${customerType.floor} | Route: ${customerType.route}",
                style: GoogleFonts.poppins(
                    fontSize: 12, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Customer: ${customerType.customerName}",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500, fontSize: 12)),
                  Text("Phone: ${customerType.customerPhone}",
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: const Color(0xFF64748B))),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Bottles Required:",
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: const Color(0xFF64748B))),
                      Text(customerType.requiredBottles.toString(),
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600, fontSize: 13)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Original Price:",
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: const Color(0xFF64748B))),
                      Text(
                          "${customerType.customerPrice.toStringAsFixed(2)} AED",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
              "Added By: ${customerType.addedBy.isNotEmpty ? customerType.addedBy : 'N/A'}",
              style: GoogleFonts.poppins(
                  fontSize: 11, color: const Color(0xFF64748B))),
          if (isPending) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextFormField(
                      controller: customerType.discountController,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: "Enter Discount Price",
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                      ),
                      onChanged: (value) {
                        customerType.discountPrice =
                            double.tryParse(value) ?? 0.0;
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () async {
                      final confirm =
                          await _showActionConfirm(context, "reject");
                      if (confirm == true) {
                        smHPro.rejectDiscountPrice(
                          customerType.discountController.text,
                          customerType.enquiryId.isNotEmpty
                              ? customerType.enquiryId
                              : customerType.docId,
                          customerType.customerId,
                          customerType.requestType,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Discount Rejected Successfully"),
                              backgroundColor: Colors.red),
                        );
                        _fetchDataForType(
                            smHPro.selectedDiscountPriceType, _selectedSubTab);
                      }
                    },
                    child: Text("Reject",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () async {
                      final discountText = customerType.discountController.text;
                      if (discountText.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Please enter the discount price"),
                              backgroundColor: Colors.orange),
                        );
                        return;
                      }
                      final confirm =
                          await _showActionConfirm(context, "approve");
                      if (confirm == true) {
                        smHPro.approveDiscountPrice(
                          discountText,
                          customerType.enquiryId.isNotEmpty
                              ? customerType.enquiryId
                              : customerType.docId,
                          customerType.customerId,
                          customerType.requestType,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Discount Approved Successfully"),
                              backgroundColor: Colors.green),
                        );
                        _fetchDataForType(
                            smHPro.selectedDiscountPriceType, _selectedSubTab);
                      }
                    },
                    child: Text("Approve",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<bool?> _showActionConfirm(BuildContext context, String action) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          "Confirm ${action.toUpperCase()}",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        content: Text(
            "Are you sure you want to $action this price discount request?"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: action == 'approve'
                    ? const Color(0xFF10B981)
                    : const Color(0xFFEF4444)),
            onPressed: () => Navigator.pop(context, true),
            child: Text("Confirm", style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildPetBottleDiscountCard({
    required BuildContext context,
    required PetBottleDiscountModel customerType,
    required SalesManagerWebProvider smHPro,
  }) {
    final isPending = _selectedSubTab == 'Pending';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              spreadRadius: 1)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  customerType.customerCategory ?? 'Residence',
                  style: GoogleFonts.poppins(
                      color: const Color(0xFF10B981),
                      fontWeight: FontWeight.w600,
                      fontSize: 11),
                ),
              ),
              Text(
                () {
                  if (customerType.addedByDate != null) {
                    return dateTimeFormat.format(customerType.addedByDate!);
                  }
                  return '';
                }(),
                style: GoogleFonts.poppins(
                    fontSize: 11, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            customerType.buildingName,
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: const Color(0xFF1E293B)),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.corporate_fare_outlined,
                  size: 14, color: Color(0xFF94A3B8)),
              const SizedBox(width: 4),
              Text(
                "Room: ${customerType.roomNumber} | Floor: ${customerType.floor} | Route: ${customerType.route}",
                style: GoogleFonts.poppins(
                    fontSize: 12, color: const Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Customer: ${customerType.customerName}",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500, fontSize: 12)),
                  Text("Phone: ${customerType.customerPhone}",
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: const Color(0xFF64748B))),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      shrinkWrap: true,
                      children: customerType.products.asMap().entries.map((entry) {
                        int index = entry.key;
                        DiscountedProductModel product = entry.value;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text(
                                  product.productName,
                                  style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                flex: 2,
                                child: Container(
                                  height: 32,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: const Color(0xFFCBD5E1)),
                                  ),
                                  child: TextFormField(
                                    controller: product.priceController,
                                    textAlign: TextAlign.center,
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600),
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(vertical: 6),
                                      prefixText: "AED ",
                                      prefixStyle: TextStyle(fontSize: 10, color: Color(0xFF64748B)),
                                    ),
                                    onChanged: (value) {
                                      smHPro.updateDiscountProductPrice(
                                        customerType.docId,
                                        index,
                                        double.tryParse(value) ?? product.productPrice,
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Qty: ${product.count}",
                                style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
              "Added By: ${customerType.addedByName.isNotEmpty ? customerType.addedByName : 'N/A'}",
              style: GoogleFonts.poppins(
                  fontSize: 11, color: const Color(0xFF64748B))),
          if (isPending) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: () async {
                      final confirm =
                          await _showActionConfirm(context, "reject");
                      if (confirm == true) {
                        await smHPro.updatePetBottleDiscountApprovalStatus(
                          context,
                          customerType,
                          "REJECTED",
                          "",
                        );
                        _fetchDataForType(
                            smHPro.selectedDiscountPriceType, _selectedSubTab);
                      }
                    },
                    child: Text("Reject",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: () async {
                      final confirm =
                          await _showActionConfirm(context, "approve");
                      if (confirm == true) {
                        await smHPro.updatePetBottleDiscountApprovalStatus(
                          context,
                          customerType,
                          "APPROVED",
                          "",
                        );
                        _fetchDataForType(
                            smHPro.selectedDiscountPriceType, _selectedSubTab);
                      }
                    },
                    child: Text("Approve",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
