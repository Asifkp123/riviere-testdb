import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../modalClass/discountProductModelClass.dart';
import 'discountPrice_Screen.dart';

class PetBottleDiscountPriceWidget extends StatelessWidget {
  const PetBottleDiscountPriceWidget({super.key,});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    return Column(
      children: [
        Consumer<SalesManagerHomeScreenProvider>(
            builder: (context2,smHPro,child) {
              return CustomTabBarForSm(
                categories: const ['Pending', 'Approved', 'Reject'],
                counts: const [0,0,0],
                selectedCategory: smHPro.petBottleDiscountStatus,
                onCategorySelected: (subTab) {
                  smHPro.updatePetBottleDiscountStatus(subTab);
                  DateTime day = DateTime.now();
                  DateTime firstDate = smHPro.pbFromDateTime ?? DateTime(day.year, day.month, day.day);
                  DateTime endDate = smHPro.pbToDateTime ?? firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  if (smHPro.pbFromDateTime == null) {
                    smHPro.setPbFromDate(firstDate);
                  }
                  if (smHPro.pbToDateTime == null) {
                    smHPro.setPbTODate(endDate);
                  }
                  DateTime calculatedEndDate = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);
                  if(subTab=="Pending"){
                    smHPro.fetchPetBottleDiscountApprovals('PENDING', firstDate, calculatedEndDate);
                  }
                  else if(subTab=="Approved"){
                    smHPro.fetchPetBottleDiscountApprovals('APPROVED', firstDate, calculatedEndDate);
                  }else{
                    smHPro.fetchPetBottleDiscountApprovals('REJECTED', firstDate, calculatedEndDate);
                  }
                },
                onToggleIndexChanged: (index) {

                },
              );
            }
        ),
        sizedBoxHT5,
        Padding(
          padding:const EdgeInsets.symmetric(vertical: 9,horizontal: 10),
          child:Consumer<SalesManagerHomeScreenProvider>(
              builder: (context, smHPro, __){
                return Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Consumer<SalesManagerMainProvider>(
                          builder: (context44, salesManagerPro, child) {
                            return InkWell(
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
                                    smHPro.setPbFromDate(selectedDate);
                                    smHPro.fetchDiscountPriceOverView();
                                    if(smHPro.petBottleDiscountStatus=="Pending"){
                                      smHPro.fetchPetBottleDiscountApprovals('PENDING',firstDate,endDate);
                                    }
                                    else if(smHPro.petBottleDiscountStatus=="Approved"){
                                      smHPro.fetchPetBottleDiscountApprovals('APPROVED',firstDate,endDate);
                                    }else{
                                      smHPro.fetchPetBottleDiscountApprovals('REJECTED',firstDate,endDate);
                                    }
                                  },
                                );
                              },
                              child: Container(
                                height:height/17.5,
                                // width: width/2.2,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color:whiteFFFF,
                                ),

                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(text:
                                    smHPro.pbFromDate.isNotEmpty?
                                    smHPro.pbFromDate:
                                    "From Date", fontSize: isWeb?font15:font13),
                                    const SizedBox(width: 7,),
                                    const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                  ],
                                ),

                              ),
                            );
                          }
                      ),
                    ),
                    const SizedBox(width: 20,),
                    Expanded(
                      flex: 1,
                      child: Consumer<SalesManagerMainProvider>(
                          builder: (context44, salesManagerPro, child) {
                            return InkWell(
                              onTap: (){
                                selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate:DateTime.now() ,
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    if (smHPro.pbFromDateTime != null) {
                                      DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                                      smHPro.setPbTODate(selectedDate);
                                      smHPro.fetchDiscountPriceOverView();
                                      if(smHPro.petBottleDiscountStatus=="Pending"){
                                        smHPro.fetchPetBottleDiscountApprovals('PENDING',smHPro.pbFromDateTime!,endDate);
                                      }
                                      else if(smHPro.petBottleDiscountStatus=="Approved"){
                                        smHPro.fetchPetBottleDiscountApprovals('APPROVED',smHPro.pbFromDateTime!,endDate);
                                      }else{
                                        smHPro.fetchPetBottleDiscountApprovals('REJECTED',smHPro.pbFromDateTime!,endDate);
                                      }
                                    }
                                  },
                                );
                              },
                              child: Container(
                                alignment: Alignment.center,
                                height:height/17.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color:whiteFFFF,
                                ),

                                child:Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(text:
                                    smHPro.pbToDate.isNotEmpty?
                                    smHPro.pbToDate:
                                    "To Date", fontSize: isWeb?font15:font13),
                                    const SizedBox(width: 7,),
                                    const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                                  ],
                                ),

                              ),
                            );
                          }
                      ),
                    ),
                  ],
                );
              }
          ),
        ),
        Expanded(
          child: Consumer<SalesManagerHomeScreenProvider>(
              builder: (context, smHPro, __){
                return smHPro.isFetchingPetBottleDiscounts?
                Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale:5)):
                smHPro.petBottleDiscountApprovalList.isNotEmpty?
                ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount:smHPro.petBottleDiscountApprovalList.length,
                    itemBuilder: (context, index){
                      var item =smHPro.petBottleDiscountApprovalList[index];
                      return DetailCardForPb(
                          showRedGreenIcon: false,
                          customerType: item);}
                ): Padding(
                  padding: const EdgeInsets.only(top: 80),
                  child: Text_Widget(
                    text: "No Data found",
                    fontSize: font14,
                    fontweight: wt500,
                    color: Colors.black,
                  ),
                );
              }
          ),
        )
      ],
    );
  }
}
class DetailCardForPb extends StatelessWidget {
  const DetailCardForPb({super.key, required this.customerType, required this.showRedGreenIcon});
  final PetBottleDiscountModel customerType;
  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType.customerCategory == "Residence Customer"
                            ? const Icon(
                          CupertinoIcons.person,
                          color: Colors
                              .blue, // Replace with your blue3F9D color
                          size: 13,
                        )
                            : customerType.customerCategory == "Corporate Customer"
                            ? Image.asset(
                          "assets/icons/corporate.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )
                            : customerType.customerCategory == "Residence Customer"
                            ? Image.asset(
                          "assets/images/person.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )
                            : customerType.customerCategory == "Shop"
                            ? Image.asset(
                          "assets/icons/shop.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )
                            : Image.asset(
                          "assets/icons/watchman.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )),
                    Padding(
                      padding:
                      const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerType.customerCategory.toString(),
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                child: Text_Widget(
                  text: () {
                    final status = customerType.approvalStatus;
                    final DateFormat customDateTimeFormat = DateFormat('dd-MM-yyyy hh:mm a');
                    if (status == "PENDING") {
                      return customDateTimeFormat.format(customerType.addedByDate!);
                    } else if (status == "APPROVED") {
                      return customDateTimeFormat.format(customerType.addedByDate!);
                    } else {
                      return customDateTimeFormat.format(customerType.addedByDate!);
                    }
                  }(),
                  fontSize: font11,
                  color: blue3F9D,
                ),
              )

            ],
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: customerType.buildingName,
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 60,
                          width: width / 5.5,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            color: blue8ED0,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: customerType.roomNumber.isNotEmpty
                                    ? 'Room'
                                    : 'Floor',
                                maxLine: 1,
                                textOverflow: TextOverflow.ellipsis,
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt500,
                              ),
                              Builder(builder: (_) {
                                final displayText = customerType.roomNumber.isNotEmpty
                                    ? customerType.roomNumber.toString()
                                    : customerType.floor.toString();
                                final shortText = displayText.substring(
                                    0, displayText.length.clamp(0, 5));
                                return  Text_Widget(
                                  text: shortText,
                                  fontSize: 20,
                                  fontweight: wt700,
                                  color: whiteFFFF,
                                );
                              }),
                            ],
                          ),
                        ),
                        Positioned(
                          top: -2,
                          left: 20,
                          right: 20,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(2),
                                bottomRight: Radius.circular(2)),
                            child: Container(
                              height: 4,
                              width: 15,
                              decoration: const BoxDecoration(
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Stack(
                      children: [
                        Container(
                          height: 28,
                          width: width / 5.5,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            color: blue8ED0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/water_bottle.png",
                                scale: 3.5,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text:customerType.requiredBottles.toString(),
                                fontSize: font16,
                                color: whiteFFFF,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: -2,
                          left: 15,
                          right: 15,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(2),
                                topRight: Radius.circular(2)),
                            child: Container(
                              height: 4,
                              width: 20,
                              decoration: const BoxDecoration(
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        // width: width / 1.44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: const Color.fromARGB(125, 244, 244, 245),
                        ),
                        padding:
                        const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: customerType.customerName,
                                color: black0000,
                                fontweight: wt500,
                                fontSize: font13),
                            sizedBoxHT5,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: customerType.customerPhone,
                                        fontSize: font13,
                                        color: grey5A5A,
                                        textOverflow: TextOverflow
                                            .ellipsis, // Truncate with ellipsis if too long
                                      ),
                                      Text_Widget(
                                        text: customerType.customerId,
                                        fontSize: font13,
                                        color: grey5A5A,
                                        textOverflow: TextOverflow
                                            .ellipsis, // Truncate with ellipsis
                                      ),
                                    ],
                                  ),
                                ),

                                Text_Widget(
                                  text:
                                  "${customerType.customerPrice.toStringAsFixed(2)} AED",
                                  fontSize: 13.5,
                                  fontweight: wt600,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      FittedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: customerType.buildingNumber,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            customerType.floor.isNotEmpty
                                ? Container(
                              margin: const EdgeInsets.only(left: 10),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color:
                                const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/icons/stacks.png",
                                    scale: 4,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: customerType.floor.toString(),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            )
                                : const SizedBox.shrink(),
                            const SizedBox(
                              width: 10,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: 'Route',
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: customerType.route,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text_Widget(
                  text: 'Added By',
                  fontSize: font12,
                  fontweight: wt500,
                  color: grey5454),
              Text_Widget(
                  text: customerType.addedByName.isNotEmpty
                      ? customerType.addedByName
                      : 'N/A',
                  fontSize: font13,
                  fontweight: wt600),
            ],
          ),
          sizedBoxHT10,
          Consumer<SalesManagerHomeScreenProvider>(
            builder: (context, smHPro, child) {
              final status = customerType.approvalStatus;

              if (status == "PENDING") {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),

                    // ── Products List ──
                    ...customerType.products.asMap().entries.map((entry) {
                      int index = entry.key;
                      DiscountedProductModel product = entry.value;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            // Product Name
                            Expanded(
                              flex: 3,
                              child: Text_Widget(
                                text: product.productName,
                                fontSize: font12,
                                fontweight: wt500,
                                maxLine: 2,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),

                            // Price Field
                            Expanded(
                              flex: 2,
                              child: Container(
                                height: 36,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: TextFormField(
                                  controller: product.priceController,
                                  textAlign: TextAlign.center,
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  style: TextStyle(fontSize: font12, fontWeight: wt500),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(vertical: 8,horizontal: 5),
                                    hintText: "Price",
                                    hintStyle: TextStyle(fontSize: font11),
                                    border: InputBorder.none,
                                    prefixText: "AED ",
                                    prefixStyle: TextStyle(fontSize: font11, color: grey5A5A),
                                  ),
                                  onChanged: (value) {
                                    smHPro.updateDiscountProductPrice(
                                      customerType.docId,
                                      index,
                                      double.tryParse(value) ?? product.productPrice,
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),

                            // Qty Field
                            Expanded(
                              flex: 1,
                              child: Container(
                                  height: 36,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: whiteF4F4,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(product.count.toString(),style:
                                  TextStyle(fontSize: font12, fontWeight: wt500),)
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    const Divider(),

                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              final bool? shouldProceed = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  backgroundColor: Colors.white,
                                  content: Text(
                                    "Are you sure you want to reject this pet bottle discount request?",
                                    style: GoogleFonts.poppins(
                                        fontSize: 16, fontWeight: FontWeight.w500),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: Text('No',
                                          style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500)),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: Text('Yes',
                                          style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500)),
                                    ),
                                  ],
                                ),
                              );

                              if (shouldProceed != true) return;
                              smHPro.updatePetBottleDiscountApprovalStatus(
                                context,
                                customerType,
                                "REJECTED",
                                "",
                              );
                            },
                            child: Container(
                              height: 36,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: red40000,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: const Text_Widget(
                                text: "Reject",
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              final bool? shouldProceed = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  backgroundColor: Colors.white,
                                  content: Text(
                                    "Are you sure you want to approve this pet bottle discount request?",
                                    style: GoogleFonts.poppins(
                                        fontSize: 16, fontWeight: FontWeight.w500),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: Text('No',
                                          style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500)),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(context, true),
                                      child: Text('Yes',
                                          style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500)),
                                    ),
                                  ],
                                ),
                              );

                              if (shouldProceed != true) return;
                              smHPro.updatePetBottleDiscountApprovalStatus(
                                context,
                                customerType,
                                "APPROVED",
                                "",
                              );
                            },
                            child: Container(
                              height: 36,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: blue8ED0,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: const Text_Widget(
                                text: "Approve",
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }

              // ── Approved ──
              else if (status == "APPROVED") {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    ...customerType.products.map((product) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text_Widget(
                              text: product.productName,
                              fontSize: font12,
                              fontweight: wt500,
                            ),
                          ),
                          Text_Widget(
                            text: "AED ${product.productPrice.toStringAsFixed(2)}",
                            fontSize: font12,
                            color: Colors.green,
                            fontweight: wt500,
                          ),
                          const SizedBox(width: 10),
                          Text_Widget(
                            text: "Qty: ${product.count}",
                            fontSize: font12,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                    )),
                  ],
                );
              }

              // ── Rejected ──
              else {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    ...customerType.products.map((product) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text_Widget(
                              text: product.productName,
                              fontSize: font12,
                              fontweight: wt500,
                            ),
                          ),
                          Text_Widget(
                            text: "AED ${product.productPrice.toStringAsFixed(2)}",
                            fontSize: font12,
                            color: Colors.red,
                            fontweight: wt500,
                          ),
                          const SizedBox(width: 10),
                          Text_Widget(
                            text: "Qty: ${product.count}",
                            fontSize: font12,
                            color: grey5A5A,
                          ),
                        ],
                      ),
                    )),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
