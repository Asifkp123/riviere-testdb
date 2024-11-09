import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrderScreen_salesExecutive.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../navBar/bottumNavigation_Widget.dart';

class CreatePhoneOrderScreen_salesExecutive extends StatelessWidget {
  const CreatePhoneOrderScreen_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:
      Appbar_Widget(title: 'Create Phone Order',
        height: height/12.7,
          onBackPressed: (){
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => phoneOrdersScreen_salesExecutive(),
                ));
          },
          ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/searchScreenBg.png"),
              const SizedBox(
                height: 51,
              ),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "Search Mobile Number or Customer ID",
                          hintStyle: const TextStyle(color: grey5454),
                          filled: true,
                          fillColor: whiteFFFF,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 15.0, horizontal: 20.0),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14.0),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  FloatingActionButton(
                    onPressed: () {},
                    backgroundColor: blue3F9D,
                    shape: const CircleBorder(),
                    child: Icon(
                      Icons.search,
                      color: whiteFFFF,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 41,
              ),
              InkWell(
                onTap: () {},
                child: Column(
                  children: [
                    const Text_Widget(
                      text: "Advanced Search",
                      fontSize: 14,
                      fontweight: FontWeight.w500,
                      color: grey5454,
                    ),
                    Container(
                      height: 1,
                      width: 130,
                      color: grey5454,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
