import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/PhoneOrderScreen2_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/advancedCreatePhoneOrderScreen_Driver.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/advancedCreatePhoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreatePhoneOrderScreen_Driver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CreatePhoneOrderScreen_Driver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
            onPressed: () async{
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? driverRouteId = prefs.getString('driverrouteId') ?? '';
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NavBarScreen_Driver(userPhone: addedByPhone,
                      userId: addedById,userName: addedByName, userRouteNumber: '', userRegionId: '', userRegion: '', userDesignation: '', userRouteId: driverRouteId,),
                  ));
            },
            icon: const Icon(Icons.keyboard_arrow_left)),
        title: const Text_Widget(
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
              Image.asset(
                "assets/icons/SearchObject.png",
                scale: 4,
              ),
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
                            hintStyle:
                                const TextStyle(color: grey5454, fontSize: 12),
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
                              builder: (context) => PhoneOrderScreen2_Driver(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,),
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
                            AdvancedCreatePhoneOrderScreen_Driver(),
                      ));
                },
                child: Container(
                  width: width / 3,
                  child: const Text(
                    "Advanced Search",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: grey5454,
                      fontFamily: 'Poppins',
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
