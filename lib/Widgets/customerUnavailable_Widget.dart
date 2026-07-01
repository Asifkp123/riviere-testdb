// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import '../Constants/fontSize.dart';
// import '../Constants/fontWeights.dart';
// import '../Constants/myColors.dart';
//
// class customerUnavailable_Widget extends StatefulWidget {
//   const customerUnavailable_Widget({super.key});
//
//   @override
//   State<customerUnavailable_Widget> createState() => _customerUnavailable_WidgetState();
// }
//
// class _customerUnavailable_WidgetState extends State<customerUnavailable_Widget> {
//
//   String? selectedReason;
//   @override
//   Widget build(BuildContext context) {
//
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Padding(
//       padding: const EdgeInsets.only(left: 16,right: 16),
//       child: Column(
//         children: [
//           Column(
//             children: [
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                         activeColor: blue8ED0,
//                         value: 'Call Is Not Answered',
//                         groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() { });
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Call Is Not Answered", color: black0000,fontSize: font12,fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                       value: 'Door Closed',
//                       groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() { });
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Door Closed", color: black0000,fontSize: font12,fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//               Row(
//                 children: [
//                   Transform.scale(
//                     scale: 1.1,
//                     child: Radio(
//                       value: 'Gated Community / Building With No Access',
//                       groupValue: selectedReason,
//                       onChanged: (value) {
//                         setState(() { });
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Gated Community / Building With No Access", color: black0000,fontSize: font12,fontweight: wt400),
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
//                         setState(() { });
//                       },
//                     ),
//                   ),
//                   Text_Widget(text: "Other Reason", color: black0000,fontSize: font12,fontweight: wt400),
//                 ],
//               ),
//               Container(height: height/1000,width: width/1,decoration: BoxDecoration(color: grey9B9B),),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../Modules/Salesman/controllers/salesManProvider.dart';
class CustomerUnavailableWidget extends StatelessWidget {
  const CustomerUnavailableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Consumer<SalesManProvider>(
        builder: (context, salesmanPro, child) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildRadioRow(
                        context,
                        "Call Is Not Answered",
                        'Call Is Not Answered',
                        height,
                        width,
                      ),
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Switch Off",
                        'Switch Off',
                        height,
                        width,
                      ),
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Gated Community / Building With No Access",
                        'Gated Community / Building With No Access',
                        height,
                        width,
                      ),
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Shift location",
                        "Shift location",
                        height,
                        width,
                      ),
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Other Reason",
                        'Other Reason',
                        height,
                        width,
                      ),
                      if (salesmanPro.unAvailableReason == 'Other Reason') ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                          child: TextField(
                            controller: salesmanPro.otherUnavailableReasonController,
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
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Not Available",
                        'Not Available',
                        height,
                        width,
                      ),
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Wrong Number",
                        'Wrong Number',
                        height,
                        width,
                      ),
                      _divider(height, width),
                      _buildRadioRow(
                        context,
                        "Bottle Loss",
                        'Bottle Loss',
                        height,
                        width,
                      ),
                      _divider(height, width),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRadioRow(BuildContext context, String text, String value, double height, double width) {
    return InkWell(
      onTap: () {
        context.read<SalesManProvider>().selectedUnavailableReason(value); // Update provider on tap
      },
      child: Selector<SalesManProvider, String?>(
        selector: (_, provider) => provider.unAvailableReason,
        builder: (context, unAvailableReason, child) {
          return Row(
            children: [
              Transform.scale(
                scale: 1.1,
                child: Radio<String>(
                  value: value,
                  groupValue: unAvailableReason,
                  onChanged: (selected) {
                    context.read<SalesManProvider>().selectedUnavailableReason(selected!); // Update provider
                  },
                ),
              ),
              Text(
                text,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _divider(double height, double width) {
    return Container(
      height: height / 1000,
      width: width / 1,
      decoration: BoxDecoration(color: Colors.grey[800]),
    );
  }
}
