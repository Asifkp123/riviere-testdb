import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/call_loggs.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/home_page.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/views/agentOverViewScreenTwo.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'Modules/Customer Care (Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import 'Modules/Customer Care Manager(web)/views/Customers_on_vacation.dart';
import 'Modules/Customer Care Manager(web)/views/Other_calls.dart';
import 'Modules/Customer Care Manager(web)/views/Pending tasks/pending_task_homeScreen.dart';
import 'Modules/Customer Care Manager(web)/views/PhoneOrdersforCustomerCareManager.dart';
import 'Modules/Customer Care Manager(web)/views/newCustomers.dart';
import 'Modules/Customer Care Manager(web)/widgets/customTabsWithSpacesForAssignedtoCallCenter.dart';
import 'Providers/MainProvider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => HomeScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => PaginationScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CallLoggs(),
      ),
    );
  }
}
