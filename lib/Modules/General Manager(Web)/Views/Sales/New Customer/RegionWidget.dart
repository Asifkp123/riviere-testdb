import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/generalcontroller.dart';

Widget RegionSelectionForNewCustomerGM(String text, int index) {
  return Consumer<GeneralProvider>(
    builder: (context, controller, child) {
      bool isSelected = index == controller.selectedIndexForNewCustomer;

      return GestureDetector(
        onTap: () {
          controller.setSelectedIndexForCustomer(index);
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFF008ED0) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 3,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/web/icons/locationNew.png',
                scale: 1.6,
                color: isSelected ? Colors.white : Colors.grey,
              ),
              SizedBox(width: 8), // Reduced space between icon and text
              Flexible(
                child: Text(
                  text,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize:
                        14, // Slightly smaller font size for responsiveness
                    fontWeight: FontWeight.w400,
                    color: isSelected
                        ? Colors.white
                        : Color(0xff545454).withOpacity(1),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
