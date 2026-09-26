import 'package:flutter/material.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/NotificationsScreen/NotificationsScreen.dart';

class SidebarItem extends StatelessWidget {
  final String selectedicon;
  final String unselectedicon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double? iconSize;
  bool showTrailsIcon ;

  SidebarItem({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.selectedicon,
    required this.unselectedicon,
     this. iconSize,
     this. showTrailsIcon=false
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 250,
        padding: EdgeInsets.symmetric(vertical: 5),
        //margin: EdgeInsets.symmetric(vertical: 10,), // Add spacing between items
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
      trailing:showTrailsIcon? NotificationBadgeStoreManager():SizedBox(),
    leading: iconSize != null
    ? Image.asset(
    selected ? selectedicon : unselectedicon,
    height: iconSize,
    width: iconSize, 
    )
        : Image.asset(
    selected ? selectedicon : unselectedicon,
    scale: 3.5, // fallback scale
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
