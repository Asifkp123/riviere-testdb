import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/my_functions.dart';
import '../../../../../LoginCustomer/Views/LoginCustomerController/LogInController.dart';


class OrderNowDialogSubApp extends StatelessWidget {
  const OrderNowDialogSubApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Consumer<LoginProvider>(builder: (context1, value, child) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Dialog(
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          child: Container(
            width: double.infinity,
            // width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4, // Adjusted blur radius for smaller shadow
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Choose Day to Deliver',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // First row of day options
                Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: _buildDayButton('Sunday', false,context)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildDayButton('Monday', false,context)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildDayButton('Tuesday', false,context)),
                  ],
                ),
                const SizedBox(height: 12),
                // Second row of day options
                Row(
                  children: [
                    Expanded(child: _buildDayButton('Wednesday', false,context)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildDayButton('Thursday', true,context)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildDayButton('Friday', false,context)),
                  ],
                ),
                const SizedBox(height: 20),
                // Info text
                Text(
                  '   Friday is already your Weekly Delivery Date. You can '
                      '         \n               add more Bottles to your Subscription.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                // Text field
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4, // Adjusted blur radius for smaller shadow
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: 'Type here',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white, // White background
                          borderRadius:
                          BorderRadius.circular(22), // Rounded corners
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withOpacity(0.1), // Subtle black shadow
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.poppins(
                              color: Color(0xFF2C3F9D),
                              fontSize: 12,
                              fontWeight:
                              FontWeight.w600, // Use FontWeight.w600 directly
                            ),
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF2C3F9D),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            back(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF2C3F9D),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 4,
                            ),
                          ),
                          child: Text(
                            'Submit',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: wt600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildDayButton(String day, bool isSelected,BuildContext context) {
    return Consumer<LoginProvider>(builder: (context1, value2, child) {
      bool isSelected = value2.selectedDaySubApp == day;
      double width = MediaQuery.of(context).size.width;
      return InkWell(
        onTap: () {
          value2.selectDaySubApp(day);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF008ED0) : Colors.grey[200],
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Subtle black shadow
                blurRadius: 4, // Adjusted blur radius for smaller shadow
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: InkWell(
              onTap: () {
                value2.selectDaySubApp(day);
              },
              child: Text(
                day,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: width/34.25,
                  color: isSelected ? Colors.white : Colors.grey,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
