import 'package:flutter/material.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/navigation_row_widget.dart';

// Example usage of NavigationRowWidget

class ExamplePage extends StatelessWidget {
  final String selectedPage;
  
  const ExamplePage({super.key, required this.selectedPage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Example 1: Default blue background with Rivière brand (wrap in Container for background)
          Container(
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFF122CB1),
              image: DecorationImage(
                image: AssetImage("assets/web/waterImageAppBar.png"),
                fit: BoxFit.fill,
              ),
            ),
            child: NavigationRowWidget(
              backgroundColor: Colors.transparent,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white70,
              textColor: Colors.white,
              brandName: "Rivière",
              selectedPage: selectedPage,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
          ),
          
          // Your page content here
          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: Center(
                child: Text(
                  'Selected Page: $selectedPage',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Example 2: Custom colors and styling
class CustomNavigationPage extends StatelessWidget {
  final String selectedPage;
  
  const CustomNavigationPage({super.key, required this.selectedPage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavigationRowWidget(
            backgroundColor: Colors.purple,
            selectedItemColor: Colors.yellow,
            unselectedItemColor: Colors.white,
            textColor: Colors.white,
            brandName: "Custom App",
            selectedPage: selectedPage,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            brandSpacing: 50,
          ),
          
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: Center(
                child: Text(
                  'Custom Navigation - Selected: $selectedPage',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Example 3: Minimal navigation without brand
class MinimalNavigationPage extends StatelessWidget {
  final String selectedPage;
  
  const MinimalNavigationPage({super.key, required this.selectedPage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavigationRowWidget(
            backgroundColor: Colors.grey[800]!,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey[400]!,
            textColor: Colors.white,
            brandName: null, // No brand name
            selectedPage: selectedPage,
          ),
          
          Expanded(
            child: Container(
              color: Colors.white,
              child: Center(
                child: Text(
                  'Minimal Navigation - Selected: $selectedPage',
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
