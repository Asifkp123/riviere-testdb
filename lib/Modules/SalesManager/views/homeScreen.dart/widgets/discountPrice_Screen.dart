import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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
      body: Column(
        children: [
          sizedBoxHT10,
          Consumer<SalesManagerHomeScreenProvider>(
            builder: (context2,smHPro,child) {
              return CustomTabBarForSm(
                categories: const ['Pending', 'Approved', 'Reject'],
                counts: const [0,0,0],
                selectedCategory: smHPro.discountPriceStatus,
                onCategorySelected: (subTab) {
                  smHPro.updateDiscountPrice(subTab);
                },
                onToggleIndexChanged: (index) {

                },
              );
            }
          ),
          sizedBoxHT5,
          Padding(
            padding:const EdgeInsets.symmetric(vertical: 9,horizontal: 10),
            child: Row(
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
                                Text_Widget(text:"From Date", fontSize: font13),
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
                                Text_Widget(text:"To Date", fontSize: font13),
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
            ),
          ),
          Expanded(
            child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
            
                  },
                  child: DetailCard(
                      showRedGreenIcon: false,
                      customerType: EnquiryModel.dummy()),
                ),
                separatorBuilder: (context, index) => sizedBoxHT10,
                itemCount: 10),
          )
        ],
      ),
    );
  }


}

class DetailCard extends StatelessWidget {
  const DetailCard({super.key, required this.customerType, required this.showRedGreenIcon});
  final EnquiryModel customerType;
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
                padding:
                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                child: Text_Widget(
                  text: '23/08/2025',
                  fontSize: font11,
                  color: blue3F9D,
                ),
              ),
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
          CustomerCardWidget(
            showCustomerId: false,items: customerType,
            // roomType: customerType == "Residence Customer" ? 'Room' : "Floor",
            showContactButtons: false,
          ),
          sizedBoxHT10,
          Consumer<SalesManagerHomeScreenProvider>(
              builder: (context2,smHPro,child) {
              return smHPro.discountPriceStatus=="Pending"?
                Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Expanded(child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:whiteF4F4,
                      borderRadius:BorderRadius.circular(8)
                    ),
                    child: Text_Widget(text: "6.00", fontSize: 14,color: Colors.black,fontweight: wt600,),
                  )),
                  sizedBoxWT5,
                  Expanded(child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:red40000,
                      borderRadius:BorderRadius.circular(28)
                    ),
                     child: const Text_Widget(text: "Reject", fontSize: 14,color: Colors.white,),
                  )),
                  sizedBoxWT5,
                  Expanded(child: Container(
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:blue8ED0,
                      borderRadius:BorderRadius.circular(28)
                    ),
                     child: const Text_Widget(text: "Approve", fontSize: 14,color: Colors.white,),
                  )),

                ],
              ):
                Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text_Widget(text: "Approved Price", fontSize: 12,color: Colors.black,fontweight: wt400,),),
                  Expanded(child:Text_Widget(
                    textAlign: TextAlign.right,
                      text: "6.00 ", fontSize: 14,color: Colors.black,fontweight: wt500),),


                ],
              );
            }
          ),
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
