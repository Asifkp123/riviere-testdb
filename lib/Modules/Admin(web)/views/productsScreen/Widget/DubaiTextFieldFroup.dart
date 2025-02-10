
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';


Widget buildTextFieldGroup_Dubai(String location) {
  return Consumer<AdminController>(
    builder: (context1,value,child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: location,
            fontSize: 16,
            fontweight: wt400,
          ),
          SizedBox(height: 10),
          buildTextFieldDubai('Off %', '5', null, null, null,value.productOffPriceDubaiController),
          SizedBox(height: 10),
          buildTextFieldDubai('Price', '10 AED', null, null, null,value.productPriceDubaiController),
          SizedBox(height: 10),
          buildTextFieldDubai('Offer Price', '9 AED', null, null, null,value.productOfferPriceDubaiController),
        ],
      );
    }
  );
}

Widget buildTextFieldDubai(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {bool readOnly = false}) {

  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 1,
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(
          height: height ?? 30,
          child: TextField(
            controller: controller,
            maxLines: maxline ?? 1,
            readOnly: readOnly,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}


// for detail page

Widget buildTextFieldGroup_DubaiDetailPage(String location) {
  return Consumer<AdminController>(
    builder: (context1,value,child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: location,
            fontSize: 16,
            fontweight: wt400,
          ),
          SizedBox(height: 10),
          buildTextFieldDubaiDetaiPage('Off %', '5', null, null, null,value.productOffPriceDubaiController,readOnly: true),
          SizedBox(height: 10),
          buildTextFieldDubaiDetaiPage('Price', '10 AED', null, null, null,value.productPriceDubaiController,readOnly: true),
          SizedBox(height: 10),
          buildTextFieldDubaiDetaiPage('Offer Price', '9 AED', null, null, null,value.productOfferPriceDubaiController,readOnly: true),
        ],
      );
    }
  );
}

Widget buildTextFieldDubaiDetaiPage(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {bool readOnly = false}) {

  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 1,
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(
          height: height ?? 30,
          child: TextField(
            controller: controller,
            maxLines: maxline ?? 1,
            readOnly: readOnly,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}