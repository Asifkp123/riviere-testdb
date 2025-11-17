import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

class CustomCarousel extends StatefulWidget {
  const CustomCarousel({Key? key}) : super(key: key);

  @override
  State<CustomCarousel> createState() => _CustomCarouselState();
}

class _CustomCarouselState extends State<CustomCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final adminPro = Provider.of<CustomerProvider>(context, listen: false);

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    // if (adminPro.listBannersLoader) {
    //   return const SizedBox(
    //     height: 150,
    //     child: Center(child: CircularProgressIndicator()),
    //   );
    // }
    //
    // if (adminPro.bannersList.isEmpty) {
    //   return const SizedBox(
    //     height: 150,
    //     child: Center(child: Text("No banners available")),
    //   );
    // }

    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: height / 4.67,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),

          /// 🔥 Load banners from network
          items: adminPro.bannersList.map((banner) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.transparent,
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.memory(
                      banner.imageBytes,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 40),
                      // loadingBuilder: (context, child, loadingProgress) =>
                      //     loadingProgress == null
                      //         ? child
                      //         : const Center(
                      //             child: CircularProgressIndicator(),
                      //           ),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 10),

        /// 🔥 Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: adminPro.bannersList.asMap().entries.map((entry) {
            final bool isSelected = _currentIndex == entry.key;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isSelected ? 24.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                color:
                    isSelected ? const Color(0xFF2F3897) : Colors.grey.shade300,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
