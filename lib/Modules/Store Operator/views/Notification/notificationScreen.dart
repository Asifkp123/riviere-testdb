import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class NotificationScreen_StoreOperator extends StatelessWidget {
  NotificationScreen_StoreOperator({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DbProviderForStoreOperator>(
      builder: (context1,value,child) {
        return Scaffold(
          backgroundColor: Colors.white,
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
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    sizedBoxHT5,
                    ListView.builder(
                      itemCount: value.notificationList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = value.notificationList[index];
                        return Container(
                          margin: EdgeInsets.only(bottom: 10),
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.10),
                                blurRadius: 8,
                                spreadRadius: 1,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                             item.title??' noTitle',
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
                                 item.message??"noMessage",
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
                                DateFormat('dd/MM/yyyy h:mm a').format(item.time!),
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
      }
    );
  }
}
