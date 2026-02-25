import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/customerCardWidget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../modalClass/discountPriceModel.dart';

class DiscountPriceScreen extends StatelessWidget {
  const DiscountPriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Discount Price',
        fontWeight: wt600,
        fontSize: 16,
      ),
      body: SafeArea(
        child: Column(
          children: [
            sizedBoxHT10,
            Consumer<SalesManagerHomeScreenProvider>(
              builder: (context, salesManagerPro, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          salesManagerPro.setSelectedDiscountPriceType('WATER_PRICE');
                          // _fetchDataForCategory(context, selectedCategory, salesManagerPro);
                        },
                        child: Container(
                          width: width/2.5,

                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedDiscountPriceType == 'WATER_PRICE' ? blue3F9D : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Water Price',
                              style: TextStyle(
                                color: salesManagerPro.selectedDiscountPriceType == 'WATER_PRICE' ? whiteFFFF : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          salesManagerPro.setSelectedDiscountPriceType('PET_BOTTLE');
                          // _fetchDataForCategory(context, selectedCategory, salesManagerPro);
                        },
                        child: Container(
                          width: width/2.5,
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedDiscountPriceType == 'PET_BOTTLE' ? blue3F9D : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Pet Bottle',
                              style: TextStyle(
                                color: salesManagerPro.selectedDiscountPriceType == 'PET_BOTTLE' ? whiteFFFF : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            sizedBoxHT10,
            Consumer<SalesManagerHomeScreenProvider>(
              builder: (context2,smHPro,child) {
                return CustomTabBarForSm(
                  categories: const ['Pending', 'Approved', 'Reject'],
                  counts: const [0,0,0],
                  selectedCategory: smHPro.discountPriceStatus,
                  onCategorySelected: (subTab) {
                    smHPro.updateDiscountPrice(subTab);
                    DateTime day=DateTime.now();
                    smHPro.setDpFromDate(day);
                    smHPro.setDpTODate(day);
                    if(subTab=="Pending"){
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      smHPro.fetchDiscountPrice('PENDING',firstDate,endDate);
                    }
                    else if(subTab=="Approved"){
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      smHPro.fetchDiscountPrice('APPROVED',firstDate,endDate);
                    }else{
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                      smHPro.fetchDiscountPrice('REJECTED',firstDate,endDate);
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
                                      smHPro.setDpFromDate(selectedDate);
                                      if(smHPro.discountPriceStatus=="Pending"){
                                        smHPro.fetchDiscountPrice('PENDING',firstDate,endDate);
                                      }
                                      else if(smHPro.discountPriceStatus=="Approved"){
                                        smHPro.fetchDiscountPrice('APPROVED',firstDate,endDate);
                                      }else{
                                        smHPro.fetchDiscountPrice('REJECTED',firstDate,endDate);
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
                                      smHPro.dpFromDate.isNotEmpty?
                                      smHPro.dpFromDate:
                                      "From Date", fontSize: font13),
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
                                      if (smHPro.dpFromDateTime != null) {
                                      DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999).toUtc();
                                      smHPro.setDpTODate(selectedDate);
                                      if(smHPro.discountPriceStatus=="Pending"){
                                        smHPro.fetchDiscountPrice('PENDING',smHPro.dpFromDateTime!,endDate);
                                      }
                                      else if(smHPro.discountPriceStatus=="Approved"){
                                        smHPro.fetchDiscountPrice('APPROVED',smHPro.dpFromDateTime!,endDate);
                                      }else{
                                        smHPro.fetchDiscountPrice('REJECTED',smHPro.dpFromDateTime!,endDate);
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
                                      smHPro.dpToDate.isNotEmpty?
                                      smHPro.dpToDate:
                                      "To Date", fontSize: font13),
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
                  return smHPro.discountPriceDataList.isNotEmpty?
                    ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      separatorBuilder: (context, index) => sizedBoxHT10,
                      itemCount:smHPro.discountPriceDataList.length,
                    itemBuilder: (context, index){
                        var item =smHPro.discountPriceDataList[index];
                    return DetailCard(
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
        ),
      ),
    );
  }


}

class DetailCard extends StatelessWidget {
  const DetailCard({super.key, required this.customerType, required this.showRedGreenIcon});
  final DiscountPriceModel customerType;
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
                    if (status == "PENDING") {
                      return outputDateFormat.format(customerType.enquiryDate);
                    } else if (status == "APPROVED") {
                      return outputDateFormat.format(customerType.approvedDate);
                    } else {
                      return outputDateFormat.format(customerType.rejectedDate);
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

          sizedBoxHT10,
          Consumer<SalesManagerHomeScreenProvider>(
            builder: (context, smHPro, child) {
              final status = customerType.approvalStatus;

              if (status == "PENDING") {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price input field
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: whiteF4F4,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: TextFormField(
                          controller: customerType.discountController,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: wt600,
                            color: Colors.black,
                          ),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            hintText: "Price",
                            hintStyle: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: wt500,
                            ),
                            border: InputBorder.none,
                          ),
                          onChanged: (value) {
                            customerType.discountPrice = double.tryParse(value) ?? 0.0;
                          },
                        ),
                      ),
                    ),

                    sizedBoxWT5,

                    // Reject button
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          smHPro.rejectDiscountPrice(
                            customerType.discountController.text,
                            customerType.enquiryId,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Discount Rejected Successfully"),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                            ),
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

                    // Approve button
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          final discountText = customerType.discountController.text;
                          if (discountText.isNotEmpty) {
                            smHPro.approveDiscountPrice(
                              discountText,
                              customerType.enquiryId,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Discount Approved Successfully"),
                                backgroundColor: Colors.green,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          } else {
                            showSnackbar(context, 'Please enter the discount price');
                          }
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
                );
              }

              // Approved state
              else if (status == "APPROVED") {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Expanded(
                      child: Text_Widget(
                        text: "Approved Price",
                        fontSize: 12,
                        color: Colors.black,
                        fontweight: wt400,
                      ),
                    ),
                    Expanded(
                      child: Text_Widget(
                        textAlign: TextAlign.right,
                        text: customerType.approvedPrice.toString(),
                        fontSize: 14,
                        color: Colors.black,
                        fontweight: wt500,
                      ),
                    ),
                  ],
                );
              }

              // Rejected state
              else {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Expanded(
                      child: Text_Widget(
                        text: "Rejected Price",
                        fontSize: 12,
                        color: Colors.black,
                        fontweight: wt400,
                      ),
                    ),
                    Expanded(
                      child: Text_Widget(
                        textAlign: TextAlign.right,
                        text: customerType.discountPrice.toString(),
                        fontSize: 14,
                        color: Colors.black,
                        fontweight: wt500,
                      ),
                    ),
                  ],
                );
              }
            },
          )

        ],
      ),
    );
  }
}

class CustomTabBarForSm extends StatelessWidget {
  final List<String> categories;
  final List<int> counts;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color? selectedContainerColor;

  const CustomTabBarForSm({
    super.key,
    required this.categories,
    required this.counts,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor,
  });

  @override
  Widget build(BuildContext context) {
    final blueColor = selectedContainerColor ?? blue4E9E;
    const whiteColor = Color(0xFFFFFFFF);
    final greyBg = const Color(0xFFE6E6E6).withOpacity(0.67);
    const greyText = Color(0xFF545454);
    final countBgSelected = whiteColor.withOpacity(0.27);
    final countBgUnselected = greyBg.withOpacity(0.5);
    const countTextSelected = whiteColor;
    const countTextUnselected = greyText;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // border: Border.all(color: const Color(0xFFE6E6E6), width: 0.5),
          borderRadius: BorderRadius.circular(12),

        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(categories.length, (index) {
            final String category = categories[index];
            final int count = counts.length > index ? counts[index] : 0;
            final bool isSelected = category == selectedCategory;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  onCategorySelected(category);
                  onToggleIndexChanged(index);
                },
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    // Fixed padding to prevent height increase
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8), // Reduced vertical padding for consistency
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isSelected ? blueColor : greyBg,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected ? whiteColor : greyText,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (count > 0) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isSelected ? countBgSelected : countBgUnselected,
                              shape: BoxShape.circle, // Round container
                              // border: Border.all(
                              //   color: isSelected ? whiteColor : greyText,
                              //   width: 0.5,
                              // ),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                            ),
                            child: Text(
                              count.toString(),
                              style: TextStyle(
                                color: isSelected ? countTextSelected : countTextUnselected,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
