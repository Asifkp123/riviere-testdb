import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/advancedCreatePhoneOrderScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CreatePhoneOrderScreen extends StatelessWidget {
  CreatePhoneOrderScreen({super.key});

  final List<String> customerTypes = [
    'Residence Customer',
    'Corporate Customer',
    'Shop',
    'Watchman'
  ];
  final int index = 0; // or any default value you want to use

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(
                context,
              );
            },
            icon: const Icon(Icons.keyboard_arrow_left)),
        title: const Text_Widget(
          text: 'Create Phone Order',
          fontSize: 15,
          fontweight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/searchScreenBg.png"),
                const SizedBox(
                  height: 51,
                ),
                SizedBox(
                  height: 45,
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 45,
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
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PhoneOrderScreen2(
                                    customerType: customerTypes[index]),
                              ));
                        },
                        backgroundColor: blue3F9D,
                        shape: const CircleBorder(),
                        child: Icon(
                          Icons.search,
                          color: whiteFFFF,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 41,
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AdvancedCreatePhoneOrderScreen(),
                        ));
                  },
                  child: Container(
                    width: 200,
                    child: Column(
                      children: [
                         Text(
                          "Advanced Search",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF545454),
                            fontFamily: 'Poppins',
                          ),
                           maxLines: 1,
                        ),

                        Container(
                          height: 1,
                          color: grey5454,
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
