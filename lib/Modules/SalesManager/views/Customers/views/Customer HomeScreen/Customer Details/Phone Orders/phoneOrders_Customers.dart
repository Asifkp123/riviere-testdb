import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/Phone%20Orders/create_phoneOrders.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Salesman/controllers/customerDetailScreenController.dart';

class PhoneOrdersForCustomer extends StatelessWidget {
  String customerId;
   PhoneOrdersForCustomer({super.key,required this.customerId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Phone Orders'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            Consumer<MainProvider>(
              builder: (context,value,child) {
                return Row(
                  children: [
                    Consumer<CustomerDetailsProvider>(
                        builder: (context44,customerDetailsPro, child) {
                          return Expanded(
                            flex: 1,
                            child: InkWell(
                              onTap: (){
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate:DateTime.now() ,
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                    customerDetailsPro.setPhoneOrderFromDate(selectedDate);
                                    customerDetailsPro.fetchPhoneOrdersForCustomer(customerId,firstDate,endDate);
                                  },
                                );
                              },
                              child: Container(
                                 height: 30,
                                // width: width/2.2,/
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                // margin: const EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color:whiteFFFF,
                                ),

                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(text:
                                    customerDetailsPro.phoneOrderFromDate.isEmpty?"From Date":customerDetailsPro.phoneOrderFromDate,
                                        fontSize: font13),
                                    const SizedBox(width: 7,),
                                    const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                  ],
                                ),

                              ),
                            ),
                          );
                        }
                    ),

                    sizedBoxWT10,

                    Consumer<CustomerDetailsProvider>(
                        builder: (context44,customerDetailsPro, child) {
                          return Expanded(
                            flex: 1,
                            child: InkWell(
                              onTap: (){
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate:DateTime.now() ,
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    if(customerDetailsPro.phoneOrderFromDateTime!=null){
                                      if (!selectedDate.isBefore(customerDetailsPro.phoneOrderFromDateTime!)) {
                                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                        customerDetailsPro.setPhoneOrderToDate(selectedDate);
                                        customerDetailsPro.fetchPhoneOrdersForCustomer(customerId,customerDetailsPro.phoneOrderFromDateTime!,endDate);
                                      }else{
                                        showSnackbar(context,"Please select a To Date that is after the From Date");
                                      }
                                    }else{
                                      showSnackbar(context,"Please select from Date");
                                    }

                                  },
                                );
                              },
                              child: Container(
                                height:30,
                                // width: width/2.2,/
                                padding: const EdgeInsets.symmetric(horizontal: 15),
                                // margin: const EdgeInsets.symmetric(horizontal: 15),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color:whiteFFFF,
                                ),

                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(text:
                                    customerDetailsPro.phoneOrderToDate.isEmpty?"To Date":customerDetailsPro.phoneOrderToDate,
                                        fontSize: font13),
                                    const SizedBox(width: 7,),
                                    const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                  ],
                                ),

                              ),
                            ),
                          );
                        }
                    ),
                  ],
                );
              }
            ),
            sizedBoxHT20,
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text_Widget(text: 'Phone Orders', fontSize: font14,fontweight: wt500,),
            //     InkWell(
            //       onTap: (){
            //         callNext(const CreatePhoneOrders(), context);
            //       },
            //       child: Container(
            //         padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
            //         decoration: BoxDecoration(
            //             color: blue3F9D,
            //             borderRadius: BorderRadius.circular(30)
            //
            //         ),
            //         child: Row(
            //           children: [
            //             const Icon(Icons.add_circle_outline_outlined,color: whiteFFFF,size: 16,),
            //             sizedBoxWT5,
            //             Text_Widget(text: 'Create Phone Orders', fontSize: 14,fontweight: wt500,color: whiteFFFF,)
            //           ],
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            sizedBoxHT20,
            Consumer<CustomerDetailsProvider>(
                builder: (context57, provider, child) {
                  return provider.customerPhoneOrdersList.isNotEmpty?

                 ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount:provider.customerPhoneOrdersList.length,
                  itemBuilder: (context, index) {
                    return  Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                                width:40,
                                height: 40,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFFD7D7D7), // Border color
                                      width: 0.3, // Border width
                                    )
                                ),
                                child: Image.asset('assets/images/image 23.png',fit: BoxFit.fill,),
                              ),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '1 Mini Water Dispenser\n',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: wt500,
                                        color: black0000,
                                      ),
                                    ),
                                    WidgetSpan(
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 5.0),
                                        child: Text(
                                          '06-07-2024  04:37 PM',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: wt400,
                                            color: grey5454,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              Text_Widget(text: '139 AED', fontSize: 14,fontweight: wt600,color: blue3F9D,)
                            ],
                          )
                      ),
                    );
                  },)
                      :Container(

                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text_Widget(text: "No phone orders found!", fontSize: 13,fontweight: FontWeight.w500,),
                        sizedBoxHT5,
                        // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                        sizedBoxHT15,
                      ],
                    ),
                  );

              }
            )
          ],
        ),
      ),
    );
  }
}
