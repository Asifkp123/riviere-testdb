import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/AppBarContent_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:provider/provider.dart';

import '../../../Customer Controller/CustomerApp Controller.dart';

class CustomerSupportSub extends StatelessWidget {
  const CustomerSupportSub({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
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
                'Customer Support',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        children: [
                          Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 57.5),
                                child: Container(
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Image.asset(
                                          "assets/blubg2.png",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text_Widget(
                                              text: " If you can't find the information you're\n looking for, our customer support team\n is here to help.",
                                              fontSize: font10,
                                              fontweight: wt400,
                                              color: whiteFFFF,
                                            ),
                                            sizedBoxHT15,
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: " Toll Free: ",
                                                    style: TextStyle(
                                                      fontSize: font14,          // Smaller size for label
                                                      fontWeight: wt500,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: "800 50005",
                                                    style: TextStyle(
                                                      fontSize: font14,          // Larger size for number
                                                      fontWeight: wt800,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT5, // Space before button
                                            SizedBox(
                                              height: height/24, // Fixed height for button
                                              width: width/2.5,
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 5),
                                                child: Consumer<CustomerProvider>(
                                                    builder: (context,custPro,_) {
                                                    return PrimaryButton_Widget(
                                                      text: 'Call Now',
                                                      textColor: Colors.black,
                                                      onPressed: () {
                                                        custPro.makeSupportPhoneCall('9048001001');
                                                      },
                                                      fontSize: 10,
                                                      backgroundColor: const Color(0xffFEE700),
                                                    );
                                                  }
                                                ),
                                              ),
                                            ),
                                            sizedBoxHT15,

                                          ],
                                        ),
                                      ),

                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 172,
                                  bottom: 25,
                                  child: Image.asset("assets/IslamicWoman.png",scale: 4.5,))
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(text: 'What problem are you experiencing?', fontSize: font14,fontweight: wt500,color: black1111,),
                            sizedBoxHT10,
                            _buildSupportOption(
                              'I want manage my order',
                              'View, cancel or return an order',
                            ),
                            _buildSupportOption(
                              'I want help with returns & refunds',
                              'View, cancel or return an order',
                            ),
                            _buildSupportOption(
                              'I Want help with other issues',
                              'View, cancel or return an order',
                            ),
                            _buildSupportOption(
                              'I want to contact the seller',
                              'View, cancel or return an order',
                            ),
                          ],
                        ),
                      ),

                      // Support Options List

                      sizedBoxHT80,
                      const Text(
                        'Thank you for choosing Riviere. We\'re here to ensure\n you have a seamless and enjoyable shopping\n experience.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }

  Widget _buildSupportOption(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: black1111,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            sizedBoxHT3,
            Text(
              subtitle,
              style: const TextStyle(
                color: grey9B9B,
                fontSize: 12,
              ),
            ),
            sizedBoxHT15,
            const Divider(height: 1,),
          ],
        ),
      ),
    );
  }

}
