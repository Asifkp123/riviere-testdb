import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/ActiveSalesman.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/vacationedSalesMan.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/widgets/driversTabbar.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../Customers/widgets/searchWidgetWithAutoComplete.dart';

class SalesmanHomeScreen_SalesManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
   SalesmanHomeScreen_SalesManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final admin = Provider.of<SalesManagerMainProvider>(context, listen: false);

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   admin.getAllStaffActive("Abu Dhabi","Salesman");
    //   admin.getActiveAndVacationCount();
    // });

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<SalesManagerMainProvider>(
        builder: (context1,admin,child) {
          return Consumer<MainProvider>(builder: (context4, value, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SalesMenTabBar(
                      categories: const ["Active", "Vacation"],
                      selectedCategory: value.selectedSalesMenCategory,
                      onCategorySelected: (category) {
                        value.setSalesMenCategory(category);
                        admin.clearSalesmanList(category);
                        _controller.clear();
                        FocusScope.of(context).unfocus();
                      },
                      onTabIndexChanged: (index) {
                        value.setPageIndex;
                      },
                    ),
                    sizedBoxHT10,
                    Consumer<SalesManagerMainProvider>(
                        builder: (context85, salesVal, child) {
                        return  SizedBox(
                          height:  50,
                          width: width,
                          child: TextField(
                            controller: _controller,
                            focusNode: _focusNode,
                            onChanged: (s) {
                              salesVal.searchSalesmanForSM(
                                s,
                                value.selectedSalesMenCategory,
                              );
                            },
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.only(bottom: 11),
                              filled: true,
                              fillColor: whiteFFFF,
                              hintText: 'Search Name,EMP ID',
                              hintStyle: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: font14,
                                  fontWeight: wt400,
                                  color: grey5454,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: black0000,
                              ),
                              suffixIcon: _controller.text.isNotEmpty
                                  ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed:() {
                                    _controller.clear();
                                    FocusScope.of(context).unfocus();
                                    salesVal.clearSalesmanList(value.selectedSalesMenCategory);
                                  }
                              )
                                  : null,
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: greyDEDEDE,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(
                                  (12),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color:greyDEDEDE,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(
                                  (12),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color:greyDEDEDE,
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    ),


                    sizedBoxHT10,
                    _getContentForSelectedCategory(value.selectedSalesMenCategory, context,addedById,addedByName,addedByPhone),
                  ],
                ),
              ),
            );
          });
        }
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context, String addedById,String addedByName,String addedByPhone) {
    switch (category) {
      case "Active":
        return ActiveSalesman(context,addedById,addedByName,addedByPhone,addedRegion);
      case "Vacation":
        return VacationedSalesman(context,addedById,addedByName,addedByPhone,addedRegion);
      default:
        return ActiveSalesman(context,addedById,addedByName,addedByPhone,addedRegion);
      // const Center(child: Text("No Data Available"));
    }
  }
}
