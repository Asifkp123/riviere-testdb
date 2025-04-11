import 'package:flutter/material.dart';

import '../../../Constants/myColors.dart';


class CallBackScreen extends StatefulWidget {
  final String customer;

  const CallBackScreen({required this.customer});

  @override
  _CallBackScreenState createState() => _CallBackScreenState();
}

class _CallBackScreenState extends State<CallBackScreen> {
  final List<String> _options = ['All', 'Rahman Ali', 'Zayd', 'Salah', 'Amina'];
  String _selectedOption = 'Rahman Ali';
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Call Back',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1a73e8),
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, size: 20),
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _options.length,
              itemBuilder: (context, index) {
                final option = _options[index];
                final isSelected = option == _selectedOption;
                return ListTile(
                  title: Text(option),
                  tileColor: isSelected ? Color(0xFFE6F3FF) : null,
                  onTap: () {
                    setState(() {
                      _selectedOption = option;
                      _controller.text = option;
                    });
                  },
                );
              },
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: _selectedOption,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  ),
                  onChanged: (value) {
                    setState(() {
                      // Add filtering logic here if needed
                    });
                  },
                ),
              ),
              SizedBox(width: 5),
              IconButton(
                icon: Icon(Icons.send, color: blue3F9D),
                onPressed: () {
                  // Handle send action (e.g., save or submit)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Sent: $_selectedOption')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}