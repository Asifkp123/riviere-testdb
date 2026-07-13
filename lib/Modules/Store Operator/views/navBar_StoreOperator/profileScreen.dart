import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class ProfileScreenForStoreOperator extends StatelessWidget {
  String userId, userPhone, userName, userImage;
  ProfileScreenForStoreOperator({
    Key? key,
    required this.userId,
    required this.userPhone,
    required this.userName,
    required this.userImage,
  }) : super(key: key);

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
                    CircleAvatar(
                      radius: 41,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                        backgroundImage: userImage.isNotEmpty
                            ? MemoryImage(base64Decode(userImage))
                            : const AssetImage('assets/person.png') as ImageProvider,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Consumer<AuthProviderForStoreOperator>(
                      builder: (context, authPro, child) {
                        String nameToShow = authPro.operatorFirstName.isNotEmpty
                            ? authPro.operatorFirstName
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
                    Consumer<AuthProviderForStoreOperator>(
                        builder: (context23, authPro, child) {
                      return Text(
                        // 'Emp ID:${authPro.}',
                        'Emp ID: $userId',
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 150,
                child: Consumer<AuthProviderForStoreOperator>(
                    builder: (context15, authProSe, child) {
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
                }),
              ),
              const SizedBox(height: 20),
              Consumer<AuthProviderForStoreOperator>(
                  builder: (context12, value2, child) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    "App version 1234567",
                    // "App version ${value2.currentVersion}",
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        height: 2,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87),
                  ),
                );
              }),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
