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

class ProductWiseSalesReportForAdmin extends StatelessWidget {
  ProductWiseSalesReportForAdmin({super.key});

  final List<Product> petBottlesData = [
    const Product(
      image: 'assets/petBottles/petBottle.png',
      text: '220 ml x 1 Carton',
      count: '4000',
      amount: 2000,
    ),
    const Product(
      image: 'assets/petBottles/petBottle.png',
      text: '330 ml x 24 Pcs',
      count: '4000',
      amount: 2000,
    ),
    const Product(
      image: 'assets/petBottles/petBottle.png',
      text: '500 ml x 24 Pcs',
      count: '4000',
      amount: 2000,
    ),
    const Product(
      image: 'assets/petBottles/petBottle.png',
      text: '1.5 Ltr x 12 Pcs',
      count: '4000',
      amount: 2000,
    ),
  ];

  final List<Product> accessoriesData = [
    const Product(
      image: 'assets/hot&Cool Dispenser.png',
      text: 'Hot & Cool Dispenser',
      count: '350',
      amount: 2000,
    ),
    const Product(
      image: 'assets/bottleRak.png',
      text: 'Bottle Rak',
      count: '350',
      amount: 2000,
    ),
    const Product(
      image: 'assets/icons/miniwaterdispenser.png',
      text: 'Mini Water Dispenser',
      count: '350',
      amount: 2000,
    ),
    const Product(
      image: 'assets/manual pump.png',
      text: 'Manual Pump',
      count: '350',
      amount: 2000,
    ),
    const Product(
      image: 'assets/Tissue.png',
      text: 'Tissue 1*5 150 double ply',
      count: '350',
      amount: 2000,
    ),
  ];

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

  Widget _buildDateSelection(
      BuildContext context, double width, double height) {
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
            child:  HorizontalCalendar(staffRegionId: '',),
          ),
        ),
        const SizedBox(width: 10),
        _buildDateButtons(context, width, height),
      ],
    );
  }

  Widget _buildDateButtons(BuildContext context, double width, double height) {
    return Consumer<AdminProvider>(
      builder: (context, provider, _) => Column(
        children: [
          _buildDateButton(
            width: width,
            height: height,
            text: provider.selectedProductWiseFromDate != null
                ? "From: ${_formatDate(provider.selectedProductWiseFromDate!)}"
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
            Text(text,
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: width / 100,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF545454),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildProductList(double width, double height) {
    return Container(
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
          _buildProductSection(
            title: "Five Gallon Bottle",
            products: [
              const Product(
                image: 'assets/bottle_Img.png',
                text: 'Five Gallon Bottle',
                count: '2000',
                amount: 40000,
              ),
            ],
            width: width,
            height: height,
          ),
          const SizedBox(height: 15),
          _buildProductSection(
            title: "Pet Bottles",
            products: petBottlesData,
            width: width,
            height: height,
          ),
          const SizedBox(height: 15),
          _buildProductSection(
            title: "Accessories",
            products: accessoriesData,
            width: width,
            height: height,
          ),
        ],
      ),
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
            itemBuilder: (context, index) => _buildProductRow(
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
          child: Text('Product',
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  color: Color(0xFF545454),
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              )),
        ),
        Expanded(
          child: Center(
            child: Text('Quantity',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Color(0xFF545454),
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                )),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text('Amount',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    color: Color(0xFF545454),
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                )),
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
                Text(product.text,
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Text(product.count,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  )),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Text('${product.amount.toStringAsFixed(0)} AED',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage(
    String image, {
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
      child: Image.asset(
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
        Text('Product wise sales Report',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: width / 71.11,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            )),
      ],
    );
  }
}
