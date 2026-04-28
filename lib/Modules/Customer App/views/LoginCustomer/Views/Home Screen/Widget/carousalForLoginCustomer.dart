import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CustomCarouselLoginCustomer extends StatefulWidget {
  const CustomCarouselLoginCustomer({Key? key}) : super(key: key);

  @override
  State<CustomCarouselLoginCustomer> createState() => _CustomCarouselLoginCustomerState();
}

class _CustomCarouselLoginCustomerState extends State<CustomCarouselLoginCustomer> {
  int _currentIndex = 0;
  final List<String> images = [
    'assets/bottle For Carousal.png',
    'assets/bottle For Carousal.png',
    'assets/bottle For Carousal.png',
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: height/4.67,
            viewportFraction: 1.0,
            // autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: images.map((image) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      // color: const Color(0xFFE6F4F7),
                      color: Colors.transparent
                  ),
                  child: Image.asset(image, fit: BoxFit.fill),
                );
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        // Updated carousel indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: images.asMap().entries.map((entry) {
            final bool isSelected = _currentIndex == entry.key;
            return Container(
              width: isSelected ? 24.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                color: isSelected
                    ? const Color(0xFF2F3897)
                    : Colors.grey.shade300,
              ),
              // duration: const Duration(milliseconds: 300), // Smooth transition
              // curve: Curves.easeInOut,
            );
          }).toList(),
        ),
      ],
    );
  }
}
