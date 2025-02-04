import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/controllers/serviceAgrementSEController.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class ServiceAgreementSEnew extends StatelessWidget {
   ServiceAgreementSEnew({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
    Provider.of<ServiceAgreementSEController>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedDate) {
      dateProvider.updateDate(picked);
    }
  }

  List<String> Servicename = [
    "Facilities",
    "Deposit",
    "Facilities",
  ];

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<ServiceAgreementSEController>(context);
    // String formattedDate = DateFormat('MM/dd/yyyy').format(selectedDate);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(
            children: [
              InkWell(
                onTap: () => _selectDate(context),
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
                      Text(DateFormat('dd/MM/yyyy')
                          .format(homeProvider.selectedDate)),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              Consumer<ServiceAgreementSEController>(
                builder: (context, provider, child) {
                  return ListView.builder(
                    itemCount: Servicename.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          provider.toggle(index); // Toggle the specific index
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "Five Gallon Bottle",
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: blue3F9D),
                                  Text_Widget(
                                      text: "6.5 AED / Bottle",
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: blue3F9D),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: Servicename[index],
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: Colors.black),
                                    Row(
                                      children: [
                                        Text_Widget(
                                            text: '2',
                                            fontSize: font14,
                                            fontweight: wt600,
                                            color: Colors.black),
                                        const SizedBox(width: 10),
                                        const Text(" | ",
                                            style: TextStyle(color: Colors.grey)),
                                        const SizedBox(width: 5),
                                        Text_Widget(
                                            text: '13 AED',
                                            fontSize: font14,
                                            fontweight: wt600,
                                            color: Colors.black),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              // Expanded content
                              if (provider.isExpanded(index))
                                Column(
                                  children: [
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/user.png",
                                          scale: 4,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "Rahman Ali",
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    Divider(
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
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "Muhammed Irfan",
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.call_outlined,
                                          size: 18,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "7896755432",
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
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "Shadiya building - 101 A",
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
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: "109",
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/iconservice.png",
                                              scale: 4,
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: "5",
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/bed.png",
                                              scale: 4,
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: "306",
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT16,
                                    Container(
                                      height: height / 19,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: Colors.black, width: 0.5),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/export.png",
                                            scale: 3,
                                          ),
                                          SizedBox(
                                            width: 7,
                                          ),
                                          Text_Widget(
                                            text: "Agrement PDF",
                                            fontSize: 13,
                                            fontweight: wt500,
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              sizedBoxHT10,
                              // InkWell(
                              //   // onTap: () {
                              //   //   provider
                              //   //       .toggle(index); // Toggle the specific index
                              //   // },
                              //   child: Container(
                              //     margin: const EdgeInsets.only(top: 8),
                              //     padding: const EdgeInsets.all(4),
                              //     width: MediaQuery.of(context).size.width / 1.2,
                              //     alignment: Alignment.center,
                              //     decoration: BoxDecoration(
                              //       borderRadius: BorderRadius.circular(16),
                              //       color: whitebar,
                              //     ),
                              //     child: Text_Widget(
                              //       text: provider.isExpanded(index)
                              //           ? 'Show Less'
                              //           : 'Show More',
                              //       fontSize: font9,
                              //       color: Colors.black,
                              //       fontweight: wt500,
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ]),
      ),
    );
  }
}
