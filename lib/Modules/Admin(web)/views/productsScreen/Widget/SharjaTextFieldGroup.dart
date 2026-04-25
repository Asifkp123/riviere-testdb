
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';


Widget buildTextFieldGroup_Sharja(String location) {
  return Consumer<AdminProvider>(
    builder: (context,value,child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: location,
            fontSize: 16,
            fontweight: wt400,
          ),
          SizedBox(height: 10),
          buildTextFielSharja('Price', '10 AED', null, null, null,
              value.productPriceSharjaController,onChanged: (text) => value.calculateSharjahOfferPrice(),),
          SizedBox(height: 10),
          buildTextFielSharja('Off %', '5', null, null, null,
              value.productOffPriceSharjahController,onChanged: (text) => value.calculateSharjahOfferPrice(),),
          SizedBox(height: 10),
          buildTextFielSharja('Offer Price', '9 AED', null, null, null,value.productOfferPriceSharjahController,readOnly: true),
        ],
      );
    }
  );
}

Widget buildTextFielSharja(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {Function(String)? onChanged,
      bool readOnly = false}) {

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
           onChanged: onChanged,
          ),
        )
      ],
    ),
  );
}



Widget buildTextFieldGroup_SharjaDetailPage(String location) {
  return Consumer<AdminProvider>(
      builder: (context,value,child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: location,
              fontSize: 16,
              fontweight: wt400,
            ),
            SizedBox(height: 10),
            buildTextFielSharjaDetailPage('Price', '10 AED', null, null, null,
              value.productPriceSharjaController,onChanged: (text) => value.calculateSharjahOfferPrice(),readOnly: true),
            SizedBox(height: 10),
            buildTextFielSharjaDetailPage('Off %', '5', null, null, null,
              value.productOffPriceSharjahController,onChanged: (text) => value.calculateSharjahOfferPrice(),readOnly: true),
            SizedBox(height: 10),
            buildTextFielSharjaDetailPage('Offer Price', '9 AED', null, null, null,value.productOfferPriceSharjahController,readOnly: true),
          ],
        );
      }
  );
}

Widget buildTextFielSharjaDetailPage(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {Function(String)? onChanged,
      bool readOnly = false}) {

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
            onChanged: onChanged,
          ),
        )
      ],
    ),
  );
}
