import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class Information_Screen extends StatelessWidget {
   Information_Screen({super.key});
List<String>images=[
  "assets/saleExecutive/coupon1.png",
  "assets/saleExecutive/coupon2.png",
  "assets/saleExecutive/coupon3.png",
  "assets/saleExecutive/coupon4.png",

];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Information',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: 'Coupons',
                    fontSize: font15,
                    fontweight: wt600,
                  ),
                ),
        
                sizedBoxHT10,
                Consumer<SalesManProvider>(
                  builder: (context32,salesmanPro,child) {
                    return ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context58, index) {
                        // final item = salesmanPro.informationListForSaleMan[index];
                        return  Container(
                          width: width,
                          height: width * (250 / 705.88),
                          margin: const EdgeInsets.only(bottom: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image:  DecorationImage(image: AssetImage(images[index]),fit: BoxFit.fitHeight
                            ),
        
                          ),
                        );
                      },
                    );
                  }
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class DottedContainer extends StatelessWidget {
  final double width;
  final double height;

  const DottedContainer({
    super.key,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DottedBorderPainter(),
      child: SizedBox(
        width: width,
        height: height,
      ),
    );
  }
}
class DottedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double dashWidth = 3;
    const double dashSpace = 3;
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke;

    Path path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Offset.zero & size,
        const Radius.circular(12),
      ));

    PathMetrics pathMetrics = path.computeMetrics();

    for (PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final Path extractPath =
        pathMetric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
