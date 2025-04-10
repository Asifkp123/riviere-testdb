import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class Information_Screen extends StatelessWidget {
   Information_Screen({super.key});
List<String>images=[
  "assets/saleExecutive/list1.png",
  "assets/saleExecutive/list2.png",
  "assets/saleExecutive/list3.png",
  "assets/saleExecutive/list4.png",

];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Information',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Align(
              //   alignment: Alignment.centerLeft,
              //   child: Text_Widget(
              //     text: 'Offers',
              //     fontSize: font13,
              //     fontweight: wt600,
              //   ),
              // ),
              // ListView.builder(
              //  shrinkWrap: true,
              //     physics: const NeverScrollableScrollPhysics(),
              //     itemCount: images.length,
              //     itemBuilder: (context56, index) {
              //       return Container(
              //         width: width / 1.1,
              //         height: height / 5.5,
              //         margin: const EdgeInsets.symmetric(vertical: 8),
              //         decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(15),
              //             image:  DecorationImage(
              //               image:  AssetImage(images[index]),
              //               fit: BoxFit.fill,
              //             )),
              //       );
              //     }),
              sizedBoxHT10,
              Consumer<SalesManProvider>(
                builder: (context32,salesmanPro,child) {
                  return ListView.builder(
                    itemCount: salesmanPro.informationListForSaleMan.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context58, index) {
                      final item = salesmanPro.informationListForSaleMan[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.10),
                              blurRadius: 8,
                              spreadRadius: 1,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: wt500,
                                color: Colors.black,
                              ),
                            ),
                            sizedBoxHT5,
                            Padding(
                              padding: const EdgeInsets.only(right: 23),
                              child: Text(
                                item.description,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: wt400,
                                  color: black5454,
                                ),
                              ),
                            ),
                            sizedBoxHT5,
                            Text(
                              DateFormat('dd/MM/yyyy h:mm a').format(item.addedDate),
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: wt400,
                                color: grey8585,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              )
            ],
          ),
        ),
      ),
    );
  }
}
