import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddRoutesScreen extends StatelessWidget {
  String addedBy,from,routeId;
  AddRoutesScreen({super.key,required this.addedBy,required this.from,required this.routeId});


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context,listen: false);
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final _formKey = GlobalKey<FormState>();
    return Scaffold(
        body: Form(
          key: _formKey,
          child: Container(
                height: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
                ),
                child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 4), // changes position of shadow
                  ),
                ],
              ),
              child: Row(
                children: [
                  if (from == "edit" || sidebarProvider.showAddRoute || Navigator.canPop(context)) ...[
                    InkWell(
                      onTap: () {
                        if (sidebarProvider.showAddRoute) {
                          sidebarProvider.setShowAddRoute(false);
                        } else if (Navigator.canPop(context)) {
                          back(context);
                        }
                      },
                      child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Text_Widget(
                    text: from == "edit" ? "Edit route" : "Add Route",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
            sizedBoxHT15,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    'Select Region',
                    style: TextStyle(
                        fontSize: 14, fontWeight: wt400, color: grey9B9B),
                  ),
                ),
                SizedBox(height: 5,),
                Container(

                    decoration: BoxDecoration(
                      color: whiteF5F5,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    height: 50,
                    width: 600,
                    child: Consumer<AdminProvider>(
                      builder: (context, categoryProvider, child) {
                        return DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: categoryProvider
                                    .selectedRegionForAddRoute.isNotEmpty
                                ? categoryProvider.selectedRegionForAddRoute
                                : null,
                            hint: Padding(
                              padding: const EdgeInsets.fromLTRB(15.0,10,15,10),
                              child: Text("Select Region",style:   TextStyle(fontSize:14 ,fontWeight: wt400,color: Colors.black) ,
                              ),
                            ),
                            items:
                                categoryProvider.regionModelList.map((region) {
                              return DropdownMenuItem<String>(
                                value: region.regionName,
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(region.regionName,
                                      style: TextStyle(
                                          fontSize: 12,fontWeight: wt400, color: Colors.black)),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              categoryProvider
                                  .updateRegionForAddRoute(value??'');

                            },
                            icon: Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Icon(Icons.keyboard_arrow_down_outlined,
                                  color: Colors.black),
                            ),
                          ),
                        );
                      },
                    )),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    'Route Code',
                    style: TextStyle(
                        fontSize: 14, fontWeight: wt400, color: grey9B9B),
                  ),
                ),
                SizedBox(height: 5,),
                Container(
                  decoration: BoxDecoration(
                    color: whiteF5F5,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  height: 50,
                  width: 600,
                  child:    TextField(
                    controller: provider
                        .addNewRouteController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: whiteF5F5,
                      border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              14),
                          borderSide:
                          BorderSide.none),
                      hintText: 'Enter Route Name',
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: Text(
                    'Route Description',
                    style: TextStyle(
                        fontSize: 14, fontWeight: wt400, color: grey9B9B),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: whiteF5F5,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  height: 50,
                  width: 600,
                  child:    TextField(
                    controller: provider
                        .addNewRouteDescriptionController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: whiteF5F5,
                      border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              14),
                          borderSide:
                          BorderSide.none),
                      hintText: 'Enter Route Description',
                    ),
                  ),
                ),
                sizedBoxHT5,
              ],
            ),
            sizedBoxHT300,
            Consumer<AdminProvider>(
                builder: (context1, categoryProvider, child) {
                return Row(
                  children: [
                    Expanded(
                        child:
                            SecondaryButton_Widget(text: 'Clear', onPressed: () {
                              provider.clearRouteControllers();
                            })),
                    sizedBoxWT15,
                    if (from == "edit" ? provider.canEdit('routes') : provider.canAdd('routes'))
                      Expanded(
                        child: provider.isAddingRoute
                            ? const Center(child: SizedBox(
                          height: 24,
                            width:24,
                            child: CircularProgressIndicator(color: blueDBF3FF,)))
                            : PrimaryButton_Widget(text: from =="edit"?"Save":'Add', onPressed: provider.isAddingRoute?null:() async {
                          if(categoryProvider.addNewRouteController.text.trim().isEmpty){
                            ScaffoldMessenger.of(
                                context)
                                .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Please enter route name'),
                                  duration: Duration(
                                      seconds: 2),
                                  behavior:
                                  SnackBarBehavior
                                      .floating,
                                  backgroundColor:
                                  Colors.red,
                                ));
                          }else if(categoryProvider.selectedRegionForAddRoute.isEmpty){
                            ScaffoldMessenger.of(
                                context)
                                .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Please select a region'),
                                  duration: Duration(
                                      seconds: 2),
                                  behavior:
                                  SnackBarBehavior
                                      .floating,
                                  backgroundColor:
                                  Colors.red,
                                ));
                          }else{
                            if(from=="edit"){
                              await provider.updateRouteDetails(context,routeId);
                              if (context.mounted) {
                                ScaffoldMessenger.of(
                                    context)
                                    .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          'Route edited successfully!'),
                                      duration: Duration(
                                          seconds: 2),
                                      behavior:
                                      SnackBarBehavior
                                          .floating,
                                      backgroundColor:
                                      Colors.green,
                                    ));
                              }
                            }
                             else
                              {
                                bool success = await provider.addRoute(addedBy, context);
                                if (success) {
                                  sidebarProvider.setShowAddRoute(false);
                                }
                              }

                          }}),
                      )
                  ],
                );
              }
            )
          ],
                ),
              ),
        ));
  }
}
