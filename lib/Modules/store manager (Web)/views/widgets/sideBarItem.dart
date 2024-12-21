import 'package:flutter/material.dart';

class SidebarItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 300,
        padding: EdgeInsets.symmetric(vertical: 5),
        margin: EdgeInsets.symmetric(
            vertical: 10,), // Add spacing between items
        decoration: BoxDecoration(
          color: selected
              ? Color(0xFF2C4BA6)
              : Colors.transparent, // Background color
          // borderRadius: selected
          //     ? BorderRadius.only(
          //         topRight: Radius.circular(30),
          //         bottomRight: Radius.circular(30))
          //     : BorderRadius.zero,
        ),
        child: ListTile(
          leading: Image.asset(
            icon, scale: 3.5,
            color: selected ? Colors.white : Colors.black87, // Icon color
          ),
          title: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: selected ? Colors.white : Colors.black87, // Text color
              fontWeight: selected ? FontWeight.w500 : FontWeight.w500,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
