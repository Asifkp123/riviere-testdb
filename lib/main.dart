import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'Modules/Customer Care Manager(web)/views/location_shifted_screen.dart';
import 'Modules/Customer Care Manager(web)/views/Customers_on_vacation.dart';
import 'Modules/Customer Care Manager(web)/views/Other_calls.dart';
import 'Modules/Customer Care Manager(web)/views/Pending tasks/pending_task_homeScreen.dart';
import 'Modules/Customer Care Manager(web)/views/PhoneOrdersforCustomerCareManager.dart';
import 'Modules/Customer Care Manager(web)/views/newCustomers.dart';
import 'Modules/Customer Care Manager(web)/views/split_account_screen.dart';
import 'Modules/Customer Care Manager(web)/views/tickets_raised_screen.dart';
import 'Providers/MainProvider.dart';
import 'Modules/Customer Care Manager(web)/views/activities_custom_tab_web.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MainProvider(),),
        ChangeNotifierProvider(create: (context) => StoreManagerProvider(),),


      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home:CustomTabsWithSpaces()
      ),
    );
  }
}
