import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class NotificationscreenServiceTech extends StatefulWidget {
  final String serviceTechid;
  final String userRouteNumber;
  /// Region display name (optional UI).
  final String userRegion;
  /// Firestore region id — must match [NOTIFICATION_REGION_ID].
  final String userRegionId;

  const NotificationscreenServiceTech({
    super.key,
    required this.serviceTechid,
    required this.userRouteNumber,
    required this.userRegion,
    required this.userRegionId,
  });

  @override
  State<NotificationscreenServiceTech> createState() =>
      _NotificationscreenServiceTechState();
}

class _NotificationscreenServiceTechState
    extends State<NotificationscreenServiceTech> {
  static String _formatDate(Timestamp timestamp) {
    final date = timestamp.toDate();
    return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
  }

  Future<void> _reloadAndMarkViewed() async {
    final pro =
        Provider.of<Servicerequestcontrollers>(context, listen: false);
    pro.listenToNotifications(widget.serviceTechid, widget.userRegionId);
    await Future.delayed(const Duration(milliseconds: 320));
    if (!mounted) return;
    await pro.markAllViewed(widget.serviceTechid);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _reloadAndMarkViewed());
  }

  @override
  Widget build(BuildContext context) {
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              sizedBoxHT5,
              Consumer<Servicerequestcontrollers>(
                  builder: (context, provider, child) {
                return provider.notificationslist.isNotEmpty
                    ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.notificationslist.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = provider.notificationslist[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      Colors.black.withOpacity(0.10),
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
                                  item.title,
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                                sizedBoxHT5,
                                Text(
                                  item.description,
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    fontWeight: wt400,
                                    color: black5454,
                                  ),
                                ),
                                sizedBoxHT5,
                                Text(
                                  _formatDate(item.addedDate),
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
                    : const Center(child: Text("No notifications found"));
              })
            ],
          ),
        ),
      ),
    );
  }
}
