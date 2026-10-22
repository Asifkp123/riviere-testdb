import 'dart:async';
import 'dart:io';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'Constants/myColors.dart';
import 'Modules/Driver/views/splashScreen/splashScreenForDriver.dart';
import 'Modules/Salesman/views/splashScreen/splashScreenForSalesMan.dart';
import 'Modules/Store Operator/views/splashScreen/splashScreenForStoreOperator.dart';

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
                  image: AssetImage('assets/splashScreenRiviera.webp'), fit: BoxFit.cover)),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(),
                      const SizedBox(),
                      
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
              );
            }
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


class UpdateNewLock extends StatefulWidget {
  final String text;
  final String button;
  final String ADDRESS;
  final String userType; // ✅ DRIVER, SALESMAN, SALES_EXECUTIVE
  final String currentVersion;

  const UpdateNewLock({
    Key? key,
    required this.text,
    required this.button,
    required this.ADDRESS,
    required this.userType,
    required this.currentVersion,
  }) : super(key: key);

  @override
  State<UpdateNewLock> createState() => _UpdateNewLockState();
}

class _UpdateNewLockState extends State<UpdateNewLock> {
  late StreamSubscription _versionSubscription;
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();
  @override
  void initState() {
    super.initState();
    _listenForVersionChanges();
  }

  void _listenForVersionChanges() {
    print("🔄 Listening for version changes...");

    _versionSubscription = mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null && mounted) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;
        String versionField = _getVersionField();
        List<String> allowedVersions = map[versionField].toString().split(',');

        print("📱 Current version: ${widget.currentVersion}");
        print("✅ Allowed versions: $allowedVersions");

        // ✅ Check if version is now unlocked
        if (allowedVersions.contains(widget.currentVersion)) {
          print("🎉 Version unlocked! Restarting app...");
          _unlockAndRestart();
        }
      }
    });
  }

  String _getVersionField() {
    String field;
    switch (widget.userType) {
      case 'DRIVER':
        field = Platform.isIOS ? 'DRIVER_VERSION_iOS' : 'DRIVER_VERSION';
        break;
      case 'SALESMAN':
        field = Platform.isIOS ? 'SALESMAN_VERSION_iOS' : 'SALESMAN_VERSION';
        break;
      case 'SALES_EXECUTIVE':
        field = Platform.isIOS ? 'SALES_EXECUTIVE_VERSION_iOS' : 'SALES_EXECUTIVE_VERSION';
        break;
      case 'STORE_OPERATOR':
        field = Platform.isIOS ? 'STORE_OPERATOR_VERSION' : 'STORE_OPERATOR_VERSION';
        break;
      default:
        field = Platform.isIOS ? 'DRIVER_VERSION_iOS' : 'DRIVER_VERSION';
    }
    return field;
  }

  void _unlockAndRestart() {
    if (!mounted) return;

    // ✅ Navigate back to splash based on user type
    Widget splashScreen;
    switch (widget.userType) {
      case 'DRIVER':
        splashScreen = SplashScreenForDriver();
        break;
      case 'SALESMAN':
        splashScreen = SplashScreenForSalesMan();
        break;
        case 'STORE_OPERATOR':
        splashScreen = SplashScreenForStoreOperator();
        break;
      default:
        splashScreen = SplashScreenForDriver();
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => splashScreen),
          (route) => false,
    );
  }

  @override
  void dispose() {
    _versionSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/splashScreenRiviera.webp'),
              fit: BoxFit.cover,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(),
                      const SizedBox(),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 15,
                            ),
                            child: Text(
                              widget.text,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: InkWell(
                              splashColor: Colors.white,
                              onTap: () {
                                launchURL(widget.ADDRESS);
                              },
                              child: Container(
                                height: 44,
                                width: 180,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [whitebar, whitebar, violet3F9D],
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Text(
                                  widget.button,
                                  style: GoogleFonts.poppins(
                                    textStyle: const TextStyle(
                                      color: violet3F9D,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }
          ),
        ),
      ),
    );
  }

  void launchURL(String _url) async {
    print(_url + "vjnfjnv");
    if (!await launch(_url)) throw 'Could not launch $_url';
  }
}