import 'package:flutter/material.dart';

void showEstimateTimeDialog(BuildContext context) {
  var selectedTimeSlot = ValueNotifier<String>(""); // To hold the selected time slot

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Text(
                "Add Estimate Time",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),

              // Label
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Delivery Time",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(height: 10),

              // Time Slot Choices
              ValueListenableBuilder<String>(
                valueListenable: selectedTimeSlot,
                builder: (context, value, child) {
                  return Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: [
                      ChoiceChip(
                        label: Text("08:00 AM - 11:00 AM"),
                        selected: value == "08:00 AM - 11:00 AM",
                        onSelected: (isSelected) {
                          selectedTimeSlot.value = "08:00 AM - 11:00 AM";
                        },
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          color: value == "08:00 AM - 11:00 AM" ? Colors.white : Colors.black,
                        ),
                      ),
                      ChoiceChip(
                        label: Text("11:00 AM - 01:00 PM"),
                        selected: value == "11:00 AM - 01:00 PM",
                        onSelected: (isSelected) {
                          selectedTimeSlot.value = "11:00 AM - 01:00 PM";
                        },
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          color: value == "11:00 AM - 01:00 PM" ? Colors.white : Colors.black,
                        ),
                      ),
                      ChoiceChip(
                        label: Text("01:00 PM - 03:00 PM"),
                        selected: value == "01:00 PM - 03:00 PM",
                        onSelected: (isSelected) {
                          selectedTimeSlot.value = "01:00 PM - 03:00 PM";
                        },
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          color: value == "01:00 PM - 03:00 PM" ? Colors.white : Colors.black,
                        ),
                      ),
                      ChoiceChip(
                        label: Text("03:00 PM - 06:00 PM"),
                        selected: value == "03:00 PM - 06:00 PM",
                        onSelected: (isSelected) {
                          selectedTimeSlot.value = "03:00 PM - 06:00 PM";
                        },
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          color: value == "03:00 PM - 06:00 PM" ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Cancel Button
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close dialog
                    },
                    child: Text("Cancel", style: TextStyle(color: Colors.blue)),
                  ),

                  // Update Button
                  ElevatedButton(
                    onPressed: () {
                      // Perform update action with the selected time slot
                      print("Selected Time Slot: ${selectedTimeSlot.value}");
                      Navigator.pop(context); // Close dialog
                    },
                    child: Text("Update"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: Size(100, 40),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
