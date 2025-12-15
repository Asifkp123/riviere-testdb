import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';

class BMViewSalesDetailsScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String fromWhere;
  final String userDesignation;
  final String phoneOrderId;
  final String fromShiftLocation;
  final CustomerDetailsModel customerData;

  const BMViewSalesDetailsScreen({
    super.key,
    required this.customerData,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.fromWhere,
    required this.userDesignation,
    required this.phoneOrderId,
    required this.fromShiftLocation,
  });

  @override
  Widget build(BuildContext context) {
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: true);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () => Navigator.pop(context),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 800;
          final contentWidth = isWide ? 700.0 : constraints.maxWidth;

          return Center(
            child: Container(
              width: contentWidth,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// --- Sales Summary Container ---
                    SalesDetailsContainer_Widget(
                      customerData: customerData,
                      addedByName: addedByName,
                      addedById: addedById,
                      addedByPhone: addedByPhone, viewFrom: 'branchManager',
                    ),

                    sizedBoxHT20,

                    /// --- Orders Section (Only for PHONE_ORDER) ---
                    if (fromWhere == "PHONE_ORDER" &&
                        (salesmanPro.phoneOrderProductsList.isNotEmpty ||
                            salesmanPro.orderedFiveGallonBottles != 0))
                      _buildOrdersSection(context, salesmanPro, width),

                    sizedBoxHT20,

                    /// --- Reschedule Button ---
                    if (fromWhere == "PHONE_ORDER")
                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: isWide ? 350 : double.infinity,
                          child: PrimaryButtonWithIcon_Widget(
                            text: 'Reschedule Phone Order',
                            backgroundColor: blue8ED0,
                            fontSize: font14,
                            fontweight: wt500,
                            height: 45,
                            iconColor: Colors.white,
                            onPressed: () {
                              salesmanPro.clearRescheduleCt();
                              salesmanPro.showRescheduledDialog(
                                  context, phoneOrderId);
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// --- Orders Section Widget ---
  Widget _buildOrdersSection(
      BuildContext context, SalesManProvider salesmanPro, double width) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Orders',
            style: GoogleFonts.poppins(
              fontSize: font16,
              fontWeight: wt600,
              color: Colors.black,
            ),
          ),
          sizedBoxHT10,

          /// Five Gallon Bottles (Optional)
          if (salesmanPro.orderedFiveGallonBottles != 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                'Five Gallon Bottle (${salesmanPro.orderedFiveGallonBottles})',
                style: GoogleFonts.poppins(
                  fontSize: font14,
                  fontWeight: wt400,
                  color: Colors.black,
                ),
              ),
            ),

          /// --- Product List ---
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: salesmanPro.phoneOrderProductsList.length,
            separatorBuilder: (_, __) => const Divider(height: 10),
            itemBuilder: (context, index) {
              final product = salesmanPro.phoneOrderProductsList[index];
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                      style: GoogleFonts.poppins(
                        fontSize: font14,
                        fontWeight: wt500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Text(
                    '${product.totalPrice.toStringAsFixed(2)} AED',
                    style: GoogleFonts.poppins(
                      fontSize: font14,
                      fontWeight: wt500,
                      color: Colors.black,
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
}
