import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class SidebarItemForAdmin extends StatelessWidget {
  final String unselectedicon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool showNewTag;

  SidebarItemForAdmin({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.unselectedicon,
    this.showNewTag = false,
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
          borderRadius: selected
              ? BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10))
              : BorderRadius.zero,
        ),
        child: ListTile(
          leading: Image.asset(
            unselectedicon,
            color: selected ? whiteFFFF : Colors.black87,
            scale: 3,  width: 32, // adjust as needed
            height: 32,
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    color: selected ? Colors.white : Colors.black87, // Text color
                    fontWeight: selected ? FontWeight.w500 : FontWeight.w500,
                  ),
                ),
              ),
              if (showNewTag) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : const Color(0xffFF3B30),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'NEW',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: selected ? const Color(0xFF2C4BA6) : Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}

class IconSidebarItemForAdmin extends StatelessWidget {
  final String unselectedicon;

  final bool selected;
  final VoidCallback onTap;
  final bool showNewTag;

  IconSidebarItemForAdmin({
    required this.selected,
    required this.onTap,
    required this.unselectedicon,
    this.showNewTag = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 73,
        padding: EdgeInsets.symmetric(vertical: 5),
        //margin: EdgeInsets.symmetric(vertical: 10,), // Add spacing between items
        decoration: BoxDecoration(
          color: selected
              ? Color(0xFF2C4BA6)
              : Colors.transparent, // Background color
          borderRadius: selected
              ? BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10))
              : BorderRadius.zero,
        ),
        child: ListTile(
          leading: Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(
                unselectedicon,
                color: selected ? whiteFFFF : Colors.black87,
                scale: 3,
              ),
              if (showNewTag)
                Positioned(
                  top: -2,
                  right: -4,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xffFF3B30),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}

class ReportSidebarItemForAdmin extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  ReportSidebarItemForAdmin({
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
        //margin: EdgeInsets.symmetric(vertical: 10,), // Add spacing between items
        decoration: BoxDecoration(
          color: selected ? blueF3FF : Colors.transparent, // Background color
          borderRadius: selected
              ? BorderRadius.only(
                  topRight: Radius.circular(0), bottomRight: Radius.circular(0))
              : BorderRadius.zero,
        ),
        child: ListTile(
          title: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'Poppins',
              color: Colors.black87, // Text color
              fontWeight: selected ? FontWeight.w500 : FontWeight.w500,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
