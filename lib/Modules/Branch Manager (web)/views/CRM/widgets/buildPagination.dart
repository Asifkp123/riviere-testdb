import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import '../../../../../Constants/myColors.dart';

Widget buildPagination() {
  return Container(
    decoration: const BoxDecoration(
      color: whiteFFFF,
      boxShadow: [
        BoxShadow(
          color: Color(0x1F000000),
          offset: Offset(0, -1),
          blurRadius: 16.6,
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {},
          color: Colors.grey,
        ),
        for (int i = 1; i <= 5; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: TextButton(
              onPressed: () {},
              child: Text(
                '$i',
                style: TextStyle(
                  color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                ),
              ),
            ),
          ),
        const Text('...', style: TextStyle(color: Colors.grey)),
        TextButton(
          onPressed: () {},
          child: const Text('35', style: TextStyle(color: Colors.grey)),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {},
          color: Colors.grey,
        ),
      ],
    ),
  );
}
