import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../sale_executive_screen_info.dart';

class CustomtabbarForSalesenquiries extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int EnquiriesCount;
  final int SalesCount;
  final int Follow_UpCount;
  const CustomtabbarForSalesenquiries(
      {super.key,
        required this.onCategorySelected,
        required this.EnquiriesCount,
        required this.SalesCount,
        required this.Follow_UpCount});

  @override
  State<CustomtabbarForSalesenquiries> createState() => _CustomtabbarForSalesenquiriesState();
}

class _CustomtabbarForSalesenquiriesState extends State<CustomtabbarForSalesenquiries> {
  String selectedCategory = "Enquiries";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,value,child) {
        return Container(
          height: 45,
          decoration: BoxDecoration(
            border: Border.all(color: whiteE6E6),
            borderRadius: BorderRadius.circular(10.91),
            color: whiteFFFF,
          ),
          width: double.infinity,
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _buildTab(
                    title: "Enquiries",
                    count: widget.EnquiriesCount,
                    isSelected: selectedCategory == "Enquiries",
                    onTap: () => selectCategory("Enquiries"),
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: _buildTab(
                    title: "Sales",
                    count: widget.SalesCount,
                    isSelected: selectedCategory == "Sales",
                    onTap:() {
                      selectCategory("Sales");

                    }
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: _buildTab(
                    title: "Follow-Up",
                    count: widget.Follow_UpCount,
                    isSelected: selectedCategory == "Follow-Up",
                    onTap: () => selectCategory("Follow-Up"),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildTab({
    required String title,
    required int count,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        // padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 27,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: isSelected ? blue3F9D : greyF3F3,
        ),
        child: Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: title,
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: isSelected ? Colors.white : Colors.black,
              ),
              if (isSelected && count > 0) ...[
                sizedBoxWT10,
                Container(
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(29, 255, 255, 255),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: count.toString(),
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}



// bar foe salesExecutive.......

class CustomTabbarForSalesExecutiveEnquiries extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int EnquiriesCount;
  final int SalesCount;
  final String staffId;
  final int followUpCount;
  final String staffRegion;
  const CustomTabbarForSalesExecutiveEnquiries(
      {super.key,
        required this.onCategorySelected,
        required this.EnquiriesCount,
        required this.SalesCount,
        required this.staffId,
        required this.followUpCount,
        required this.staffRegion});

  @override
  State<CustomTabbarForSalesExecutiveEnquiries> createState() => _CustomTabbarForSalesExecutiveEnquiriesState();
}

class _CustomTabbarForSalesExecutiveEnquiriesState extends State<CustomTabbarForSalesExecutiveEnquiries> {
  String selectedCategory = "Enquiries";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SalesManagerMainProvider>(context, listen: false)
          .countAllTabsData(widget.staffId);
    });
  }

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
    DateTime? selectedDate = provider.selectedDateIfAny;
    bool isDateFilterActive = provider.isDateFilterActive;

    return Consumer<SalesManagerMainProvider>(
      builder: (context1, value, child) {
        return Container(
          height: 45,
          decoration: BoxDecoration(
            border: Border.all(color: whiteE6E6),
            borderRadius: BorderRadius.circular(10.91),
            color: whiteFFFF,
          ),
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _buildTab(
                    context,
                    title: "Enquiries",
                    count: widget.EnquiriesCount,
                    isSelected: selectedCategory == "Enquiries",

                    onTap: () {
                      value.resetAllCounts();
                      selectCategory("Enquiries");
                      print("eddsddffff");
                      value.getSalesExecutiveEnquiry(
                        widget.staffId,
                        "SAVED",
                        widget.staffRegion,
                        filterByDate: isDateFilterActive,
                        filterDate: selectedDate,
                      );
                      value.clearSelectedDate();
                    },
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: _buildTab(
                    context,
                    title: "Sales",
                    count: widget.SalesCount,
                    isSelected: selectedCategory == "Sales",
                    onTap: () {
                      value.resetAllCounts();
                      selectCategory("Sales");
                      value.getSalesExecutiveEnquiry(
                        widget.staffId,
                        "SALE",
                        widget.staffRegion,
                        filterByDate: isDateFilterActive,
                      );
                      value.clearSelectedDate();
                    },
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: _buildTab(
                    context,
                    title: "Follow-Up",
                    count: widget.followUpCount,
                    isSelected: selectedCategory == "Follow-Up",
                    onTap: () {
                      value.resetAllCounts();
                      selectCategory("Follow-Up");
                      value.getSalesExecutiveEnquiry(
                        widget.staffId,
                        "FOLLOW_UP",
                        widget.staffRegion,
                        filterByDate: isDateFilterActive,
                        filterDate: selectedDate,
                      );
                      value.clearSelectedDate();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTab(
      BuildContext context, {
        required String title,
        required int count,
        required bool isSelected,
        required VoidCallback onTap,
      }) {
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: true);
    final displayCount = title == "Enquiries"
        ? provider.enquiriesCount
        : title == "Sales"
        ? provider.salesCount
        : provider.followUpCount;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 27,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: isSelected ? blue3F9D : greyF3F3,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: title,
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: isSelected ? Colors.white : Colors.black,
              ),
              if (isSelected && !provider.isLoading && displayCount > 0) ...[
                sizedBoxWT10,
                Container(
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(29, 255, 255, 255),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: displayCount.toString(),
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
class CustomTabBarForCustomerEnquiries extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int enquiriesCount;
  final int salesCount;
  final int followUpCount;
  final String staffId;
  final bool isExecutive;
  final String regionId;

  const CustomTabBarForCustomerEnquiries({
    super.key,
    required this.onCategorySelected,
    required this.enquiriesCount,
    required this.salesCount,
    required this.followUpCount,
    required this.staffId,
    required this.isExecutive,
    required this.regionId,
  });

  @override
  State<CustomTabBarForCustomerEnquiries> createState() =>
      _CustomTabBarForCustomerEnquiriesState();
}

class _CustomTabBarForCustomerEnquiriesState
    extends State<CustomTabBarForCustomerEnquiries> {
  String _selectedCategory = "Enquiries";

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    print(_selectedCategory);
    return Container(
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE6E6E6)),
        borderRadius: BorderRadius.circular(10.91),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildTab(
              title: "Enquiries",
              count: widget.enquiriesCount,
              isSelected: _selectedCategory == "Enquiries",
              onTap: () {
                _selectCategory("Enquiries");
                Provider.of<SalesManagerMainProvider>(context, listen: false)
                    .getCustomers(
                  widget.staffId,
                  widget.isExecutive,
                  widget.regionId,
                  'SAVED',
                );
              },
            ),
            const SizedBox(width: 10),
            _buildTab(
              title: "Sales",
              count: widget.salesCount,
              isSelected: _selectedCategory == "Sales",
              onTap: () {
                _selectCategory("Sales");
                Provider.of<SalesManagerMainProvider>(context, listen: false)
                    .getCustomers(
                  widget.staffId,
                  widget.isExecutive,
                  widget.regionId,
                  'SALE',
                );
              },
            ),
            const SizedBox(width: 10),
            _buildTab(
              title: "Follow-Up",
              count: widget.followUpCount,
              isSelected: _selectedCategory == "Follow-Up",
              onTap: () {
                _selectCategory("Follow-Up");
                Provider.of<SalesManagerMainProvider>(context, listen: false)
                    .getCustomers(
                  widget.staffId,
                  widget.isExecutive,
                  widget.regionId,
                  'FOLLOW_UP',
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab({
    required String title,
    required int count,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 27,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: isSelected ? const Color(0xFF3F9DD4) : const Color(
                0xFFF3F3F3),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
                if (isSelected && count > 0) ...[
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        count.toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}