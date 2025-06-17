
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

  class CountCard extends StatelessWidget {
  String title, value;
   CountCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: width/3,
      margin: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.lightBlue[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}


