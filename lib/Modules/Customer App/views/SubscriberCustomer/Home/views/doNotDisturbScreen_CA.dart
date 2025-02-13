import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';

class DoNotDisturbScreen extends StatelessWidget {
  const DoNotDisturbScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Do Not Disturb',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: Container(
                color: whiteFFFF,
                child:
                Consumer<MainProvider>(
                  builder: (context,value1,child) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                              width: width/2,
                              height: 250,
                              child: Image.asset('assets/gif/doNotdisturb.gif')),
                         SizedBox(
                           child: Column(
                             children: [
                               RichText(
                                 text: TextSpan(
                                   text: '1. ', // First part of the text
                                   style: GoogleFonts.poppins(textStyle:TextStyle(fontSize: font14, color: black0000), ) ,
                                   children: [
                                     TextSpan(
                                       text: "Don't Call the Bell: ", // Bold part
                                       style: GoogleFonts.poppins(textStyle:TextStyle(
                                         fontSize: font14,
                                         fontWeight: wt600, // Bold weight
                                         color: black0000, // Text color
                                       ), )
                                     ),
                                     TextSpan(
                                       text: '''To ensure a smooth and uninterrupted service kindly refrain from ringing the doorbell.''',
                                       style: GoogleFonts.poppins(textStyle: TextStyle(
                                         fontSize: font14,
                                         color: Colors.black,
                                       ),)
                                     ),
                                   ],
                                 ),
                                 textAlign: TextAlign.justify,
                               ),
                               sizedBoxHT13,
                               RichText(
                                 text: TextSpan(
                                   text: '2. ', // First part of the text
                                   style: GoogleFonts.poppins(textStyle: TextStyle(fontSize: font14, color: black0000)),
                                   children: [
                                     TextSpan(
                                       text: "Don't Touch the Door: ", // Bold part
                                       style: GoogleFonts.poppins(textStyle: TextStyle(
                                         fontSize: font14,
                                         fontWeight: wt600, // Bold weight
                                         color: black0000, // Text color
                                       )),
                                     ),
                                     TextSpan(
                                       text: "For safety and hygiene reasons, please avoid touching the door during deliveries.",
                                       style: GoogleFonts.poppins(textStyle: TextStyle(
                                         fontSize: font14,
                                         color: Colors.black,
                                       )),
                                     ),
                                   ],
                                 ),
                                 textAlign: TextAlign.justify,
                               )
                             ],
                           ),
                         ),
                          sizedBoxHT16,


                          SizedBox(
                            child: Column(
                              children: [
                                Transform.scale(
                                  scale: 1.3,
                                  child: Switch(
                                    value: value1.isDoNotDisturb,
                                    onChanged: (value) {
                                      value1.toggleDoNotDisturb(value);
                                    },
                                    activeColor: whiteFFFF,
                                    activeTrackColor: blue3F9D,
                                    inactiveTrackColor: Colors.grey,
                                    inactiveThumbColor:whiteFFFF,
                                  ),
                                ),
                                sizedBoxHT16,
                                Text_Widget(text:
                                value1.isDoNotDisturb
                                    ? 'Turn on the button to enable Do Not Disturb.'
                                    : 'Turn off the button to Do not Disturb.',
                                  fontSize: font14,
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                        ],
                      ),
                    );
                  }
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
