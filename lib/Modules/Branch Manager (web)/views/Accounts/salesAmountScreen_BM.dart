import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class SalesAmountScreenBm extends StatelessWidget {
   SalesAmountScreenBm({super.key});

  List<String> allColumns = [

    'Product',
    'Count',
    '4 AED',
    '5 AED',
    '6.5 AED',

  ];

  List<List<String>> allRows = [
    ['Five Gallon', '200', '50', '50','100',],
    ['Mini Water Dispenser', '10', '','','', ],
    ['Hot& Cool Dispenser', '20', '','','', ],
    ['Manual Pump', '20 ',  '','','' , ],
    ['Bottle Rak', '20 ',  '','','', ],
    ['220 ml', '10 ', '','','' , ],
    ['330 ml', '10 ', '','','' , ],
    ['500 ml', '10 ', '','','' , ],
    ['1.5 L', '10 ', '','','' , ],
    ['Coupon Book AED 375', '2 ', '','','' , ],
    ['Coupon Book AE 320', '4 ', '','','' , ],
    ['Coupon Book AE 160', '4 ', '','','' , ],
    ['Coupon Book AE 65', '5 ', '','','' , ],
    ['Total', '320 ', '200 AED','250 AED','650 AED' , ],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              padding:   EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                children: [
                  Container(
                    padding:EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        border: Border.all(color: greyF4F5),
                        shape:  BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:whiteEBEB.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(1, 1), // Changes position of shadow
                          ),
                        ]
                    ),
                    child: Icon(CupertinoIcons.back,size: 25,color: black0000,),
                  ),
                  sizedBoxWT25,
                  Text_Widget(text: 'Sale Amount', fontSize: font18,fontweight: wt500,color: black0000,)
                ],
              ),
            ),
            Container(
              margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
              padding:   EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        SizedBox(
                          child: Row(
                            children: [
                              Container(
                                width: 35,
                                height: 35,
                                margin: EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),),
                                child: Image.asset('assets/web/images/headCashier2.png',fit: BoxFit.fill,),
                              ),
                              sizedBoxWT10,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text_Widget(text: 'Ariff Muhammed Khan', fontSize: font14,fontweight: wt500,),
                                  Row(
                                    children: [
                                      Text_Widget(text: 'EMP ID : ', fontSize: font10,color: grey5454,),
                                      Text_Widget(text: '1256', fontSize: font12,color: blue8ED0,fontweight: wt600,),
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT16,
                        _buildDataTable(allColumns, allRows,context),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 60),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      boxShadow: const [
                        BoxShadow(
                          color: grey05opt0D,
                          offset: Offset(0, 1),
                          blurRadius: 20,
                          spreadRadius: 0,
                        ),
                      ],
                      color: whiteFFFF,
                    ),
                    child: Column(
                      children: [
                        Text_Widget(text: '13,360 AED', fontSize: font32,fontweight: wt800,color: blue3F9D,),
                        Text_Widget(text: 'Total Sales Amount', fontSize: font12,fontweight: wt500,color: grey5454,)
                      ],
                    ),
                  )

                ],
              ),
            ),
          ],
        ),
      )
      ,

    );
  }
}

Widget _buildDataTable(
    List<String> columns, List<List<String>> rows, BuildContext context) {
  final double tableWidth = MediaQuery.of(context).size.width*0.7;

  return SizedBox(
    width: double.infinity,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: tableWidth),
        child: Theme(
          data: Theme.of(context).copyWith(
            dataTableTheme: DataTableThemeData(
              headingTextStyle: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              dataTextStyle: const TextStyle(fontSize: 12),
              horizontalMargin:8,
              columnSpacing: 12,
              dividerThickness: 0.5,
              headingRowHeight: 44,
              headingRowColor: MaterialStateProperty.all(blueF3FF),
            ),
          ),
          child: DataTable(
            border: TableBorder.all(
              color: whiteFFFF,
              width: 0.2,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            columns: [
              ...columns.map((column) {
                return DataColumn(
                  label: Text_Widget(
                   text:  column, fontSize: font16,
                    fontweight: wt600,
                  ),
                );
              }),
            ],
            rows: List.generate(
              rows.length,
                  (index) {
                final bool  containsTotal = rows[index]
                    .any((cell) => cell.toLowerCase().contains('total'));
                return DataRow(
                  color: MaterialStateProperty.all(
                    containsTotal ? whiteF4F4 : whiteFFFF),
                  cells: [
                    ...rows[index].map((cell) {
                      return DataCell(Text_Widget(text:
                        cell,
                        fontSize: font12,
                        fontweight: wt500,
                      ));
                    }).toList(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ),
  );
}

