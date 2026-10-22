import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../GuestCustomer/Views/GuestModule/widgets/chatbtWidget.dart';
class chatWithUSub extends StatelessWidget {
  const chatWithUSub({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController messageController = TextEditingController();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: whiteFFFF,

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
                  'Chat with Us',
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
                  child: Column(
                    children: [
                      // Image.asset('assets/gif/chatWithUS.gif',scale: 3,),
                      Image.asset('assets/gif/chatWithUS-ezgif.com-gif-to-webp-converter.webp',scale: 3,),

                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 35),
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

                      // ChatInputBar(controller: , onSend: () {  },),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: ChatInputBar(
          controller: messageController,
          onSend: () {
            if (messageController.text.isNotEmpty) {
              // Handle your send message logic here
              print('Sending: ${messageController.text}');
              messageController.clear();
            }
          },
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
