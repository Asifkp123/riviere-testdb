import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/fontWeights.dart';


Widget Sales_Report_ListFor_SalesExecutive(BuildContext context,int index,List<String>name){
  return Container(
    height: 400,
    child: ListView.builder(
    itemCount: name.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 23),
          height: 160,
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: CupertinoColors.inactiveGray.withOpacity(0.34))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Icon(
                              CupertinoIcons.person,
                              color: blue3F9D,
                              size: 13,
                            ),
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                            child: Text_Widget(
                              text: 'Residence Customer',
                              fontSize: font11,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT8,
                    Row(
                      children: [
                        Image.asset('assets/icons/person2_Icon.png', scale: 3.5),
                        sizedBoxWT8,
                        Text(
                          'Muhammed Irfan',
                          style: GoogleFonts.poppins(
                            fontWeight: wt500,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT8,
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 19,
                          color: black0000,
                        ),
                        sizedBoxWT8,
                        Text_Widget(
                          text: '055 748 3347',
                          fontSize: font12,
                        )
                      ],
                    ),
                    sizedBoxHT8,
                    Row(
                      children: [
                        Image(image: AssetImage(
                            'assets/icons/idIcon.png',),width: 20,
                        ),
                        sizedBoxWT8,
                        Text_Widget(text: 'ID987654',
                          fontSize:font12 ,
                          fontweight: wt500,)
                      ],
                    ),
                    sizedBoxHT8,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3 ),
                      child: Row(
                        children: [
                          Image.asset("assets/icons/bottleOutlined.png",width: 9,),
                          sizedBoxWT15,
                          Text_Widget(text: '2',
                            fontSize:font12 ,
                            fontweight: wt500,),

                           sizedBoxWT15,
                          Image.asset("assets/icons/book .png",width: 15,),
                          SizedBox(width: 4,),
                          Text_Widget(text: '5',
                            fontSize:font12 ,
                            fontweight: wt500,),

                          sizedBoxWT15,
                          Image.asset("assets/icons/bedList.png",width: 15,),
                          SizedBox(width: 4,),
                          Text_Widget(text: '306',
                            fontSize:font12 ,
                            fontweight: wt500,),

                          sizedBoxWT15,
                          Image.asset("assets/icons/location.png",width: 15,),
                          SizedBox(width: 4,),
                          Text_Widget(text: 'Ajman',
                            fontSize:font10 ,
                            fontweight: wt500,),

                          sizedBoxWT15,
                          Image.asset("assets/icons/routeIcon.png",width: 15,),
                          SizedBox(width: 4,),
                          Text_Widget(text: '109',
                            fontSize:font12 ,
                            fontweight: wt500,),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // SizedBox(width: 300,),
              Padding(
                padding: const EdgeInsets.only(top: 45),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.corporate_fare_outlined,
                          color: black0000,
                          size: 15,
                        ),
                        sizedBoxWT8,
                        Text_Widget(
                            text: 'Shadiya Buliding - 101 A',
                            fontSize: font12),
                      ],
                    ),
                    sizedBoxHT15,
                    Row(
                      children: [
                        Image.asset("assets/icons/note.png",width: 15,),
                        sizedBoxWT8,
                        Row(
                          children: [
                            Text_Widget(
                                text: '2024125',
                                fontSize: font12),
                            sizedBoxWT15,
                            Image.asset("assets/icons/call Exi.png",width: 15,),
                            SizedBox(width: 4,),
                            Text_Widget(text: '6.5 AED',
                              fontSize:font12 ,
                              fontweight: wt500,),

                            sizedBoxWT15,
                            Image.asset("assets/icons/coupon.png",width: 17,),
                            SizedBox(width: 4,),
                            Text_Widget(text: name[index],
                              fontSize:font10 ,
                              fontweight: wt500,),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                    Text_Widget(text: '12-08-2024   12:40 PM',
                      fontSize:font12 ,
                      fontweight: wt500,
                      color: Color(0xff545454),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    ),
  );
}