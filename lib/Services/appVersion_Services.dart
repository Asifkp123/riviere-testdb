// version_service.dart
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:io';
import '../updateScreen.dart';


class VersionService with ChangeNotifier {zz
  final DatabaseReference mRoot = FirebaseDatabase.instance.ref();

  String? appVersion;
  String currentVersion = '';
  String buildNumber = '';

  Future<void> getAppVersion() async {
    PackageInfo value = await PackageInfo.fromPlatform();
    currentVersion = value.version;
    buildNumber = value.buildNumber;
    appVersion = buildNumber;
    notifyListeners();
  }

  void lockApp(String moduleName) {
    mRoot.child("0").onValue.listen((event) {
      if (event.snapshot.value != null) {
        Map<dynamic, dynamic> map = event.snapshot.value as Map;

        // Define platform-specific version key per module
        final key = !Platform.isIOS
            ? '${moduleName.toUpperCase()}_VERSION'
            : 'iOSVersion'; // fallback for iOS, customize if needed

        List<String> versions =
            map[key]?.toString().split(',') ?? [];

        if (!versions.contains(appVersion)) {
          String address = map[!Platform.isIOS ? 'ADDRESS' : 'ADDRESS_iOS'];
          String button = map['BUTTON'];
          String text = map['TEXT'];

          runApp(MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Update(
              ADDRESS: address,
              button: button,
              text: text,
            ),
          ));
        }
      }
    });
  }
}
