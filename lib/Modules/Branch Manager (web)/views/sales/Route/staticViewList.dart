import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import 'Widgets/normalList Widgets.dart';
import 'Widgets/staticListWidget.dart';
Widget staticList(BuildContext context, List<List<String>> allRows, List<String> allDays) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.width;
  double responsiveWidth = width * 0.7;

  return  Column(
    children: [
      Padding(
        padding:  EdgeInsets.symmetric(horizontal: 17,vertical: 12),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: CupertinoColors.inactiveGray.withOpacity(0.34)
              )
          ),
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 12,vertical: 6),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  sizedBoxHT15,
                  Row(
                    children: [
                      Text("Routes",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: font15,
                        ),
                      ),
                      SizedBox(width: responsiveWidth),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                        decoration: BoxDecoration(
                            color: blue3F9D, borderRadius: BorderRadius.circular(30)),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.add_circle_outline_outlined,
                              color: whiteFFFF,
                              size: 16,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: 'Create Route',
                              fontSize: 14,
                              fontweight: wt500,
                              color: whiteFFFF,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT15,
                  buildDataTable(allDays, allRows.cast<List<String>>(),context),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  );
}