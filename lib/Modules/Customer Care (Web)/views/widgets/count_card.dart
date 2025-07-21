
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

  class CountCard extends StatelessWidget {
  String title, value;
   CountCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      width: width/4,
      // height: height / 12.5,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      // padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.lightBlue[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        // child: Column(
        child: Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 15, color: Colors.black54,fontWeight: FontWeight.w400),
            ),
            const SizedBox(width: 25),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700,color: blue3F9D),
            ),
          ],
        ),
      ),
    );
  }
}

  class CountCard2 extends StatelessWidget {
  String title, value;
   CountCard2({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      width: width/6,
      // height: height / 12.5,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      // padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.lightBlue[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        // child: Column(
        child: Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 15, color: Colors.black54,fontWeight: FontWeight.w400),
            ),
            const SizedBox(width: 25),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700,color: blue3F9D),
            ),
          ],
        ),
      ),
    );
  }
}


