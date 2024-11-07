import 'package:flutter/material.dart';

class ExpandableContainer extends StatefulWidget {
  const ExpandableContainer({super.key});

  @override
  _ExpandableContainerState createState() => _ExpandableContainerState();
}

class _ExpandableContainerState extends State<ExpandableContainer> {
  // State to track if the container is expanded or collapsed
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body:
    SingleChildScrollView(
      child: Column(
        children: [
          // The container with an animated height
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Always visible content
                const Text(
                  'Building Name: Shadiya Building - 101 A',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Room Number: 306'),
                const SizedBox(height: 8),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '80 AED',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text('Cheque'),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('12-08-2024   12:40 PM'),
      
                // Expanded content - visible only if isExpanded is true
                if (isExpanded)
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      Text('Invoice ID: 042023001'),
                      SizedBox(height: 8),
                      Text('Company Name: RP Group Corporate Office'),
                      SizedBox(height: 8),
                      Text('Mobile Number: 055 748 3347'),
                      SizedBox(height: 8),
                      Text('Floor Number: 5'),
                      SizedBox(height: 8),
                      Text('Bottle Count: 20'),
                    ],
                  ),
              ],
            ),
          ),
      
          // "Show More" or "Show Less" button
          InkWell(
            onTap: () {
              setState(() {
                isExpanded = !isExpanded; // Toggle the expanded state
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              width: double.infinity,
              alignment: Alignment.center,
              color: isExpanded ? Colors.blue.withOpacity(0.1) : Colors.blue.withOpacity(0.1),
              child: Text(
                isExpanded ? 'Show Less' : 'Show More',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
      
    );
  }
}