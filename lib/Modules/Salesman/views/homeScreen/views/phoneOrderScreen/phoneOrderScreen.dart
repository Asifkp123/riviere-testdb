// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/categorySection.dart';
// import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/modeSection.dart';
// import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
// import 'package:riviere/Widgets/containerWidgets/container_Widget.dart';
// import 'package:riviere/Widgets/containerWidgets/homeContainer_Widget.dart';
// import 'package:riviere/Widgets/searchBar_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class PhoneOrderScreen extends StatelessWidget {
//   const PhoneOrderScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       appBar: AppBar(
//         backgroundColor: whiteFFFF,
//         leading: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: Icon(Icons.keyboard_arrow_left)),
//         title: Text_Widget(
//           text: "Phone Orders",
//           fontSize: 14,
//           fontweight: FontWeight.w600,
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 14),
//         child: Column(
//           children: [
//             Categorysection(),
//             sizedBoxHT10,
//             SearchBar_Widget(),
//             Expanded(
//               child: ListView.separated(
//                   itemBuilder: (context, index) => PendingOrderDetailCard(),
//                   separatorBuilder: (context, index) => sizedBoxHT10,
//                   itemCount: 3),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/createPhoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

// Import your CustomTabBar

class PhoneOrderScreen extends StatefulWidget {
  const PhoneOrderScreen({super.key});

  @override
  _PhoneOrderScreenState createState() => _PhoneOrderScreenState();
}

class _PhoneOrderScreenState extends State<PhoneOrderScreen> {
  String selectedCategory = "Pending"; // Store the selected category

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category; // Update selected category
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => CreatePhoneOrderScreen(),
              ));
        },
        child: Icon(
          Icons.add,
          color: whiteFFFF,
        ),
        backgroundColor: blue3F9D,
        shape: CircleBorder(),
      ),
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: Text(
          "Phone Orders",
          style: TextStyle(
              color: Colors.black, fontSize: 15, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            CustomTabBar(onCategorySelected: onCategorySelected),
            sizedBoxHT10,
            SearchBar_Widget(), // Use the CustomTabBar widget
            sizedBoxHT10,
            Expanded(
              child: Center(
                child: getContentForSelectedCategory(
                    selectedCategory), // Display content based on selected category
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersTab(); // Replace with your actual widget for Pending orders
      case "Completed":
        return CompletedOrdersList(); // Replace with your actual widget for Completed orders
      case "Cancelled":
        return CancelledOrdersTab(); // Replace with your actual widget for Cancelled orders
      default:
        return Center(child: Text("No Orders Available")); // Fallback content
    }
  }
}
