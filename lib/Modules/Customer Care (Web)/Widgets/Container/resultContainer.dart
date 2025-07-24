import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/customer.dart';

class resultContainerWidget extends StatelessWidget {
   Customer customer; // Accept the entire Customer object

   resultContainerWidget({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        // height: height / 2,
        width: width / 2.1,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: customer.customerName ?? 'Unknown',
                fontSize: font16,
                fontweight: wt500,
              ),
              sizedBoxHT5,
              Container(
                // height: height / 35,
                width: width / 8,
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text_Widget(
                    text: customer.customer_category ?? 'Residence Customer',
                    fontSize: font10,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                ),
              ),
              sizedBoxHT20,
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Customer Status",
                          fontSize: font10,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        Text_Widget(
                          text: customer.customer_status ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt700,
                          color: (customer.customer_status?.toLowerCase() == 'active')
                              ? greenCB00
                              : Colors.red,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Phone Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.customerPhone ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Route",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.route_number ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Street Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.streetName ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Building Name",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.buildingName ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Room Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.roomNumber ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxWT40,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Weekly Average Consumption",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.weekly_consumption ?? '0',
                          fontSize: font14,
                          fontweight: wt700,
                          color: blue8ED0,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "WhatsApp Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.custWhatsppNumber??"",
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Service Day",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.deliveryDay ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Main Road",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.mainRoad ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Building Number",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.building_numbert ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxWT25,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Customer Prize",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: "${customer.customer_price ?? '0'} AED",
                          fontSize: font14,
                          fontweight: wt700,
                          color: blue3F9D,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Emirates",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.region ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Location",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.location ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Landmark",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.landMark ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        sizedBoxHT15,
                        Text_Widget(
                          text: "Floor",
                          fontSize: font10,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                        Text_Widget(
                          text: customer.floor ?? 'N/A',
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          // child: Consumer<CustomerCareWebMainProvider>(
          //   builder: (context,custCarePro,_) {
          //     return Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             Column(
          //               children: [
          //                 Text_Widget(
          //                   text: customer.customerName ?? 'Unknown',
          //                   fontSize: font16,
          //                   fontweight: wt500,
          //                 ),
          //                 sizedBoxHT5,
          //                 Container(
          //                   // height: height / 35,
          //                   width: width / 8,
          //                   decoration: BoxDecoration(
          //                     color: blueF3FF,
          //                     borderRadius: BorderRadius.circular(18),
          //                   ),
          //                   child: Center(
          //                     child: Text_Widget(
          //                       text: customer.customer_category ?? 'Residence Customer',
          //                       fontSize: font10,
          //                       color: blue3F9D,
          //                       fontweight: wt600,
          //                     ),
          //                   ),
          //                 ),
          //               ],
          //             ),
          //             InkWell(
          //               onTap: (){
          //                 custCarePro.toggleDropdown();
          //               },
          //               child: Padding(
          //                 padding: const EdgeInsets.only(right: 10),
          //                 child: Row(
          //                   children: [
          //                 custCarePro.isDropdownVisible
          //                     ? Row(
          //                   children: [
          //                     Text_Widget(
          //                       text: "View Less",
          //                       fontSize: font11,
          //                       fontweight: wt500,
          //                       color: blue3F9D,
          //                     ),
          //                     const Icon(
          //                       Icons.keyboard_arrow_up,
          //                       color: blue3F9D,
          //                       size: 12,
          //                     ),
          //                   ],
          //                 )
          //                     : Row(
          //                   children: [
          //                     Text_Widget(
          //                       text: "View More",
          //                       fontSize: font11,
          //                       fontweight: wt500,
          //                       color: blue3F9D,
          //                     ),
          //                     const Icon(
          //                       Icons.keyboard_arrow_down,
          //                       color: blue3F9D,
          //                       size: 12,
          //                     ),
          //                   ],
          //                 ),
          //                   ],
          //                 ),
          //               ),
          //             )
          //
          //           ],
          //         ),
          //
          //         sizedBoxHT20,
          //         custCarePro.isDropdownVisible
          //             ? Padding(
          //           padding: const EdgeInsets.all(10),
          //           child: Row(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //               Column(
          //                 crossAxisAlignment: CrossAxisAlignment.start,
          //                 children: [
          //                   Text_Widget(
          //                     text: "Customer Status",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: black1111,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.customer_status ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt700,
          //                     color: (customer.customer_status?.toLowerCase() == 'active')
          //                         ? greenCB00
          //                         : Colors.red,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Phone Number",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.customerPhone ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Route",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.route_number ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Street Name",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.streetName ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Building Name",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.buildingName ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Room Number",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.roomNumber ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                 ],
          //               ),
          //               sizedBoxWT40,
          //               Column(
          //                 crossAxisAlignment: CrossAxisAlignment.start,
          //                 children: [
          //                   Text_Widget(
          //                     text: "Weekly Average Consumption",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.weekly_consumption ?? '0',
          //                     fontSize: font14,
          //                     fontweight: wt700,
          //                     color: blue8ED0,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "WhatsApp Number",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.custWhatsppNumber??"",
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Service Day",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.deliveryDay ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Main Road",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.mainRoad ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Building Number",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.building_numbert ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                 ],
          //               ),
          //               sizedBoxWT25,
          //               Column(
          //                 crossAxisAlignment: CrossAxisAlignment.start,
          //                 children: [
          //                   Text_Widget(
          //                     text: "Customer Prize",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: "${customer.customer_price ?? '0'} AED",
          //                     fontSize: font14,
          //                     fontweight: wt700,
          //                     color: blue3F9D,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Emirates",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.region ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Location",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.location ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Landmark",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.landMark ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                   sizedBoxHT15,
          //                   Text_Widget(
          //                     text: "Floor",
          //                     fontSize: font10,
          //                     fontweight: wt400,
          //                     color: grey9B9B,
          //                   ),
          //                   Text_Widget(
          //                     text: customer.floor ?? 'N/A',
          //                     fontSize: font14,
          //                     fontweight: wt500,
          //                     color: black1111,
          //                   ),
          //                 ],
          //               ),
          //             ],
          //           ),
          //         ):
          //             Padding(
          //               padding: const EdgeInsets.all(10),
          //               child: Row(
          //                 crossAxisAlignment: CrossAxisAlignment.start,
          //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                 children: [
          //                   Column(
          //                     children: [
          //                       Text_Widget(
          //                         text: "Phone Number",
          //                         fontSize: font10,
          //                         fontweight: wt400,
          //                         color: grey9B9B,
          //                       ),
          //                       Text_Widget(
          //                         text: customer.customerPhone ?? 'N/A',
          //                         fontSize: font14,
          //                         fontweight: wt500,
          //                         color: black1111,
          //                       ),
          //                     ],
          //                   ),
          //                   Column(
          //                     children: [
          //                       Text_Widget(
          //                         text: "Emirates",
          //                         fontSize: font10,
          //                         fontweight: wt400,
          //                         color: grey9B9B,
          //                       ),
          //                       Text_Widget(
          //                         text: customer.region ?? 'N/A',
          //                         fontSize: font14,
          //                         fontweight: wt500,
          //                         color: black1111,
          //                       ),
          //                     ],
          //                   ),
          //                   Column(
          //                     children: [
          //                       Text_Widget(
          //                         text: "Route",
          //                         fontSize: font10,
          //                         fontweight: wt400,
          //                         color: grey9B9B,
          //                       ),
          //                       Text_Widget(
          //                         text: customer.route_number ?? 'N/A',
          //                         fontSize: font14,
          //                         fontweight: wt500,
          //                         color: black1111,
          //                       ),
          //                     ],
          //                   ),
          //                   Column(
          //                     children: [
          //                       Text_Widget(
          //                         text: "Location",
          //                         fontSize: font10,
          //                         fontweight: wt400,
          //                         color: grey9B9B,
          //                       ),
          //                       Text_Widget(
          //                         text: customer.location ?? 'N/A',
          //                         fontSize: font14,
          //                         fontweight: wt500,
          //                         color: black1111,
          //                       ),
          //                     ],
          //                   )
          //                 ],
          //               ),
          //             )
          //       ],
          //     );
          //   }
          // ),
        ),
      ),
    );
  }
}