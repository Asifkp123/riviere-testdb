import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../../../Controllers/serviceAgreementControllerGM.dart';

class LostServiceAgreementGM extends StatelessWidget {
  const LostServiceAgreementGM({super.key});

  @override
  Widget build(BuildContext context) {
    ServiceAgreementProviderGM mainPro = ServiceAgreementProviderGM();

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final List<String> Region = [
      'Dubai',
      'Abu dhabi',
      "Al Ain",
      "Sharja",
      "Ajman"
    ];
    final List<String> Route = [
      '101',
      '102',
      '103',
      '104',
      '105',
    ];
    print(height);
    print(width);
    return Consumer<ServiceAgreementProviderGM>(
        builder: (context, value, child) {
      return Column(
        children: [
          SizedBox(
            height: height / 29,
          ),
          SizedBox(
            // height: height / 18,
            child: Row(
              children: [
                Expanded(
                    child: SizedBox(
                  child: SearchBar_Widget(
                    length: width / 4,
                    borderRadius: width / 160,
                    borderColor: whiteEBEB,
                    label: 'Search Customer',
                    iconSize: width / 80,
                    iconColor: grey8787,
                    fontSize: 16,
                    textColor: grey8787,
                  ),
                )),
                SizedBox(
                  width: width / 70,
                ),
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: whiteF5F5,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: CustomAutocomplete(
                              hintTextSize: 14,
                              hintTextWeight: wt400,
                              hintTextColor: Colors.black,
                              height: 50,
                              backgroundColor: whiteF5F5,
                              title: '',
                              borderRadius: 14,
                              borderColor: whiteF5F5,
                              showTitle: false,
                              hintText: 'Regions',
                              options: Region,
                              onSelected: (String selection) {}),
                        ),
                      ),
                      SizedBox(
                        width: width / 102,
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: whiteF5F5,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: CustomAutocomplete(
                              hintTextSize: 14,
                              hintTextWeight: wt400,
                              hintTextColor: Colors.black,
                              height: 50,
                              backgroundColor: whiteF5F5,
                              title: '',
                              borderRadius: 14,
                              borderColor: whiteF5F5,
                              showTitle: false,
                              hintText: 'Route',
                              options: Route,
                              onSelected: (String selection) {}),
                        ),
                      ),
                      SizedBox(
                        width: width / 102,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () => mainPro.selectFromDate(context),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: width / 20,
                            height: 48,
                            padding: EdgeInsets.all(width / 140),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius:
                                    BorderRadius.circular(width / 160),
                                border: Border.all(color: whiteEBEB)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.calendar_month_outlined,
                                  color: black0000,
                                  size: width / 112,
                                ),
                                sizedBoxWT8,
                                Flexible(
                                  child: mainPro.selectedFromDateMA != null
                                      ? Text(
                                          DateFormat('dd/MM/yyyy').format(
                                              mainPro.selectedFromDateMA!),
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            fontSize: width / 137,
                                          ),
                                        )
                                      : Text("From Date",
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            color: grey5454,
                                            fontWeight: wt400,
                                            fontSize: 14,
                                          )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT10,
                      Expanded(
                        child: InkWell(
                          onTap: () => mainPro.selectToDate(context),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: width / 25,
                            height: 48,
                            padding: EdgeInsets.all(width / 160),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius:
                                    BorderRadius.circular(width / 160),
                                border: Border.all(color: whiteEBEB)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.calendar_month_outlined,
                                  color: black0000,
                                  size: width / 112,
                                ),
                                sizedBoxWT8,
                                Flexible(
                                  child: mainPro.selectedToDateMA != null
                                      ? Text(
                                          DateFormat('dd/MM/yyyy').format(
                                              mainPro.selectedToDateMA!),
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            fontSize: width / 137,
                                          ),
                                        )
                                      : Text("To Date",
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            color: grey5454,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: height / 29,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: width / 2.1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: width / 4.5,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/user-group.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          // Added Flexible
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: '4',
                                fontSize: width / 80,
                                fontweight: wt600,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              Text_Widget(
                                text: "Customers",
                                textOverflow: TextOverflow.ellipsis,
                                fontSize: width / 142.22,
                                color: grey5454,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: width / 4.5,
                    padding: EdgeInsets.all(width / 91.42),
                    decoration: BoxDecoration(
                        color: blueDAEE,
                        borderRadius: BorderRadius.circular(width / 128)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/web/icons/emptyGallonBottleNew.png",
                          width: width / 38.78,
                          height: width / 38.78,
                          color: blue008E,
                        ),
                        sizedBoxWT10,
                        Flexible(
                          // Added Flexible
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: '8',
                                fontSize: width / 80,
                                fontweight: wt600,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              Text_Widget(
                                text: "5 Gallon Bottles",
                                textOverflow: TextOverflow.ellipsis,
                                fontSize: width / 142.22,
                                color: grey5454,
                                fontweight: wt500,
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
          ),
          SizedBox(
            height: height / 29,
          ),
          ListView.builder(
              shrinkWrap: true,
              itemCount: 5,
              itemBuilder: (context, i) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Container(
                    // width: width/20,
                    padding: EdgeInsets.all(width / 160),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(width / 106.66),
                        border: Border.all(color: whiteEBEB)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            // color: yellowFFC1,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Five Gallon Bottle ',
                                      fontSize: width / 120,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                    ),
                                    Text_Widget(
                                      text: '20 AED / Bottle',
                                      fontSize: width / 120,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: height / 63,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Lost ',
                                      fontSize: width / 120,
                                      color: black0000,
                                      fontweight: wt600,
                                    ),
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Text_Widget(
                                            text: '40 AED ',
                                            fontSize: width / 120,
                                            color: red3B30,
                                            fontweight: wt500,
                                          ),
                                          Text_Widget(
                                            text: '-',
                                            fontSize: width / 120,
                                            color: black0000,
                                            fontweight: wt500,
                                          ),
                                          Text_Widget(
                                            text: ' 40 AED',
                                            fontSize: width / 120,
                                            color: greenC759,
                                            fontweight: wt500,
                                          ),
                                          Text_Widget(
                                            text: ' =',
                                            fontSize: width / 120,
                                            color: black0000,
                                            fontweight: wt500,
                                          ),
                                          Text_Widget(
                                            text: ' 0 AED',
                                            fontSize: width / 120,
                                            color: black0000,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: height / 118,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.person,
                                            color: black0000,
                                            size: width / 96,
                                          ),
                                          SizedBox(
                                            width: width / 240,
                                          ),
                                          Text_Widget(
                                              text: 'Rahman Ali',
                                              fontSize: width / 137.14)
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: height / 78,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: EdgeInsets.all(width / 160),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(
                                                width / 106.66),
                                            border:
                                                Border.all(color: whiteEBEB)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image(
                                              image: AssetImage(
                                                  'assets/images/pdf_Img.png'),
                                              width: width / 137,
                                            ),
                                            SizedBox(
                                              width: width / 192,
                                            ),
                                            Text_Widget(
                                              text: 'Agreement PDF',
                                              fontSize: width / 137.14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 50,
                                    ),
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.all(width / 160),
                                      decoration: BoxDecoration(
                                        color: blue8ED0,
                                        borderRadius: BorderRadius.circular(
                                            width / 106.66),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.add_circled,
                                            color: whiteFFFF,
                                          ),
                                          SizedBox(
                                            width: width / 200,
                                          ),
                                          Text_Widget(
                                            text: 'Adjust',
                                            fontSize: width / 137.14,
                                            color: whiteFFFF,
                                          )
                                        ],
                                      ),
                                    ))
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 48,
                        ),
                        Container(
                          height: height / 6,
                          width: width / 1920,
                          color: grey9B9B,
                        ),
                        SizedBox(
                          width: width / 48,
                        ),
                        Expanded(
                          child: Container(
                            //  color: yellowFFC1,
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Image(
                                      image: AssetImage(
                                          'assets/icons/person2_Icon.png'),
                                      width: width / 106.66,
                                    ),
                                    SizedBox(
                                      width: width / 192,
                                    ),
                                    Text_Widget(
                                      text: 'Muhammed Irfan',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: height / 75,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.phone_outlined,
                                      color: black0000,
                                      size: width / 106.66,
                                    ),
                                    SizedBox(
                                      width: width / 192,
                                    ),
                                    Text_Widget(
                                      text: '055 748 3347',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: height / 75,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.building_2_fill,
                                      color: black0000,
                                      size: width / 106.66,
                                    ),
                                    SizedBox(
                                      width: width / 192,
                                    ),
                                    Text_Widget(
                                      text: 'Shadiya Buliding - 101 A',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: height / 75,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Image(
                                            image: AssetImage(
                                                'assets/icons/bottleOutlined.png'),
                                            width: width / 200,
                                          ),
                                          SizedBox(
                                            width: width / 192,
                                          ),
                                          Text_Widget(
                                            text: '2',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 80,
                                    ),
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.square_stack_3d_up,
                                            color: black0000,
                                            size: width / 106.66,
                                          ),
                                          SizedBox(
                                            width: width / 192,
                                          ),
                                          Text_Widget(
                                            text: '5',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 80,
                                    ),
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.bed_outlined,
                                            color: black0000,
                                            size: width / 106.66,
                                          ),
                                          SizedBox(
                                            width: width / 192,
                                          ),
                                          Text_Widget(
                                            text: '306',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 80,
                                    ),
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Image(
                                            image: AssetImage(
                                                'assets/icons/location.png'),
                                            width: width / 106.66,
                                          ),
                                          SizedBox(
                                            width: width / 192,
                                          ),
                                          Text_Widget(
                                            text: 'Ajman',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 80,
                                    ),
                                    SizedBox(
                                      child: Row(
                                        children: [
                                          Image(
                                            image: AssetImage(
                                                'assets/icons/route-03New.png'),
                                            color: black0000,
                                            width: width / 106.66,
                                          ),
                                          SizedBox(
                                            width: width / 192,
                                          ),
                                          Text_Widget(
                                            text: '2',
                                            fontSize: width / 137.14,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: width / 80,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '05-07-2024',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
        ],
      );
    });
  }
}
