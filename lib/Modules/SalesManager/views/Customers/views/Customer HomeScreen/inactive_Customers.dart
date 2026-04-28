
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/customerCardWidget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../../../controllers/salesManager/salesManagerMainProvider.dart';
import 'Customer Details/inactive_CustomerDetails.dart';

Widget inactiveCustomers(BuildContext context,String addedRegion,String addedBy){
  final provider = Provider.of<SalesManagerMainProvider>(context);
  return Column(
    children: [
      provider.customersListSalesManagerInactive.isNotEmpty?
      ListView.builder(
          shrinkWrap: true,
          itemCount: provider.customersListSalesManagerInactive.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final customer = provider.customersListSalesManagerInactive[index];
          return InkWell(
            onTap: (){
              provider.customerName.text= customer.customerName ?? '';
              provider.customerMobileNumber.text= customer.customerMobileNumber ?? '';
              provider.customerRouteController.text= customer.customerRoute ?? '';
              provider.customerFloor.text= customer.customerFloorNumber ?? '';
              provider.customerRoomNumber.text= customer.customerRoomNumber?? '';
              provider.customerWhatsappController.text= customer.customerWhatsappNumber ?? '';
              provider.customerEmail.text= customer.customerEmail?? '';
              provider.customerLocationController.text= customer.customerLocation ?? '';
              provider.customerStreetName.text= customer.customerStreetName ?? '';
              provider.customerMainRoad.text= customer.customerMainRoad ?? '';
              provider.customerBuildingNameController.text= customer.customerBuildingName ?? '';
              callNext( CustomerInactiveDetails(
                customerBuildingName: customer.customerBuildingName ?? '',
                customerEmail: customer.customerEmail ?? '',
                customerFloor: customer.customerFloorNumber ?? '',
                customerLocation: customer.customerLocation ?? '',
                customerMainRoade:customer.customerMainRoad ?? '',
                customerMobileNumber: customer.customerMobileNumber ?? '',
                customerName: customer.customerName ?? '',
                customerRoomNumber: customer.customerRoomNumber ?? '',
                customerRoute: customer.customerRoute ?? '',
                customerStreetName: customer.customerStreetName ?? '',
                customerWhatsAppNumber: customer.customerWhatsappNumber ?? '',
                customerId: customer.customerId ?? '',
                customerRegion: addedRegion ??'',
                addedBy: addedBy ??'',
                serviceDay: customer.customerDeliveryDate ?? '',
              ), context);
            },
            child:    provider.customersListSalesManagerInactive.isNotEmpty?ListView.builder(
              shrinkWrap: true,
              itemCount: provider.customersListSalesManagerInactive.length,


              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final customer = provider.customersListSalesManagerInactive[index];
                return   Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child:Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                      child: CustomerInactiveCardWidget(items: customer,   showRedGreenIcon: false,),
                    )
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 20),
                    //   child: Column(
                    //     children: [
                    //       Row(
                    //         children: [
                    //           Image.asset("assets/images/user 2.png",width: 28.5,height: 28.5,),
                    //           sizedBoxWT5,
                    //           Column(
                    //             crossAxisAlignment: CrossAxisAlignment.start,
                    //             children: [
                    //               Text_Widget(text: 'Muhammed Al Waris P Khamarudheen', fontSize: 14,fontweight: wt600,),
                    //               Text_Widget(text: '+0548392361', fontSize: 14,fontweight: wt400,),
                    //               Text_Widget(text: 'J14602', fontSize: 14,fontweight: wt400,)
                    //             ],
                    //           ),
                    //         ],
                    //       ),
                    //       sizedBoxHT5,
                    //       Row(
                    //         children: [
                    //           const Icon( Icons.corporate_fare_outlined,
                    //             color: black0000,
                    //             size: 18,),
                    //           sizedBoxWT5,
                    //           Text_Widget(text: 'Shadiya Buliding - 101 A', fontSize: 14,fontweight: wt400,)
                    //         ],
                    //       ),
                    //       sizedBoxHT10,
                    //       Row(children: [
                    //         Image.asset('assets/images/Frame 15893.png',scale: 4,),
                    //         sizedBoxWT3,
                    //         Text_Widget(text: '109', fontSize: 14,fontweight: wt400,),
                    //         sizedBoxWT10,
                    //         Image.asset("assets/icons/Frame 15909.png",scale: 4,),
                    //         sizedBoxWT3,
                    //         Text_Widget(text: '5', fontSize: 14,fontweight: wt400,),
                    //         sizedBoxWT10,
                    //         Image.asset("assets/images/bed.png",scale: 4,),
                    //         sizedBoxWT3,
                    //         Text_Widget(text: '306', fontSize: 14,fontweight: wt400,),
                    //         const Spacer(),
                    //         Row(
                    //           children: [
                    //             Image.asset(
                    //               'assets/mapButton.png',
                    //               scale: 3,
                    //             ),
                    //             sizedBoxWT5,
                    //             Image.asset(
                    //               'assets/whatsAppButton.png',
                    //               scale: 3,
                    //             ),
                    //             sizedBoxWT5,
                    //             Image.asset(
                    //               'assets/callButton.png',
                    //               scale: 3,
                    //             ),
                    //           ],
                    //         ),
                    //       ],),
                    //     ],
                    //   ),
                    // ),

                  ),
                );

              },
            ):Text("No customers.."),
          );
        }
      ):Text("No customers..")

    ],
  );
}
