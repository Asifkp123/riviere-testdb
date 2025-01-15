import 'package:flutter/material.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';

class RegionFilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  RegionFilterButton(
      {required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          // width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? blue8ED0 : Colors.white,
            border:
                Border.all(color: isSelected ? Colors.transparent : whiteFFFF),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: whiteEBEB,
                blurRadius: 6,
                spreadRadius: -0.25,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/location.png",
                  color: isSelected ? whiteFFFF : black1111,
                  height: 16,
                ),
                sizedBoxWT8,
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    color: isSelected ? Colors.white : grey5454,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
