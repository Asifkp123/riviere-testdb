
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';


Widget buildTextFieldGroup_Dubai(String location) {
  return Consumer<AdminProvider>(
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
            buildTextFieldDubai(
              'Price', '10 AED', null, null, null,
              value.productPriceDubaiController,
              onChanged: (text) => value.calculateDubaiOfferPrice(),
            ),
            SizedBox(height: 10),
            buildTextFieldDubai('Off %', '5', null, null, null,
              value.productOffPriceDubaiController,
              onChanged: (text) => value.calculateDubaiOfferPrice(),validator: true,
            ),
            SizedBox(height: 10),
            buildTextFieldDubai('Offer Price', '9 AED', null, null, null,value.productOfferPriceDubaiController,readOnly: true),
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
    TextEditingController controller, {
      Function(String)? onChanged,
      bool readOnly = false,
      bool validator = false, // Enables validation if true
    }) {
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
        SizedBox(height: 1),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(
          height: height ?? 30,
          child: TextFormField(
            controller: controller,
            maxLines: maxline ?? 1,
            readOnly: readOnly,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly], // Allow only numbers
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: onChanged,
            validator: validator
                ? (value) {
              if (value == null || value.isEmpty) {
                return "This field is required";
              }
              if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                return "Only numbers are allowed";
              }
              return null;
            }
                : null,
          ),
        ),
      ],
    ),
  );
}



// for detail page

Widget buildTextFieldGroup_DubaiDetailPage(String location) {
  return Consumer<AdminProvider>(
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
            buildTextFieldDubaiDetaiPage(
                'Price', '10 AED', null, null, null,
                value.productPriceDubaiController,
                onChanged: (text) => value.calculateDubaiOfferPrice(),
                readOnly: true
            ),
            SizedBox(height: 10),
            buildTextFieldDubaiDetaiPage('Off %', '5', null, null, null,
                value.productOffPriceDubaiController,
                onChanged: (text) => value.calculateDubaiOfferPrice(),
                readOnly: true
            ),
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
