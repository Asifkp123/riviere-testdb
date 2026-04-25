import 'package:flutter/material.dart';

class PageDownLastListGuestApp extends StatelessWidget {
  const PageDownLastListGuestApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // List of image paths
    final List<String> imagePaths = [
      'assets/images/lastListImage1.png',
      'assets/images/lastListImage2.png',
      'assets/images/lastListImage3.png',
      'assets/images/lastListImage4.png',
    ];

    return SizedBox(
      height: 300,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imagePaths.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              margin: const EdgeInsets.symmetric(vertical: 10.0),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  // topLeft: Radius.circular(25),
                  // topRight: Radius.circular(25),
                ),
                child: Image.asset(
                  imagePaths[index],
                  height: 380,
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
