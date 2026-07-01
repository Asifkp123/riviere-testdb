import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

// class costomerCanceled_Widget extends StatefulWidget {
//   const costomerCanceled_Widget({super.key});
//
//   @override
//   State<costomerCanceled_Widget> createState() => _costomerCanceled_WidgetState();
// }
//
// class _costomerCanceled_WidgetState extends State<costomerCanceled_Widget> {
//
//   String? selectedReason;
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery
//         .of(context)
//         .size
//         .height;
//     var width = MediaQuery
//         .of(context)
//         .size
//         .width;
//     return Padding(
//       padding: const EdgeInsets.only(left: 16, right: 16),
//       child: Column(
//         children: [
//           Column(
//             children: [
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                       activeColor: blue8ED0,
//                       value: 'Financial Constraints',
//                       groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() {});
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Financial Constraints",
//                       color: black0000,
//                       fontSize: font12,
//                       fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                       value: 'Dissatisfied with delivery time',
//                       groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() {});},
//                     ),
//                   ),
//                   Text_Widget(text: "Dissatisfied with delivery time",
//                       color: black0000,
//                       fontSize: font12,
//                       fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                       value: 'Customer On Vacation',
//                       groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() {});
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Customer On Vacation",
//                       color: black0000,
//                       fontSize: font12,
//                       fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                       value: 'Other Reason',
//                       groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() {});
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Other Reason",
//                       color: black0000,
//                       fontSize: font12,
//                       fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//             ],
//           ),
//         ],
//       ),
//     );
//   }}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Make sure to import provider

class CustomerCanceledWidget extends StatelessWidget {
  const CustomerCanceledWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Consumer<SalesManProvider>(
        builder: (context, salesmanPro, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildRadioRow(context, 'Financial Constraints', height),
                Divider(height: height / 1000, color: grey9B9B),
                _buildRadioRow(context, 'Dissatisfied with delivery time', height),
                Divider(height: height / 1000, color: grey9B9B),
                _buildRadioRow(context, 'Customer On Vacation', height),
                Divider(height: height / 1000, color: grey9B9B),
                _buildRadioRow(context, 'Other Reason', height),
                if (salesmanPro.selectedCancelReason == 'Other Reason') ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    child: TextField(
                      controller: salesmanPro.otherCancelReasonController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: "Please enter details for Other Reason...",
                        hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      style: const TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ),
                ],
                Divider(height: height / 1000, color: grey9B9B),
                _buildRadioRow(context, 'No Need', height),
                Divider(height: height / 1000, color: grey9B9B),
                _buildRadioRow(context, 'Next Week', height),
                Divider(height: height / 1000, color: grey9B9B),
                _buildRadioRow(context, 'Already delivered', height),
                Divider(height: height / 1000, color: grey9B9B),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRadioRow(BuildContext context, String value, double height) {
    return InkWell(
      onTap: () {
        context.read<SalesManProvider>().setSelectedReason(value); // Update provider on tap
      },
      child: Row(
        children: [
          Transform.scale(
            scale: 1.1,
            child: Selector<SalesManProvider, String?>(
              selector: (_, provider) => provider.selectedCancelReason,
              builder: (context, selectedCancelReason, child) {
                return Radio<String>(
                  value: value,
                  groupValue: selectedCancelReason,
                  onChanged: (newValue) {
                    context.read<SalesManProvider>().setSelectedReason(newValue!); // Update provider
                  },
                );
              },
            ),
          ),
          Text_Widget(
            text: value,
            color: black0000,
            fontSize: font12,
            fontweight: wt400,
          ),
        ],
      ),
    );
  }
}
