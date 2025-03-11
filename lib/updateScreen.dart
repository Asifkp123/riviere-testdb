import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'Constants/myColors.dart';

class Update extends StatelessWidget {
  String text;
  String button;
  String ADDRESS;
  Update({Key? key,required this.text,required this.button,required this.ADDRESS}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mHeight=MediaQuery.of(context).size.height;
    final mWidth=MediaQuery.of(context).size.width;
    return  WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(

        backgroundColor: Colors.white,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
SizedBox(),
SizedBox(),

              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                    child: Text(text,  textAlign: TextAlign.center,style: const TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w500

                    ),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: InkWell(
                      splashColor: Colors.white,
                      onTap: (){
                        launchURL(ADDRESS);
                      },
                      child: Container(
                        height: 44,
                        width: 180,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          // color:bt20B793,
                            gradient: const LinearGradient(colors: [whitebar,whitebar,violet3F9D]),

                            borderRadius: BorderRadius.circular(30)
                        ),
                        child: Text(button,style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                                color: violet3F9D,
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),),
                      ),
                    ),
                  ),
                ],
              ),

              // Image.asset('assets/officelogo.png', scale: 5,),
            ],
          ),
        ),


      ),
    );

  }
  void launchURL(String _url) async {
    print(_url+"vjnfjnv");
    if (!await launch(_url)) throw 'Could not launch $_url';
  }
}