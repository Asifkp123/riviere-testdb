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
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DoNotDisturbScreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
   DoNotDisturbScreen({super.key,required this.customerData,});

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
                                Consumer<ServiceAgreementProviderForSalesMan>(
                                    builder: (context23,serviceProvider,child) {
                                    return Transform.scale(
                                      scale: 1.3,
                                      child:Switch(
                                        value: serviceProvider.isDNDEnabled,
                                        // value: customerData.enableDndStatus!,
                                        onChanged: (val) async {
                                          final prefs = await SharedPreferences.getInstance();
                                          String customerId =  prefs.getString('customerId')??"";
                                          String customerName =  prefs.getString('customerName')??"";

                                          // If the switch is about to turn ON the DND flag
                                          if (val) {
                                            final confirmed = await showDialog<bool>(
                                              context: context,
                                              barrierDismissible: false,
                                              builder: (_) => AlertDialog(
                                                title:  Text('Enable DND?',style:GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                        fontSize: font14,
                                                        fontWeight: wt500,
                                                        color: Colors.black)),),
                                                content: Text(
                                                  'Are you sure you want to enable DND?',style:GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                        fontSize: font14,
                                                        fontWeight: wt400,
                                                        color: Colors.black)),),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.pop(_, false),
                                                    child:  Text('Cancel',style:GoogleFonts.poppins(
                                                        textStyle: TextStyle(
                                                            fontSize: font15,
                                                            fontWeight: wt400,
                                                            color: Colors.blue))),
                                                  ),
                                                  TextButton(
                                                    onPressed: () => Navigator.pop(_, true),
                                                    child:  Text('Confirm',style:GoogleFonts.poppins(
                                                        textStyle: TextStyle(
                                                            fontSize: font15,
                                                            fontWeight: wt400,
                                                            color: Colors.red))),
                                                  ),
                                                ],
                                              ),
                                            );
                                            if (confirmed != true) return;
                                          }

                                          SalesManProvider salesManPro= Provider.of<SalesManProvider>(context,listen: false);
                                          await serviceProvider.toggleDND(val, customerId,customerData,context);

                                          // finish(context);
                                          // finish(context);

                                        },
                                        activeColor: Colors.red,
                                      ),
                                    );
                                  }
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
