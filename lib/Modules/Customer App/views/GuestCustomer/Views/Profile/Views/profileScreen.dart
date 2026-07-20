import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../widget/containerWidget.dart';
import '../../../../Login Screen/registrationScreen.dart';
import '../../GuestModule/CustomerSupport_GuestModule.dart';  // Make sure this widget exists

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(text: "Profile", fontSize: 18, fontweight: FontWeight.w500),
          centerTitle: true,
          backgroundColor:Colors.grey.withOpacity(0.10),
          leading: const Icon(Icons.arrow_back_ios, color: Colors.black,size: 18,),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              sizedBoxHT15,
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: whiteF5F5,
                  child: Image.asset("assets/icons/person.png", color: black1111),
                ),
              ),
              Text_Widget(
                text: "Guest",
                fontSize: 16,
                fontweight: FontWeight.w600,
                color: black1111,
              ),
              sizedBoxHT10,
              FittedBox(
                child: Container(
                  height: height / 11,
                  width: width,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: whiteF7F7),
                    boxShadow: const [
                      BoxShadow(
                        color: whiteF3F3,
                        offset: Offset(0, -1),
                        blurRadius: 16.6,
                      ),
                    ],
                  ),
                  child: ListTile(
                    title: Text_Widget(text: "Customer Support", fontSize: 14, fontweight: FontWeight.w500),
                    subtitle: Row(
                      children: [
                        Image.asset("assets/images/customer_support.png", scale: 4),
                        Text_Widget(
                          text: "Tap to any kind of customer support",
                          fontSize: 11,
                          fontweight: FontWeight.w300,
                          color: black1111,
                        ),
                      ],
                    ),
                    trailing: InkWell(
                      onTap: () {
                        callNext(CustomerSupportGuestModule(), context);
                      },
                        child: Icon(Icons.arrow_forward_ios,size: 18,)),
                  ),
                ),
              ),
              CustomListTile(
                leadingIcon: "assets/icons/privacy_policy.png",
                titleText: "Privacy Policy",
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  print("Privacy Policy tapped");
                },
              ),
              CustomListTile(
                leadingIcon: "assets/icons/term&condition.png",
                titleText: "Term and Conditions",
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  print("Term and Conditions tapped");
                },
              ),
              CustomListTile(
                leadingIcon: "assets/icons/contact_us.png",
                titleText: "Contact Us",
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  print("Contact Us tapped");
                },
              ),
              CustomListTile(
                leadingIcon: "assets/icons/about_us.png", // Asset image path
                titleText: "About us",
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  print("About us tapped");
                },
              ),
              CustomListTile(
                leadingIcon:"assets/icons/return&cancellation.png",
                titleText: "Return and Cancellation Policy",
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  print("Return and Cancellation Policy tapped");
                },
              ),


              // Spacer to push the text and button downwards
              const Spacer(),

              // RichText for the "Don't Waste Your Time" message
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Don't Waste Your Time\n",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                    TextSpan(
                      text: "It will be delivered right to your Door.",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 7,),

              // RoundedButton at the bottom
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<CustomerProvider>(
                    builder: (context,custPro,_) {
                    return RoundedBlueButton(
                      width: width / 2,
                      text: 'Login',

                      onPressed: () {
                        custPro.getAllRegions();
                        callNext(RegistrationscreenForCA(), context);
                      },
                    );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class CustomListTile extends StatelessWidget {
  final String leadingIcon; // Accept a string for the image asset or URL
  final String titleText;
  final IconData trailingIcon;
  final VoidCallback? onTap;

  const CustomListTile({
    Key? key,
    required this.leadingIcon,
    required this.titleText,
    required this.trailingIcon,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if the leadingIcon is a valid URL (assuming it starts with 'http')
    bool isUrl = leadingIcon.startsWith('http') || leadingIcon.startsWith('https');

    return SizedBox(
      height: 45,
      child: ListTile(
        leading: isUrl
            ? Image.network(leadingIcon, width: 24, height: 24,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(
                Icons.broken_image_outlined,
                color: Colors.grey,
                size: 32,
              ),
            );
          },
        ) // Load image from URL
            : Image.asset(leadingIcon, width: 24, height: 24), // Load image from assets
        title: Text_Widget(
          text: titleText,
          fontSize: 12,
          fontweight: FontWeight.w400,
          color: black1111,
        ),
        trailing: Icon(
          trailingIcon,
          size: 16,
          color: black1111,
        ),
        onTap: onTap, // Handles tapping functionality if provided
      ),
    );
  }
}

