import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';

class Product {
  final String image;
  final String text;
  final String count;
  final double amount;

  const Product({
    required this.image,
    required this.text,
    required this.count,
    required this.amount,
  });
}

class ProductDetail {
  final String productId;
  final String productName;
  final String imageUrl;
  final int count;
  final double productTotal;

  ProductDetail({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.count,
    required this.productTotal,
  });

  ProductDetail copyWith({
    String? productId,
    String? productName,
    String? imageUrl,
    int? count,
    double? productTotal,
  }) {
    return ProductDetail(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      imageUrl: imageUrl ?? this.imageUrl,
      count: count ?? this.count,
      productTotal: productTotal ?? this.productTotal,
    );
  }
}

class ProductWiseSalesReportForAdmin extends StatelessWidget {
  ProductWiseSalesReportForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _buildHeader(context, width),
                ),
                const SliverPadding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                ),
                SliverToBoxAdapter(
                  child: _buildMainContent(context, width, height),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMainContent(BuildContext context, double width, double height) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: const Color(0xFFEBEBEB)),
      ),
      child: Column(
        children: [
          _buildDateSelection(context, width, height),
          const SizedBox(height: 20),
          _buildProductList(width, height),
        ],
      ),
    );
  }

  Widget _buildDateSelection(BuildContext context, double width,
      double height) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: HorizontalCalendar(staffRegionId: ''),
          ),
        ),
        const SizedBox(width: 10),
        _buildDateButtons(context, width, height),
      ],
    );
  }

  Widget _buildDateButtons(BuildContext context, double width, double height) {
    return Consumer<AdminProvider>(
      builder: (context, provider, _) =>
          Column(
            children: [
              _buildDateButton(
                width: width,
                height: height,
                text: provider.selectedProductWiseFromDate != null
                    ? "From: ${_formatDate(
                    provider.selectedProductWiseFromDate!)}"
                    : "From Date",
                onPressed: () => provider.selectProductWiseFromDate(context),
              ),
              const SizedBox(height: 8),
              _buildDateButton(
                width: width,
                height: height,
                text: provider.selectedProductWiseToDate != null
                    ? "To: ${_formatDate(provider.selectedProductWiseToDate!)}"
                    : "To Date",
                onPressed: () => provider.selectProductWiseToDate(context),
              ),
            ],
          ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  Widget _buildDateButton({
    required double width,
    required double height,
    required String text,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
      child: Container(
        width: width / 8.5,
        height: height / 17,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEBEBEB)),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.calendar_month_outlined,
                color: Colors.black,
                size: width / 60,
              ),
            ),
            Text(
              text,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: width / 100,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF545454),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductList(double width, double height) {
    return Consumer<AdminProvider>(
      builder: (context, adPro, child) {
        if (adPro.productReportIsLoadingForAdmin) {
          return const Center(child: CircularProgressIndicator());
        }

        // Check if all data is empty
        if (adPro.fiveGallonBottleCountForAdmin == 0 &&
            adPro.productReportPetBottlesForAdmin.isEmpty &&
            adPro.productReportAccessoriesForAdmin.isEmpty) {
          return Center(
            child: Text(
              'No data found',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),
            ),
          );
        }  return Container(
          padding: EdgeInsets.symmetric(
            horizontal: width / 80,
            vertical: width / 80,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFEBEBEB)),
          ),
          child: Column(
            children: [
              adPro.fiveGallonBottleCountForAdmin > 0
                  ? _buildProductSection(
                title: "Five Gallon Bottle",
                products: [
                  Product(
                    image: 'assets/bottle_Img.png',
                    text: 'Five Gallon Bottle',
                    count: adPro.fiveGallonBottleCountForAdmin.toString(),
                    amount: adPro.fiveGallonBottleCountForAdmin *
                        adPro.fiveGallonPriceForAdmin,
                  ),
                ],
                width: width,
                height: height,
              )
                  : const SizedBox.shrink(),
              const SizedBox(height: 15),
              adPro.productReportPetBottlesForAdmin.isNotEmpty
                  ? _buildProductSection(
                title: "Pet Bottles",
                products: adPro.productReportPetBottlesForAdmin
                    .map((item) =>
                    Product(
                      image:  'assets/petBottles/petBottle.png',
                      text: item.productName,
                      count: item.count.toString(),
                      amount: item.productTotal,
                    ))
                    .toList(),
                width: width,
                height: height,
              )
                  : const SizedBox.shrink(),
              const SizedBox(height: 15),
              adPro.productReportAccessoriesForAdmin.isNotEmpty
                  ? _buildProductSection(
                title: "Accessories",
                products: adPro.productReportAccessoriesForAdmin.map((item) {
                  // Map productName to the corresponding image path from accessoriesData
                  String imagePath;
                  switch (item.productName) {
                    case 'Hot & Cool Dispenser':
                      imagePath = 'assets/hot&Cool Dispenser.png';
                      break;
                    case 'Bottle Rak':
                      imagePath = 'assets/bottleRak.png';
                      break;
                    case 'Mini Water Dispenser':
                      imagePath = 'assets/icons/miniwaterdispenser.png';
                      break;
                    case 'Manual Pump':
                      imagePath = 'assets/manual pump.png';
                      break;
                    case 'Tissue 1*5 150 double ply':
                      imagePath = 'assets/Tissue.png';
                      break;
                    default:
                      imagePath = 'assets/hot&Cool Dispenser.png'; // Fallback image
                  }
                  return Product(
                    image: imagePath,
                    text: item.productName,
                    count: item.count.toString(),
                    amount: item.productTotal,
                  );
                }).toList(),
                width: width,
                height: height,
              )
                  : const SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProductSection({
    required String title,
    required List<Product> products,
    required double width,
    required double height,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        border: Border.all(color: const Color(0xFFEBEBEB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(),
          const SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) =>
                _buildProductRow(
                  product: products[index],
                  width: width,
                  height: height,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            'Product',
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                color: Color(0xFF545454),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: Text(
              'Quantity',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              'Amount',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProductRow({
    required Product product,
    required double width,
    required double height,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                _buildProductImage(
                  product.image,
                  width: width,
                  height: height,
                ),
                Flexible(
                  child: Text(
                    product.text,
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                product.count,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${product.amount.toStringAsFixed(0)} AED',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage(String image, {
    required double width,
    required double height,
  }) {
    return Container(
      height: height / 19,
      width: width / 20,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0D0D0D),
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ],
        color: Colors.white,
      ),
      child: image.startsWith('http')
          ? Image.network(
        image,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
      )
          : Image.asset(
        image,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double width) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        InkWell(
          onTap: () => provider.backToRoutScreen(),
          child: Icon(Icons.arrow_back_ios_new, size: width / 53.33),
        ),
        const SizedBox(width: 5),
        Text(
          'Product wise sales Report',
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: width / 71.11,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
