import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

Widget LastList(List<String> image,List<String> lastListNames){
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final itemWidth = width * 0.4; // Each item takes 40% of screen width
      return Container(
        height: width * 0.6,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.all(width * 0.02),
          itemBuilder: (context, index) {
            return Container(
              width: width*0.5,
              margin: EdgeInsets.only(right: width * 0.02),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.02),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Image
                  Container(
                    height: width * 0.37,
                    margin: EdgeInsets.symmetric(
                      vertical: width * 0.02,
                      horizontal: width * 0.02,
                    ),
                    child: Image.asset(
                      image[index],scale: 4,
                      // fit: BoxFit.contain,
                    ),
                  ),

                  // Product Details
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lastListNames[index],
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.04,
                            fontWeight: wt400
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: width * 0.01),
                        Row(
                          children: [
                            Text(
                              '365',
                              style: TextStyle(
                                fontSize: width * 0.039,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: width * 0.02),
                            Text(
                              '400',
                              style: TextStyle(
                                fontSize: width * 0.039,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            SizedBox(width: width * 0.02),
                            Text(
                              "8.75 % off",
                              style: TextStyle(
                                fontSize: width * 0.039,
                                color: Color(0xffD64700).withOpacity(1),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
          itemCount: 3,
        ),
      );
    },
  );
}