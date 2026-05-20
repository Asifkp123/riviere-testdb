import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/modalClass/MissingAndExcessModel.dart';

/// Missing / excess for one route — uses [AdminProvider] fetch (not Sales Manager).
class MissingExcessAdminRouteScreen extends StatelessWidget {
  final String regionId;
  final String routeNumber;

  const MissingExcessAdminRouteScreen({
    super.key,
    required this.regionId,
    required this.routeNumber,
  });

  void _loadCategory(BuildContext context, String category,
      {DateTime? fromDate, DateTime? toDate}) {
    final day = DateTime.now();
    final firstDate = fromDate ?? DateTime(day.year, day.month, day.day);
    final endDate = toDate ??
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
    final admin = context.read<AdminProvider>();
    admin.fetchMissingProductsAdmin(firstDate, endDate, regionId, routeNumber);
    admin.fetchExcessProductsAdmin(firstDate, endDate, regionId, routeNumber);
  }

  Future<void> _pickFromDate(BuildContext context, AdminProvider admin) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: admin.selectedFromDateMA ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      admin.adminFromDateMA(picked);
      _loadCategory(
          context, admin.selectedRouteCategoryForMissingOrExcessAdjust,
          fromDate: picked, toDate: admin.selectedToDateMA);
    }
  }

  Future<void> _pickToDate(BuildContext context, AdminProvider admin) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: admin.selectedToDateMA ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      if (admin.selectedFromDateMA != null &&
          picked.isBefore(admin.selectedFromDateMA!)) {
        showSnackbar(
            context, "Please select a To Date that is after the From Date");
        return;
      }
      admin.adminToDateMA(picked);
      _loadCategory(
          context, admin.selectedRouteCategoryForMissingOrExcessAdjust,
          fromDate: admin.selectedFromDateMA, toDate: picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Missing / Excess Adjustments',
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () => back(context),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<AdminProvider>(builder: (context, admin, _) {
          final selected = admin.selectedRouteCategoryForMissingOrExcessAdjust;
          return Column(
            children: [
              // Toggle + Date filter in one row
              Row(
                children: [
                  // Toggle switch - takes up available space
                  Expanded(
                    child: CustomToggleSwitchForRoute(
                      selectedContainerColor: blue8ED0,
                      categories: const ['Missing', 'Excess'],
                      selectedCategory: selected,
                      onCategorySelected: (category) {
                        admin
                            .setRouteCategoryForMissingOrExcessAdjust(category);
                        _loadCategory(context, category,
                            fromDate: admin.selectedFromDateMA,
                            toDate: admin.selectedToDateMA);
                      },
                      onToggleIndexChanged: (_) {},
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              // From Date
              InkWell(
                onTap: () => _pickFromDate(context, admin),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: whiteEBEB),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.calendar_month, color: grey5454, size: 14),
                      const SizedBox(width: 3),
                      Text(
                        admin.selectedFromDateMA != null
                            ? DateFormat('dd/MM')
                                .format(admin.selectedFromDateMA!)
                            : "F",
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: grey5454,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              // To Date
              InkWell(
                onTap: () => _pickToDate(context, admin),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: whiteEBEB),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.calendar_month, color: grey5454, size: 14),
                      const SizedBox(width: 3),
                      Text(
                        admin.selectedToDateMA != null
                            ? DateFormat('dd/MM')
                                .format(admin.selectedToDateMA!)
                            : "T",
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: grey5454,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              // Clear button
              InkWell(
                onTap: () {
                  admin.adminFromDateMA(null);
                  admin.adminToDateMA(null);
                  _loadCategory(context, selected);
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.red.withOpacity(0.2)),
                  ),
                  child:
                      Icon(Icons.close, color: Colors.red.shade400, size: 14),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: selected == "Missing"
                    ? _missingViewScreen(context)
                    : _excessViewScreen(context),
              ),
            ],
          );
        }),
      ),
    );
  }
}

Widget _missingViewScreen(BuildContext context) {
  var isWeb = MediaQuery.of(context).size.width > 600;
  var outputDateFormat = DateFormat('dd-MM-yyyy');

  return Consumer<AdminProvider>(builder: (context, adminPro, child) {
    if (adminPro.missingProductsListAdmin.isEmpty) {
      return const Center(
        child: Text_Widget(
          text: "No Data found",
          fontSize: 14,
          fontweight: FontWeight.w500,
          color: Colors.black,
        ),
      );
    }

    return ListView.builder(
      itemCount: adminPro.missingProductsListAdmin.length,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        var item = adminPro.missingProductsListAdmin[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: EdgeInsets.all(isWeb ? 18 : 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFF1F1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.warning_amber_rounded,
                        color: redFF3B30,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Missing Adjustment",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 14 : 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          outputDateFormat.format(item.addedDate),
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Divider(
                  height: 0.04,
                  color: const Color(0xFF9B9B9B).withOpacity(0.4),
                ),
                const SizedBox(height: 10),
                // Column headers
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          "Product",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          "Qty",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Amount",
                          textAlign: TextAlign.right,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: item.productsList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index2) {
                    ProductsForSalesManagerModel item2 =
                        item.productsList[index2];
                    double lineAmount = item2.quantity != 0
                        ? item2.quantity * item2.price
                        : 0.0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blue8ED0,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    item2.productName,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isWeb ? 14 : 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              "${item2.quantity}",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              "${lineAmount.toStringAsFixed(2)} AED",
                              textAlign: TextAlign.right,
                              style: GoogleFonts.poppins(
                                color: redFF3B30,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  });
}

Widget _excessViewScreen(BuildContext context) {
  var isWeb = MediaQuery.of(context).size.width > 600;
  var outputDateFormat = DateFormat('dd-MM-yyyy');

  return Consumer<AdminProvider>(builder: (context, adminPro, child) {
    if (adminPro.excessProductsListAdmin.isEmpty) {
      return const Center(
        child: Text_Widget(
          text: "No Data found",
          fontSize: 14,
          fontweight: FontWeight.w500,
          color: Colors.black,
        ),
      );
    }

    return ListView.builder(
      itemCount: adminPro.excessProductsListAdmin.length,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        var item = adminPro.excessProductsListAdmin[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: EdgeInsets.all(isWeb ? 18 : 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.inventory_2_outlined,
                        color: Colors.orange,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Excess Adjustment",
                          style: GoogleFonts.poppins(
                            color: black1111,
                            fontWeight: FontWeight.w600,
                            fontSize: isWeb ? 14 : 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          outputDateFormat.format(item.addedDate),
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Divider(
                  height: 0.04,
                  color: const Color(0xFF9B9B9B).withOpacity(0.4),
                ),
                const SizedBox(height: 10),
                // Column headers
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          "Product",
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          "Qty",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Amount",
                          textAlign: TextAlign.right,
                          style: GoogleFonts.poppins(
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                            fontSize: isWeb ? 12 : 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: item.productsList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index2) {
                    ProductsForSalesManagerModel item2 =
                        item.productsList[index2];
                    double lineAmount = item2.quantity != 0
                        ? item2.quantity * item2.price
                        : 0.0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.orange,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Flexible(
                                  child: Text(
                                    item2.productName,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isWeb ? 14 : 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              "${item2.quantity}",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              "${lineAmount.toStringAsFixed(2)} AED",
                              textAlign: TextAlign.right,
                              style: GoogleFonts.poppins(
                                color: Colors.orange.shade700,
                                fontWeight: FontWeight.w600,
                                fontSize: isWeb ? 13 : 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  });
}
