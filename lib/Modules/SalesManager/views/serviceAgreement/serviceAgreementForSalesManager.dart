import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';

import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_cancel.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_extra.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_lost.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_return.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreements_new.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/widget/service_screen_tabbar.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../../Salesman/widgets/InvoicePreviewScreen.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

  class ServiceAgreementScreenForSalesManager extends StatelessWidget {
    String userName,route,userId,userPhone,staffId;
    String? from;
    ServiceAgreementScreenForSalesManager({super.key,required this.userName,required this.route,required this.userId,required this.userPhone,required this.staffId,this.from});

    @override
    Widget build(BuildContext context) {


    return Consumer<SalesManagerHomeScreenProvider>(
      builder: (context2,managerProviderServive,child) {
        return Scaffold(
          backgroundColor: whiteF4F4,
          appBar:  Appbar_WidgetSalesMen(
            title: 'Service Agreements',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            onBackPressed: () {
              back(context);
              // if(from == "salesMen") {
              //   managerProviderServive.fetchServiceAgreementsForSalesMan(DateTime.now(), route, agreementType: "NEW",staffId: staffId);
              // }
              // else if(from == "route") {
              //   managerProviderServive.fetchServiceAgreementsForSalesMan(DateTime.now(), route);
              // }
            },
          ),
          body: SafeArea(
            child: WillPopScope(
              onWillPop: () async {
                // if(from == "salesMen") {
                //   managerProviderServive.fetchServiceAgreementsForSalesMan(DateTime.now(), route, agreementType: "NEW",staffId: staffId);
                // } else if(from == "route") {
                //   managerProviderServive.fetchServiceAgreementsForSalesMan(DateTime.now(), route);
                // }
                return true;
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Consumer<SalesManagerHomeScreenProvider>(
                  builder: (context58, categoryProvider,child) {
                    return Column(
                      children: [
                        categoryProvider.isLoadingAgre
                            ? Center(child: CircularProgressIndicator())
                            :
                        ServiceScreenTabbar(
                          currentSelectedCategory: categoryProvider.selectedServiceCategory ?? "New",
                          onCategorySelected: (category) {
            
                            print("ussssssssssssss $userId");
                            print("staffId $staffId");
                            print("from $from");
            
                            DateTime day = categoryProvider.selectedDate;
                            categoryProvider.setSelectedCategory(category);
                            categoryProvider.updateSelectDateExtra(day,from!,route);
                            categoryProvider.fetchServiceAgreementsForSalesMan(day,from!, route, agreementType: category.toUpperCase(),staffId:staffId );
                          },
                          ServiceNew: categoryProvider.serviceAgreementsBySalesMan.length,
                          SerivceExtra: categoryProvider.serviceAgreementsBySalesMan.length,
                          ServiceReturn: categoryProvider.serviceAgreementsBySalesMan.length,
                          ServiceLost: categoryProvider.serviceAgreementsBySalesMan.length,
                          ServiceCancel: categoryProvider.serviceAgreementsBySalesMan.length,
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child:ServiceAgreementForSalesManager(userId: userId, userName: userName, userPhone: userPhone,route: route,staffId: staffId ,from: from!,),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        );
      }
    );
  }


}

class ServiceAgreementForSalesManager extends StatelessWidget {
  String userId,userName,userPhone,route,staffId;
  String? from;
  ServiceAgreementForSalesManager({super.key,required this.
  userId,required this.userName,required this.userPhone,required this.route,required this.staffId,this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(children: [
          Consumer2<SalesManProvider,SalesManagerHomeScreenProvider>(
              builder: (context23,salesManPro,serviceProvider,child) {
                return InkWell(
                  onTap: () {

                    salesManPro.selectDateDialogue(
                      context: context,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(2015),
                      initialDate:DateTime.now() ,
                      iconColor: blue3F9D,
                      onDateSelected: (DateTime selectedDate) async {
                        print("kmjjdnvjdnvndi  ");
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                        serviceProvider.fetchServiceAgreementsForSalesMan(selectedDate,from??"", route, agreementType: serviceProvider.selectedServiceCategory.toUpperCase(),staffId: staffId);
                        serviceProvider.updateSelectDateExtra(selectedDate, from??"",route);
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
                        Consumer<SalesManagerHomeScreenProvider>(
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
          Consumer<SalesManagerHomeScreenProvider>(
              builder: (context57, provider, child) {
                var filteredItems = provider.serviceAgreementsBySalesMan
                    .where((item) =>
                item.products.values.any((e) => e.productCategory == "Accessories" && e.plans == "Facility") ||
                    (item.fiveGallonBottle.deposit != 0 || item.fiveGallonBottle.facility != 0)
                )
                    .toList();
                return filteredItems.isNotEmpty?ListView.builder(
                    itemCount: filteredItems.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context58, index) {
                      var item=filteredItems[index];
                      return InkWell(
                        onTap: () {
                          int actualIndex = provider.serviceAgreementsBySalesMan.indexOf(item);
                          provider.toggleExtra(actualIndex);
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
                                      text:item.agreementType=="LOST"?'0 AED':
                                      "${item.fiveGallonBottle.deposit*item.fiveGallonBottle.depositPrice} AED",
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
                                        text: item.agreementType == "LOST"
                                            ? "${item.fiveGallonBottle.facility * item.fiveGallonBottle.depositPrice} AED"
                                            : "0 AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              item.focBottles!=0?  Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "Foc Bottle (${item.focBottles})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text: "0 AED",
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
                                      return  Padding(
                                        padding: const EdgeInsets.symmetric(vertical:2),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                                text: '${productItem.productName}(${productItem.quantity})',

                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            ),
                                            Text_Widget(
                                                text: '${productItem.customerPrice*productItem.quantity} AED',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            )
                                          ],
                                        ),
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
                                    return  accessoriesItem.quantity!=0?
                                      Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text_Widget(
                                                text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',

                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            ),
                                          ),
                                          Text_Widget(
                                              text: '${accessoriesItem.plans=="Sale"||accessoriesItem.agreementType=="LOST"?accessoriesItem.customerPrice*accessoriesItem.quantity:0} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          )
                                        ],
                                      ),
                                    ):const SizedBox.shrink();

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

                                        return Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            serviceProvider.isGeneratePdf?Center(
                                              child: const SizedBox(
                                                  height: 18,
                                                  width: 18,
                                                  child: CircularProgressIndicator(color: blue2C3F,)),
                                            ):
                                            InkWell(
                                              onTap: () async {
                                                serviceProvider.isLoadingPdf(true);
                                                await ServiceAgreementsPdfExportInDb.shareServiceAgreementPdfHome(
                                                    agreementType:item.agreementType.isNotEmpty? item.agreementType[0] + item.agreementType.substring(1).toLowerCase():"",
                                                    customerData: item,
                                                    serviceProvider: serviceProvider,
                                                    totalAmount: item.totalPrice,
                                                    userPhone: userPhone,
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
                                                      text: "Share Agreement",
                                                      fontSize: 13,
                                                      fontweight: wt500,
                                                    ),

                                                  ],
                                                ),
                                              ),
                                            ),
                                            sizedBoxHT10,
                                            InkWell(
                                              onTap: serviceProvider.isGeneratePdfView
                                                  ? null
                                                  : () async {
                                                serviceProvider.isLoadingPdfVew(true);
                                                final pdfBytes = await ServiceAgreementsPdfExportInDb.previewServiceAgreementPdfHome(
                                                  agreementType: item.agreementType.isNotEmpty ? item.agreementType[0] + item.agreementType.substring(1).toLowerCase() : "",
                                                  customerData: item,
                                                  serviceProvider: serviceProvider,
                                                  totalAmount: item.totalPrice,
                                                  userPhone: userPhone,
                                                  context: context,
                                                );
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(builder: (_) => InvoicePreviewScreen(pdfBytes: pdfBytes, fromWhere: 'Agreement')),
                                                );
                                                serviceProvider.isLoadingPdfVew(false);
                                              },
                                              child: Container(
                                                height: height / 19,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(10),
                                                  border: Border.all(color: Colors.black, width: 0.5),
                                                ),
                                                child: serviceProvider.isGeneratePdfView
                                                    ? Center(
                                                      child: const SizedBox(
                                                                                                        height: 18,
                                                                                                        width: 18,
                                                                                                        child: CircularProgressIndicator(color: blue2C3F),
                                                                                                      ),
                                                    )
                                                    : Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    const Icon(Icons.remove_red_eye, color: blue3F9D),
                                                    const SizedBox(width: 7),
                                                    Text_Widget(
                                                      text: "View Agreement",
                                                      fontSize: 13,
                                                      fontweight: wt500,
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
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
