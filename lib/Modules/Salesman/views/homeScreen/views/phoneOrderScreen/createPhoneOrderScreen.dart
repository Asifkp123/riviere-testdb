import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CreatePhoneOrderScreen extends StatelessWidget {
  const CreatePhoneOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.keyboard_arrow_left)),
        title: Text_Widget(
          text: 'Create Phone Order',
          fontSize: 15,
          fontweight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/searchScreenBg.png"),
              SizedBox(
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
                          hintStyle: TextStyle(color: grey5454
                              // Adjust color to match the design in your image
                              ),
                          filled: true,
                          fillColor:
                              whiteFFFF, // Adjust the color to match the background
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 15.0, horizontal: 20.0),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                                14.0), // Adjust border radius
                            borderSide:
                                BorderSide.none, // Removes the border line
                          ),
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT10,
                  FloatingActionButton(
                    onPressed: () {},
                    child: Icon(
                      Icons.search,
                      color: whiteFFFF,
                    ),
                    backgroundColor: blue3F9D,
                    shape: CircleBorder(),
                  ),
                ],
              ),
              SizedBox(
                height: 41,
              ),
              InkWell(onTap: (){},
                child: Column(
                  children: [
                    Text_Widget(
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
