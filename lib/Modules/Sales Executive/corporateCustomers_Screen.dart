import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/calendarBox_Widget.dart';
import '../../Widgets/calendarTextfield_Widget.dart';
import '../../Widgets/container_Widget.dart';
import '../../Widgets/filter_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class CorporateCustomersScreen extends StatelessWidget {
  const CorporateCustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor:whiteFFFF,
        toolbarHeight:height/12.7 ,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
            child: Text_Widget(text: "Corporate Customers",
              fontSize:font16,
              fontweight: wt500,)
        ),
      ),
      body:

      Column(

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SearchBar_Widget(
                length: width/1.3,
              ),
              Filter_Widget(onPressed: (){})
            ],
          ),
          const SizedBox(height: 18,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height:height/18.7,
                width: width/1.3,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color:whiteFFFF,
                ),
                child: TextField(

                  keyboardType: const TextInputType.numberWithOptions(),
                  style: GoogleFonts.poppins(textStyle:  TextStyle(
                    fontSize: font14,
                    color:black0000,
                  ),),
                  controller: datePickerController,
                  //readOnly: true,
                  decoration: const InputDecoration(
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                  ),
                ),
              ),
              CalenderBox_Widget(),
            ],
          ),
          const Container_Widget(
              backgroundColor:violetCCF0,
              title: 'Corporate Customers',
              data1: '170 AED',
              data2: '20',
              textColor: violet2E9E),

          Consumer<MainProvider>(
              builder: (context,value,child) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color:grey.withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text_Widget(text: "Customer Type",
                              fontSize: font11),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            constraints: BoxConstraints(maxWidth: width/1.6),
                            decoration: BoxDecoration(
                              color: greyF3F3,
                              borderRadius: BorderRadius.circular(16),),
                            child: Text_Widget(text: 'Residency Customer',
                              fontSize: font11,
                              color: blue3F9D,),
                          )

                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Row(
                          children: [
                            Text_Widget(text: "Building Name",
                                fontSize: font11),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              constraints: BoxConstraints(maxWidth: width/1.6),
                              decoration: BoxDecoration(
                                color: greyF3F3,
                                borderRadius: BorderRadius.circular(16),),
                              child: Text_Widget(text: 'Residency Customer',
                                fontSize: font11,
                                color: blue3F9D,),
                            )

                          ],
                        ),
                      ),

                      // Expanded content
                      if (value.isExpanded)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text_Widget(text: "Invoice ID",
                                      fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    margin: const EdgeInsets.symmetric(horizontal: 5),
                                    constraints: BoxConstraints(maxWidth: width/1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),),
                                    child: Text_Widget(text: '042023001',
                                      fontSize: font11,
                                      color: blue3F9D,),
                                  )

                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text_Widget(text: "Customer Name",
                                      fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    margin: const EdgeInsets.symmetric(horizontal: 5),
                                    constraints: BoxConstraints(maxWidth: width/1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),),
                                    child: Text_Widget(text: 'Muhammed Irfan',
                                      fontSize: font11,
                                      color: blue3F9D,),
                                  )

                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text_Widget(text: "Mobile Number",
                                      fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    margin: const EdgeInsets.symmetric(horizontal: 5),
                                    constraints: BoxConstraints(maxWidth: width/1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),),
                                    child: Text_Widget(text: '055 748 3347',
                                      fontSize: font11,
                                      color: blue3F9D,),
                                  )

                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text_Widget(text: "Floor Number",
                                      fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    margin: const EdgeInsets.symmetric(horizontal: 5),
                                    constraints: BoxConstraints(maxWidth: width/1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),),
                                    child: Text_Widget(text: '5',
                                      fontSize: font11,
                                      color: blue3F9D,),
                                  )

                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text_Widget(text: "Room Number",
                                      fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    margin: const EdgeInsets.symmetric(horizontal: 5),
                                    constraints: BoxConstraints(maxWidth: width/1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),),
                                    child: Text_Widget(text: '306',
                                      fontSize: font11,
                                      color: blue3F9D,),
                                  )

                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  Text_Widget(text: "Bottle count",
                                      fontSize: font11),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    margin: const EdgeInsets.symmetric(horizontal: 5),
                                    constraints: BoxConstraints(maxWidth: width/1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),),
                                    child: Text_Widget(text: '15',
                                      fontSize: font11,
                                      color: blue3F9D,),
                                  )

                                ],
                              ),
                            ),
                          ],
                        ),

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            padding: const EdgeInsets.all(4),
                            width: width/1.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: blueF3FF,),
                            child: Text_Widget(
                              text: value.isExpanded ? 'Show Less' : 'Show More',
                              fontSize: font9,
                              color: blue3F9D,
                              fontweight: wt500,)


                        ),
                      ),
                    ],
                  ),
                );
              }
          ),
        ],
      ),


    );
  }
}
