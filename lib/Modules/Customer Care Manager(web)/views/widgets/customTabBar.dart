import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_box_shadow/flutter_inset_box_shadow.dart';
import 'package:riviere/Constants/myColors.dart';

class CustomTabbar extends StatelessWidget {
  final TabController controller;
  const CustomTabbar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 600,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: whiteF4F4,
          ),
          const BoxShadow(
            offset: Offset(2, 2),
            blurRadius: 15,
            spreadRadius: 8,
            color: Color.fromARGB(80, 0, 0, 0),
            inset: true,
          ),
        ],
      ),
      child: TabBar(
        controller: controller,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorColor: Colors.transparent,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        labelPadding: EdgeInsets.symmetric(vertical: 5),
        labelStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: blue8ED0,
        ),
        tabs: const [
          Tab(
            text: 'Ticket Overview',
          ),
          Tab(
            text: 'Today\'s Agents Overview',
          ),
        ],
      ),
    );
  }
}
