import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../controller/authProviderForSE.dart';

class ProfileScreenForSalesExecutive extends StatelessWidget {
  String userId,userPhone,userName;
   ProfileScreenForSalesExecutive({Key? key,required this.userId,required this.userPhone,required this.userName,}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Profile',
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.lightBlue[50],
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage('assets/person.png'),
                            fit: BoxFit.fill),
                        color: blueF3FF,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Consumer<AuthProviderForSE>(
                      builder: (context, authPro, child) {
                        String nameToShow = authPro.seFirstName.isNotEmpty
                            ? authPro.seFirstName
                            : userName;
                        return Text(
                          nameToShow,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        );
                      },
                    ),
                     Text(
                      userPhone,
                      style: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                     Consumer<AuthProviderForSE>(
                       builder: (context23,authPro,child) {
                         return Text(
                          'Emp ID:${authPro.staffEmployeeId}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                                           );
                       }
                     ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 150,
                child: Consumer<AuthProviderForSE>(
                  builder: (context15,authProSe,child) {
                    return ElevatedButton(
                      onPressed: () {
                        authProSe.logOutAlert(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: const BorderSide(color: Colors.red),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }
                ),
              ),
              const SizedBox(height: 20),
              Consumer<AuthProviderForSE>(
                  builder: (context12,value2,child) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        "App version ${value2.currentVersion}",
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            height: 2,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87
                        ),
                      ),
                    );
                  }
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
