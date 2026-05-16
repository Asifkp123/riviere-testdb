

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/specialOrderRequest.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog2.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';
import 'package:riviere/Widgets/petBottlesWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../controllers/salesManager/salesManagerMainProvider.dart';




class NotificationScreen_SalesManager extends StatefulWidget {
  const NotificationScreen_SalesManager({super.key});

  @override
  State<NotificationScreen_SalesManager> createState() =>
      _NotificationScreen_SalesManagerState();
}

class _NotificationScreen_SalesManagerState
    extends State<NotificationScreen_SalesManager> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<SalesManagerMainProvider>().fetchNotificationsForSalesManager();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManagerMainProvider>(
        builder: (context1, value, child) {
          return Scaffold(
            backgroundColor:whiteFFFF,
            appBar: Appbar_Widget(
              title: "Notification",
              fontSize: 16,
              fontWeight: wt500,
              onBackPressed: () {
                Navigator.pop(context);
              },
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      sizedBoxHT5,
                      value.salesNotifications.isEmpty
                          ? const Center(child: Text("No Notification"))
                          : ListView.builder(
                        itemCount: value.salesNotifications.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = value.salesNotifications[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.10),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  item.title ?? ' noTitle',
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                                sizedBoxHT5,
                                Padding(
                                  padding: const EdgeInsets.only(right: 23),
                                  child: Text(
                                    item.message ?? "noMessage",
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: wt400,
                                      color: black5454,
                                      // letterSpacing: 1.4
                                    ),
                                  ),
                                ),
                                sizedBoxHT5,
                                Text(
                                  DateFormat('dd/MM/yyyy h:mm a')
                                      .format(item.time!),
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: wt400,
                                    color: grey8585,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
