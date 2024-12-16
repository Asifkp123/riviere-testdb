import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';

class ProductWiseSaleScreen extends StatelessWidget {
  const ProductWiseSaleScreen({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Salesmanhomescreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesReportFromDate) {
      dateProvider.salesReportFromDate(picked); // Update the date via provider
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<Salesmanhomescreencontroller>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales",
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => _selectDate(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        homeProvider.selectedSalesReportFromDate != null
                            ? Text(DateFormat('dd/MM/yyyy').format(
                                homeProvider.selectedSalesReportFromDate!))
                            : Text("From Date"),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Padding(padding: EdgeInsets.only(left: 10),
                child: Text_Widget(text: 'Five Gallon Bottle', fontSize: font13,fontweight: wt600,color: black1111,)),
                sizedBoxHT10,
                const OrderStatusCard1(
                    text: "5 Gallon Bottle",
                    iconName: 'assets/bottle_Img.png',
                    count: 0),
                sizedBoxHT10,
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text("Pet Bottles",style: TextStyle(fontWeight: wt600,fontSize: font13,color: black1111),),
                ),
                sizedBoxHT10,
                OrderStatusCard1(
                    text: "220 ml x 1 Carton",
                    iconName: 'assets/petBottles/b330ml.png',
                    count: 0),
                sizedBoxHT10,
                OrderStatusCard1(
                    text: "330 ml x 24 Pcs",
                    iconName: 'assets/petBottles/b330ml.png',
                    count: 0),
                sizedBoxHT10,
                OrderStatusCard1(
                    text: "500 ml x 24 Pcs",
                    iconName: 'assets/petBottles/b500ml.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "1.5 Ltr x 12 Pcs",
                    iconName: 'assets/petBottles/b1.5l.png',
                    count: 0),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text("Accessories",style: TextStyle(fontWeight: wt600,fontSize: font13,color: black1111),),
                ),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Hot & Cool Dispenser",
                    iconName: 'assets/hot&Cool Dispenser.png',
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Bottle Rak",
                    iconName: "assets/images/bottle rak.png",
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Mini Water Dispenser",
                    iconName: "assets/miniwaterdispenser.png",
                    count: 0),
                SizedBox(height: 10),
                OrderStatusCard1(
                    text: "Manual Pump",
                    iconName: "assets/manual pump.png",
                    count: 0),
                sizedBoxHT10,
                OrderStatusCard1(
                    text: "Tissue 1x5 150 Doubly ply",
                    iconName: "assets/Tissue.png",
                    count: 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OrderStatusCard1 extends StatelessWidget {
  const OrderStatusCard1(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          Spacer(),
          Text_Widget(
            color: black0000,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
