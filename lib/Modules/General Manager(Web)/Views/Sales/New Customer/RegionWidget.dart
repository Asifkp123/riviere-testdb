import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../Controllers/generalcontroller.dart';

Widget RegionSelectionForNewCustomerGM(String text, int index) {
  return Consumer<GeneralController>(
    builder: (context, controller, child) {
      bool isSelected = index == controller.selectedIndexForNewCustomer;

      return GestureDetector(
        onTap: () {
          controller.setSelectedIndexForCustomer(index);
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 34, vertical: 2),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFF008ED0) : Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icons/locationNew.png',
                scale: 1.60,
                color: isSelected ? Colors.white : Colors.grey,
              ),
              SizedBox(width: 10),
              Flexible(
                child: Text(
                  text,
                  softWrap: true,  // Allow text to wrap if necessary
                  overflow: TextOverflow.ellipsis,  // Truncate overflowed text with ellipsis
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: isSelected ? Colors.white : Color(0xff545454).withOpacity(1),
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
