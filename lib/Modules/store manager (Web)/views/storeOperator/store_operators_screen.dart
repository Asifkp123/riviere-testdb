import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dbProviderForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StoreOperatorsScreen extends StatelessWidget {
  const StoreOperatorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardProvider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    final dbProvider = Provider.of<DBProviderForStoreManager>(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DBProviderForStoreManager>(context, listen: false).getAllStoreOperators();
    });

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: whiteFFFF,
                border: Border.all(color: greyEBEB)),
            child: Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Align(
                    alignment: Alignment.topLeft,
                    child: SearchBar_Widget(
                      controller: dbProvider.searchController,
                      label: "Search Name, EMP ID",
                      textColor: grey9B9B,
                      iconColor: grey5454,
                      length: 524,
                      onChanged: (query) =>
                          dbProvider.searchStoreOperators(query),
                    )),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Store Operators',
                      fontSize: font14,
                      fontweight: FontWeight.w500,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                // Row(
                //   children: [
                //     const CircleAvatar(
                //       radius: 8,
                //       backgroundColor: blueF3FF,
                //     ),
                //     const SizedBox(
                //       width: 2,
                //     ),
                //     Text_Widget(
                //       text: 'Total',
                //       fontSize: font12,
                //       fontweight: FontWeight.w500,
                //       color: grey5454,
                //     ),
                //     const SizedBox(
                //       width: 10,
                //     ),
                //     const CircleAvatar(
                //       radius: 8,
                //       backgroundColor: greenC759,
                //     ),
                //     const SizedBox(
                //       width: 2,
                //     ),
                //     Text_Widget(
                //       text: 'Closed',
                //       fontSize: font12,
                //       fontweight: FontWeight.w500,
                //       color: grey5454,
                //     ),
                //     const SizedBox(
                //       width: 10,
                //     ),
                //     const CircleAvatar(
                //       radius: 8,
                //       backgroundColor: orange9500,
                //     ),
                //     const SizedBox(
                //       width: 2,
                //     ),
                //     Text_Widget(
                //       text: 'Pending',
                //       fontSize: font12,
                //       fontweight: FontWeight.w500,
                //       color: grey5454,
                //     ),
                //   ],
                // ),
                const SizedBox(
                  height: 20,
                ),
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dbProvider.searchController.text.isEmpty
                      ? dbProvider.storeOperators.length
                      : dbProvider.filteredOperators.length,
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      mainAxisExtent: 150),
                  itemBuilder: (context, index) {
                    final operator = dbProvider.searchController.text.isEmpty
                        ? dbProvider.storeOperators[index]
                        : dbProvider.filteredOperators[index];
                    return _buildOperatorCard(operator);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOperatorCard(StaffDetailsClass operator) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: greyEBEB),
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // _buildProfileImage(operator.staffImage),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: operator.staffName,
                    fontSize: font14,
                    fontweight: FontWeight.w500,
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'EMP ID ',
                          style: TextStyle(
                            fontSize: font10,
                            fontWeight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ),
                        TextSpan(
                          text: operator.staffEmployeeId,
                          style: TextStyle(
                            fontSize: font12,
                            fontWeight: FontWeight.w600,
                            color: blue8ED0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text_Widget(
                    text: operator.staffPhoneNumber,
                    fontSize: font10,
                    fontweight: FontWeight.w400,
                    color: grey5454,
                  ),
                  const SizedBox(height: 4),
                  Text_Widget(
                    text: 'EID ${operator.staffEmiratesId}',
                    fontSize: font10,
                    fontweight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Container(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                //   decoration: BoxDecoration(
                //     shape: BoxShape.circle,
                //     border: Border.all(color: blue3F9D),
                //   ),
                //   child: const Icon(
                //     Icons.edit,
                //     color: blue3F9D,
                //     size: 17,
                //   ),
                // ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    // Container(
                    //   padding: const EdgeInsets.symmetric(
                    //       horizontal: 5, vertical: 5),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(5),
                    //     color: blueF3FF,
                    //   ),
                    //   child: const Text_Widget(
                    //     text: '20',
                    //     fontSize: 14,
                    //   ),
                    // ),
                    const SizedBox(width: 5),
                    // Container(
                    //   padding: const EdgeInsets.symmetric(
                    //       horizontal: 6, vertical: 5),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(5),
                    //     color: greenC759,
                    //   ),
                    //   child: const Text_Widget(
                    //     text: '18',
                    //     fontSize: 14,
                    //     color: whiteFFFF,
                    //   ),
                    // ),
                    const SizedBox(width: 5),
                    // Container(
                    //   padding: const EdgeInsets.symmetric(
                    //       horizontal: 8, vertical: 5),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(5),
                    //     color: orange9500,
                    //   ),
                    //   child: const Text_Widget(
                    //     text: '2',
                    //     fontSize: 14,
                    //     color: whiteFFFF,
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage(StaffDetailsClass staff) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: const Color(0xff26008ED0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: staff.staffImage != null && staff.staffImage!.isNotEmpty
            ? Image.network(
          staff.staffImage!, // The URL string from Firebase
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              "assets/images/personimg.png",
              fit: BoxFit.cover,
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
        )
            : Image.asset(
          "assets/images/personimg.png",
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
