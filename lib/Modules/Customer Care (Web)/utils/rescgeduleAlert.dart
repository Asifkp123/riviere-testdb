import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/fontWeights.dart';

class Reschedule_ShowDialog extends StatefulWidget {
  String docID, date;
  int index;
  Reschedule_ShowDialog({super.key, required this.docID, required this.date,required this.index});

  @override
  State<Reschedule_ShowDialog> createState() => _Reschedule_ShowDialogState();
}

class _Reschedule_ShowDialogState extends State<Reschedule_ShowDialog> {

  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  DateTime  parsedDate  = DateTime.now();
  bool _isLoading = false;
  @override
  void initState() {
    super.initState();
    // Parse the string date to DateTime and format it
    try {
       // parsedDate = DateFormat('dd-MM-yyyy').parse(widget.date);
       parsedDate = DateFormat('dd/MM/yy').parse(widget.date);
      _dateController.text = DateFormat('dd-MM-yyyy').format(parsedDate);
    } catch (e) {
      // Fallback to current date if parsing fails
      _dateController.text = DateFormat('dd-MM-yyyy').format(DateTime.now());
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        parsedDate = picked;
        _dateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<ActivityLogsProvider>(
      builder: (context, value1, child) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            width: width / 3,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text_Widget(
                  text: "Reschedule",
                  fontSize: 18,
                  fontweight: wt600,
                  color: black1111,
                ),
                const SizedBox(height: 20),

                // Delivery Date Field
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _dateController,
                        decoration: InputDecoration(
                          labelText: "Delivery Date",
                          labelStyle: const TextStyle(color: grey5454),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        ),
                        readOnly: true, // Prevent manual typing
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.calendar_today, color: grey5454),
                      onPressed: () => _selectDate(context),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Customer Message Field
                TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    labelText: "Reason for Reschedule",
                    labelStyle: const TextStyle(color: grey5454),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 20),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              Navigator.of(context).pop(); // Close the dialog
                            },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: _isLoading ? Colors.grey : blue3F9D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text_Widget(
                        text: "Close",
                        fontSize: 14,
                        fontweight: wt500,
                        color: _isLoading ? Colors.grey : blue3F9D,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () async {
                              setState(() {
                                _isLoading = true;
                              });
                              try {
                                await value1.rescheduleOrder(
                                  widget.docID,
                                  _dateController.text,
                                  _messageController.text,
                                  context,
                                  widget.index,
                                  parsedDate,
                                );
                              } catch (e) {
                                if (mounted) {
                                  setState(() {
                                    _isLoading = false;
                                  });
                                }
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue3F9D,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(whiteFFFF),
                              ),
                            )
                          : Text_Widget(
                              text: "Reschedule",
                              fontSize: 14,
                              fontweight: wt500,
                              color: whiteFFFF,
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
}













class Reschedule_ShowDialogForTableRechedule extends StatefulWidget {
  String docID, date;
  int index;
  Reschedule_ShowDialogForTableRechedule({super.key, required this.docID, required this.date,required this.index});

  @override
  State<Reschedule_ShowDialogForTableRechedule> createState() => _Reschedule_ShowDialogForTableRecheduleState();
}

class _Reschedule_ShowDialogForTableRecheduleState extends State<Reschedule_ShowDialogForTableRechedule> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Parse the string date to DateTime and format it
    try {
      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(widget.date);
      _dateController.text = DateFormat('dd-MM-yyyy').format(parsedDate);
    } catch (e) {
      // Fallback to current date if parsing fails
      _dateController.text = DateFormat('dd-MM-yyyy').format(DateTime.now());
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<ActivityLogsProvider>(
      builder: (context, value1, child) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            width: width / 3,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text_Widget(
                  text: "Reschedule",
                  fontSize: 18,
                  fontweight: wt600,
                  color: black1111,
                ),
                const SizedBox(height: 20),

                // Delivery Date Field
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _dateController,
                        decoration: InputDecoration(
                          labelText: "Delivery Date",
                          labelStyle: const TextStyle(color: grey5454),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        ),
                        readOnly: true, // Prevent manual typing
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.calendar_today, color: grey5454),
                      onPressed: () => _selectDate(context),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Customer Message Field
                TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    labelText: "Customer Message",
                    labelStyle: const TextStyle(color: grey5454),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 20),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              Navigator.of(context).pop(); // Close the dialog
                            },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: _isLoading ? Colors.grey : blue3F9D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text_Widget(
                        text: "Close",
                        fontSize: 14,
                        fontweight: wt500,
                        color: _isLoading ? Colors.grey : blue3F9D,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () async {
                              setState(() {
                                _isLoading = true;
                              });
                              try {
                                await value1.rescheduleOrderForTableRechedule(
                                  widget.docID,
                                  _dateController.text,
                                  _messageController.text,
                                  context,
                                  widget.index,
                                );
                              } catch (e) {
                                if (mounted) {
                                  setState(() {
                                    _isLoading = false;
                                  });
                                }
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue3F9D,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(whiteFFFF),
                              ),
                            )
                          : Text_Widget(
                              text: "Reschedule",
                              fontSize: 14,
                              fontweight: wt500,
                              color: whiteFFFF,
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
}




