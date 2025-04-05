
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../controllers/customerDetailScreenController.dart';
import '../../../../../controllers/salesManProvider.dart';
import '../../../../../controllers/serviceAgreementController.dart';
import '../../../../../pdfGenerate/invoicePdfForSalesMan.dart';

class AgreementsScreenForCustomer extends StatelessWidget {
  CustomerDetailsModel customerData;
   AgreementsScreenForCustomer({super.key,required this.customerData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(children: [
          Consumer3<SalesManProvider,ServiceAgreementProviderForSalesMan,CustomerdetailscreenProvider>(
              builder: (context23,salesManPro,serviceProvider,customerDProvider,child) {
                return InkWell(
                  onTap: () {
                    salesManPro.selectDateDialogue(
                      context: context,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(2015),
                      initialDate:DateTime.now() ,
                      iconColor: blue3F9D,
                      onDateSelected: (DateTime selectedDate) async {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                        serviceProvider.fetchServiceAgreementsForCustomer(customerData.customerId,customerDProvider.selectedCategory.toUpperCase(),firstDate,endDate);
                        serviceProvider.updateSelectDateExtra(selectedDate);
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                        ),
                        const SizedBox(width: 8),
                        Consumer<ServiceAgreementProviderForSalesMan>(
                            builder: (context23,serviceProvider,child) {
                              return Text(serviceProvider.selectDateExtra);
                            }
                        ),
                      ],
                    ),
                  ),
                );
              }
          ),
          sizedBoxHT10,
          Consumer<ServiceAgreementProviderForSalesMan>(
              builder: (context57, provider, child) {
                return provider.serviceAgreementsForCustomerList.isNotEmpty?ListView.builder(
                    itemCount: provider.serviceAgreementsForCustomerList.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context58, index) {
                      var item=provider.serviceAgreementsForCustomerList[index];
                      return InkWell(
                        onTap: () {
                          provider.toggleForCustomer(index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: [
                              BoxShadow(
                                color: grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              item.fiveGallonBottle.deposit!=0?  Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                  Text_Widget(
                                      text:"${item.fiveGallonBottle.deposit*item.fiveGallonBottle.depositPrice} AED",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                ],
                              ):const SizedBox.shrink(),
                              item.fiveGallonBottle.facility!=0?  Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text:"${item.fiveGallonBottle.facility*item.fiveGallonBottle.facilityPrice} AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: ListView.builder(
                                    itemCount:item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().length,
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context5,int index){
                                      var productItem=item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList()[index];
                                      return  Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                              text: '${productItem.productName}(${productItem.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: blue3F9D
                                          ),
                                          Text_Widget(
                                              text: '${productItem.price*productItem.quantity} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: blue3F9D
                                          )
                                        ],
                                      );

                                    }),
                              ):const SizedBox.shrink(),
                              item.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                              ListView.builder(
                                  itemCount: item.products.values.where((e)=>e.productCategory == "Accessories").toList().length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5,int index){
                                    var accessoriesItem= item.products.values.where((e)=>e.productCategory == "Accessories").toList()[index];
                                    return  Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                              text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          ),
                                          Text_Widget(
                                              text: '${accessoriesItem.plans=="Sale"?accessoriesItem.price*accessoriesItem.quantity:0} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          )
                                        ],
                                      ),
                                    );

                                  }):const SizedBox.shrink(),
                              // Expanded content
                              if (item.isExpanded)
                                Column(
                                  children: [
                                    sizedBoxHT10,
                                    const Divider(
                                      color: Colors.grey,
                                      endIndent: 3,
                                      indent: 3,
                                      thickness: 0.5,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/user 2.png",
                                          scale: 3,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.customerName,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.call_outlined,
                                          size: 18,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text:item.customerPhone,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/corporate_fare.png",
                                          scale: 3,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "${item.buildingName} - ${item.buildingNumber}",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/Frame 15893.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.route,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/iconservice.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.floor,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/bed.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.roomNumber.isNotEmpty?item.roomNumber:"",
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT16,
                                    Consumer<ServiceAgreementProviderForSalesMan>(
                                        builder: (context54,serviceProvider,child) {
                                          return serviceProvider.isGeneratePdf?const SizedBox(
                                              height: 18,
                                              width: 18,
                                              child: CircularProgressIndicator(color: blue2C3F,)):
                                          InkWell(
                                            onTap: () async {
                                              serviceProvider.isLoadingPdf(true);
                                              await ServiceAgreementsPdfExportInDb.shareServiceAgreementPdf(
                                                agreementType:item.agreementType.isNotEmpty? item.agreementType[0] + item.agreementType.substring(1).toLowerCase():"",
                                                customerData: item,
                                                serviceProvider: serviceProvider,
                                                totalAmount: item.totalPrice,
                                                userPhone: "test 12366666",
                                                context: context
                                              );
                                            },
                                            child: Container(
                                              height: height / 19,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                border: Border.all(
                                                    color: Colors.black, width: 0.5),
                                              ),
                                              child:Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/images/export.png",
                                                    scale: 3,
                                                  ),
                                                  const SizedBox(
                                                    width: 7,
                                                  ),
                                                  Text_Widget(
                                                    text: "Download Agreement",
                                                    fontSize: 13,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        }
                                    )
                                  ],
                                ),
                              sizedBoxHT10,
                              // InkWell(
                              //   onTap: () {
                              //     value.toggle();
                              //   },
                              //   child: Container(
                              //       margin: EdgeInsets.only(top: 8),
                              //       padding: const EdgeInsets.all(4),
                              //       width: width / 1.2,
                              //       alignment: Alignment.center,
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(16),
                              //         color: whitebar,
                              //       ),
                              //       child: Text_Widget(
                              //         text: value.isExpanded
                              //             ? 'Show Less'
                              //             : 'Show More',
                              //         fontSize: font9,
                              //         color: Colors.black,
                              //         fontweight: wt500,
                              //       )),
                              // ),
                            ],
                          ),
                        ),
                      );
                    })
                    :Container(
                  height: height/2,
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text_Widget(text: "No Agreements Found!", fontSize: 13,fontweight: FontWeight.w500,),
                      sizedBoxHT5,
                      // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                      sizedBoxHT15,
                    ],
                  ),
                );
              }),
        ]),
      ),
    );
  }
}
