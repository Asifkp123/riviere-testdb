import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/settlementrep_gen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Accounts/techinnovationgen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class CorpcustGeneral extends StatelessWidget {
  CorpcustGeneral({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<GeneralController>(
            builder: (context, val, child) {
              return Container(
                height: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: const Offset(0, 16),
                      blurRadius: 16,
                      spreadRadius: -2,
                    ),
                  ],
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterButton(
                            label: "All",
                            isSelected: val.selectedcustfilt == "ALL",
                            onTap: () => val.updateCustfilt("ALL"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Abu Dhabi",
                            isSelected: val.selectedcustfilt == "Abu Dhabi",
                            onTap: () => val.updateCustfilt("Abu Dhabi"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Dubai",
                            isSelected: val.selectedcustfilt == "Dubai",
                            onTap: () => val.updateCustfilt("Dubai"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Sharjah",
                            isSelected: val.selectedcustfilt == "Sharjah",
                            onTap: () => val.updateCustfilt("Sharjah"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Umm Al Qaiwain",
                            isSelected: val.selectedcustfilt == "Umm Al Qaiwain",
                            onTap: () => val.updateCustfilt("Umm Al Qaiwain"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Fujairah",
                            isSelected: val.selectedcustfilt == "Fujairah",
                            onTap: () => val.updateCustfilt("Fujairah"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Ajman",
                            isSelected: val.selectedcustfilt == "Ajman",
                            onTap: () => val.updateCustfilt("Ajman"),
                          ),
                          sizedBoxWT5,
                          FilterButton(
                            label: "Ras Al Khaimah",
                            isSelected: val.selectedcustfilt == "Ras Al Khaimah",
                            onTap: () => val.updateCustfilt("Ras Al Khaimah"),
                          ),



                        ],
                      ),
                    ),
                    sizedBoxHT15,
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26.0),
                              color: whiteFFFF,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                            child: TextField(
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 27, vertical: 12),
                                prefixIcon: const Icon(
                                  Icons.search,
                                  color: grey9B9B,
                                ),
                                hintText: 'Search',
                                hintStyle: TextStyle(
                                    color: grey9B9B,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: grey9B9B),
                                  borderRadius: BorderRadius.circular(26.0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: grey9B9B),
                                  borderRadius: BorderRadius.circular(26.0),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: grey9B9B),
                                  borderRadius: BorderRadius.circular(26.0),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(child: SizedBox()),
                      ],
                    ),
                    Expanded(child: detailScreen(context)),
                  ],
                ),
              );
            }),
      ),
    );
  }


}
Widget detailScreen(BuildContext context) {
  List<String> name = [
    'Tech Innovations Inc.',
    'Future Solutions LLC',
    'Global Dynamics Corp.'
  ];
  return Column(
    children: [
      sizedBoxHT20,
      InkWell(
        onTap: () {
          callNext(Techinnovationgen(), context);
        },
        child: ListView.builder(
          itemCount: name.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x19000000),
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 8),
                      blurRadius: 16,
                      spreadRadius: -1,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/user 2.png',
                      scale: 2,
                    ),
                    sizedBoxWT10,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: name[index],
                          fontSize: 14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        Text_Widget(
                          text: '+0548392361',
                          fontSize: 14,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: '1600.00 AED',
                          fontSize: 14,
                          fontweight: wt500,
                          color: black1111,
                        ),
                        Text_Widget(
                          text: '+5 Bottles',
                          fontSize: 14,
                          fontweight: wt400,
                          color: grey5454,
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      )
    ],
  );
}
