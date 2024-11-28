import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'dart:io' show Platform;
import 'Modules/SalesManager/views/Customers/views/Customer HomeScreen/homeScreen_Customers.dart';
import 'Modules/Store Manager/views/navBar_storeOparator/navBar_StoreManager.dart';
import 'Providers/MainProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: NavBarStoreManager(),
      ),
    );
  }
}

