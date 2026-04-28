
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';


Widget buildTextFieldGroup_Ajman(String location) {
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
          buildTextFielAjman('Price', '10 AED', null, null, null,
              value.productPriceAjmanController,onChanged: (text) => value.calculateAjmanOfferPrice(),),
          SizedBox(height: 10),
          buildTextFielAjman('Off %', '5', null, null, null,
              value.productOffPriceAjmanController,onChanged: (text) => value.calculateAjmanOfferPrice(),),
          SizedBox(height: 10),
          buildTextFielAjman('Offer Price', '9 AED', null, null, null,value.productOfferPriceAjmanController,readOnly: true),

        ],
      );
    }
  );
}

Widget buildTextFielAjman(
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
// details Page............

Widget buildTextFieldGroup_AjmanDetailPage(String location) {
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
            buildTextFielAjmanDetailPage('Price', '10 AED', null, null, null,
              value.productPriceAjmanController,onChanged: (text) => value.calculateAjmanOfferPrice(),readOnly: true),

            SizedBox(height: 10),
            buildTextFielAjmanDetailPage('Off %', '5', null, null, null,
              value.productOffPriceAjmanController,onChanged: (text) => value.calculateAjmanOfferPrice(),readOnly: true),
            SizedBox(height: 10),
            buildTextFielAjmanDetailPage('Offer Price', '9 AED', null, null, null,value.productOfferPriceAjmanController,readOnly: true),

          ],
        );
      }
  );
}

Widget buildTextFielAjmanDetailPage(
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
            onChanged: (text) {
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}
