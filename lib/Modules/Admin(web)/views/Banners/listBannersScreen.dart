import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'addBannerScreen.dart';
import 'package:provider/provider.dart';

class BannersScreen extends StatelessWidget {
  BannersScreen({super.key});

  List<String> offerList = [
    'assets/web/adminImages/offercard1.png',
    'assets/web/adminImages/offercard2.png',
    'assets/web/adminImages/offercard3.png',
    'assets/web/adminImages/offercard4.png',
    'assets/web/adminImages/offercard5.png',
    'assets/web/adminImages/offercard6.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Text_Widget(
                  text: "Banners",
                  fontSize: 22,
                  fontweight: wt500,
                ),
                const Spacer(),
                Consumer<AdminProvider>(
                  builder: (context, adPro, _) {
                    return PrimaryButton_Widget(
                      text: 'Add Banner',
                      fontSize: 19,
                      fontweight: wt500,
                      onPressed: () {
                        adPro.selectedProductImage = null;
                        callNext(const AddBannerScreen(), context);
                      },
                      height: 50,
                    );
                  },
                ),
              ],
            ),
          ),

          sizedBoxHT15,

          Expanded(
            child: Consumer<AdminProvider>(
              builder: (context1, adminPro, _) {
                if (adminPro.listBannersLoader) {
                  return const Center(
                    child: CircularProgressIndicator(color: blue3F9D),
                  );
                }

                if (adminPro.bannersList.isEmpty) {
                  return const Center(child: Text("No banner found"));
                }

                return GridView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: adminPro.bannersList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1,
                    mainAxisExtent: 170,
                  ),
                  itemBuilder: (context, index) {
                    final banner = adminPro.bannersList[index];

                    return Column(
                      children: [
                        Container(
                          height:130,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.memory(
                              banner.imageBytes,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        InkWell(
                          onTap: () {
                            showDeleteBannerDialog(context, banner.id);
                          },
                          child: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                            size: 24,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

void showDeleteBannerDialog(BuildContext context, String docId) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Center(
          child: Text(
            "Delete Banner",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            const Text(
              "Are you sure you want to delete this banner?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton_Widget(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Consumer<AdminProvider>(
                  builder: (context2, adminPro, _) {
                    return Expanded(
                      child: PrimaryButton_Widget(
                        text: "Delete",
                        backgroundColor: Colors.red,
                        onPressed: () async {
                          await adminPro.deleteBanner(context, docId);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                )
              ],
            ),
          ],
        ),
      );
    },
  );
}
