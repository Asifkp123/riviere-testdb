import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class ReferandearnCustomer extends StatelessWidget {
  const ReferandearnCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        title: Text_Widget(text: "Best Offers", fontSize: 18,fontweight: FontWeight.w500),
        centerTitle: true,
        backgroundColor: const Color(0xFFF9F9F9),
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        elevation: 0,
      ),
    );
  }
}
