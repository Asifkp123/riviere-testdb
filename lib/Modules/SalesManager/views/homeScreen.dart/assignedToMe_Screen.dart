import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../Customers/widgets/CustomCustomersTabBar.dart';
import 'assignToRoute_Screen.dart';

class AssignedToMeScreen extends StatelessWidget {
  const AssignedToMeScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Assigned To Me",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child:  Consumer<MainProvider>(
              builder: (context,value,_) {
                String selectedCategoryForAssignedToMe = value.selectedRouteCategoryForAssignedToMe;
              return Column(
                children: [

                  CustomCustomerTabBar(
                        categories: const ["Pending", "Assigned"],
                        selectedCategory: selectedCategoryForAssignedToMe,
                        onCategorySelected: (category) {
                          value.setRouteForAssignedToMeCategory(category);
                        },
                        onTabIndexChanged: (index) {
                          value.setPageIndex;
                        },),
                  
                  SizedBox(height: 16,),
                  _getContentForSelectedCategoryForSalesManagerRouter(selectedCategoryForAssignedToMe,context),

                ],
              );
            }
          ),
        ));
  }
}

Widget pending(BuildContext context){
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Consumer<ServiceAgreementController>(
        builder: (context, provider, child) {
        return ListView.separated(
            separatorBuilder: (BuildContext context,int index){
              return SizedBox(height: 10,);
            },
            itemCount: 5,
            itemBuilder: (BuildContext context,int index){
              return InkWell(
                onTap: (){
                  provider.toggle(index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: index==0||index==1?width/2.8:width/2.5,
                        padding:EdgeInsets.symmetric(horizontal:9,vertical: 4),
                        decoration: BoxDecoration(
                            color: blueDBF3,
                            borderRadius: BorderRadius.circular(18)
                        ),
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            index==0? Icon(Icons.person_outlined,color: blue2C3F,size: 20,):
                            index==1?Icon(Icons.call_outlined,color: blue2C3F,size: 18,):
                            Icon(Icons.call_outlined,color: blue2C3F,size: 18,),
                            index==0?Text("New Enquiry",
                                style: GoogleFonts.inter(
                                  color: blue2C3F,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                )
                            ):
                            index==1?Text("Phone Order",
                                style: GoogleFonts.inter(
                                  color: blue2C3F,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                )
                            ):
                            Text("Shift Customer",
                                style: GoogleFonts.inter(
                                  color: blue2C3F,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                )
                            ),
                          ],
                        ),
                      ),                        SizedBox(height: 5,),

                      Row(mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: width/10,
                            child: Column(mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset("assets/images/globeSearch.png",scale: 2.9,),
                                SizedBox(height: 7,),
                                Image.asset("assets/images/location.png",scale: 2.9,),
                                SizedBox(height: 7,),
                                Image.asset("assets/images/road.png",scale: 3,),
                                SizedBox(height: 7,),
                                Image.asset("assets/images/streetBoard.png",scale: 3,),
                                SizedBox(height: 7,),
                                Image.asset("assets/images/buildings.png",scale: 3,color: black0000,),
                                SizedBox(height: 7,),
                              ],
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Dubai",
                                  style: GoogleFonts.poppins(
                                    color: black0000,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  )
                              ),
                              SizedBox(height: 7,),
                              Text("12.401370, 75.716531",
                                  style: GoogleFonts.poppins(
                                    color: blue008E,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  )
                              ),
                              SizedBox(height: 7,),
                              Text("Main Road name",
                                  style: GoogleFonts.poppins(
                                    color: black0000,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  )
                              ),
                              SizedBox(height: 7,),
                              Text("Street name",
                                  style: GoogleFonts.poppins(
                                    color: black0000,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  )
                              ),
                              SizedBox(height: 7,),
                              Text("Shadiya Buliding - 101 A",
                                  style: GoogleFonts.poppins(
                                    color: black0000,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  )
                              ),

                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 7,),
                      if (provider.isExpanded(index))
                        Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Row(
                                  children: [
                                    Image.asset("assets/images/buildings.png",scale: 4,color: black0000,),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "80",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/iconservice.png",
                                      scale: 4,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "5",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/bed.png",
                                      scale: 4,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "306",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/waterbottle.png",
                                      scale: 4.7,color: black1111,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "2",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/user 2.png",
                                  scale: 3,
                                  color: grey5454,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "Muhammed Irfan",
                                  fontSize: font12,
                                  color: grey5454,
                                )
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Icon(
                                  Icons.call_outlined,
                                  size: 18,
                                  color: grey5454,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "7896755432",
                                  fontSize: font12,
                                  color: grey5454,
                                )
                              ],
                            ),
                          ],
                        ),

                      // SizedBox(height: 9,),
                      //
                      // Container(
                      //   width: width,
                      //   padding: EdgeInsets.symmetric(vertical: 10),
                      //   decoration: BoxDecoration(
                      //       color: greyEBEB,
                      //       borderRadius: BorderRadius.circular(18)
                      //   ),
                      //   child: Center(
                      //     child: Text("show More Details",
                      //         style: GoogleFonts.poppins(
                      //           color: black1111,
                      //           fontWeight: FontWeight.w500,
                      //           fontSize: 10,
                      //         )),
                      //   ),
                      // ),
                      SizedBox(height: 16,),
                      InkWell(
                        onTap: (){
                          callNext(AssignToRouteScreen(), context);
                        },
                        child: Container(
                          width: width,
                          padding: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                              color: blue008E,
                              borderRadius: BorderRadius.circular(18)
                          ),
                          child: Center(
                            child: Row(mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/images/assignIcon.png",scale: 3.5,),
                                SizedBox(width: 5,),
                                Text("Assign to Route",
                                    style: GoogleFonts.poppins(
                                      color: whiteFFFF,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    )),
                              ],
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              );
            });
      }
    ),
  );
}

Widget Assigned(BuildContext context){
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Expanded(
    child: Consumer<ServiceAgreementController>(
        builder: (context, provider, child) {
          return ListView.separated(
              separatorBuilder: (BuildContext context,int index){
                return SizedBox(height: 10,);
              },
              itemCount: 5,
              itemBuilder: (BuildContext context,int index){
                return InkWell(
                  onTap: (){
                    provider.toggle(index);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: index==0||index==1?width/2.8:width/2.5,
                          padding:EdgeInsets.symmetric(horizontal:9,vertical: 4),
                          decoration: BoxDecoration(
                              color: blueDBF3,
                              borderRadius: BorderRadius.circular(18)
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              index==0? Icon(Icons.person_outlined,color: blue2C3F,size: 20,):
                              index==1?Icon(Icons.call_outlined,color: blue2C3F,size: 18,):
                              Icon(Icons.call_outlined,color: blue2C3F,size: 18,),
                              index==0?Text("New Enquiry",
                                  style: GoogleFonts.inter(
                                    color: blue2C3F,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  )
                              ):
                              index==1?Text("Phone Order",
                                  style: GoogleFonts.inter(
                                    color: blue2C3F,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  )
                              ):
                              Text("Shift Customer",
                                  style: GoogleFonts.inter(
                                    color: blue2C3F,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  )
                              ),
                            ],
                          ),
                        ),                        SizedBox(height: 5,),

                        Row(mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: width/10,
                              child: Column(mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset("assets/images/globeSearch.png",scale: 2.9,),
                                  SizedBox(height: 7,),
                                  Image.asset("assets/images/location.png",scale: 2.9,),
                                  SizedBox(height: 7,),
                                  Image.asset("assets/images/road.png",scale: 3,),
                                  SizedBox(height: 7,),
                                  Image.asset("assets/images/streetBoard.png",scale: 3,),
                                  SizedBox(height: 7,),
                                  Image.asset("assets/images/buildings.png",scale: 3,color: black0000,),
                                  SizedBox(height: 7,),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Dubai",
                                    style: GoogleFonts.poppins(
                                      color: black0000,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )
                                ),
                                SizedBox(height: 7,),
                                Text("12.401370, 75.716531",
                                    style: GoogleFonts.poppins(
                                      color: blue008E,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )
                                ),
                                SizedBox(height: 7,),
                                Text("Main Road name",
                                    style: GoogleFonts.poppins(
                                      color: black0000,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )
                                ),
                                SizedBox(height: 7,),
                                Text("Street name",
                                    style: GoogleFonts.poppins(
                                      color: black0000,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )
                                ),
                                SizedBox(height: 7,),
                                Text("Shadiya Buliding - 101 A",
                                    style: GoogleFonts.poppins(
                                      color: black0000,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    )
                                ),

                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 7,),
                        if (provider.isExpanded(index))
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset("assets/images/buildings.png",scale: 4,color: black0000,),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text: "80",
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/iconservice.png",
                                        scale: 4,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text: "5",
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/bed.png",
                                        scale: 4,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text: "306",
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/waterbottle.png",
                                        scale: 4.7,color: black1111,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text: "2",
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/user 2.png",
                                    scale: 3,
                                    color: grey5454,
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text_Widget(
                                    text: "Muhammed Irfan",
                                    fontSize: font12,
                                    color: grey5454,
                                  )
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Icon(
                                    Icons.call_outlined,
                                    size: 18,
                                    color: grey5454,
                                  ),
                                  SizedBox(
                                    width: 5,
                                  ),
                                  Text_Widget(
                                    text: "7896755432",
                                    fontSize: font12,
                                    color: grey5454,
                                  )
                                ],
                              ),
                            ],
                          ),

                        // SizedBox(height: 9,),
                        //
                        // Container(
                        //   width: width,
                        //   padding: EdgeInsets.symmetric(vertical: 10),
                        //   decoration: BoxDecoration(
                        //       color: greyEBEB,
                        //       borderRadius: BorderRadius.circular(18)
                        //   ),
                        //   child: Center(
                        //     child: Text("show More Details",
                        //         style: GoogleFonts.poppins(
                        //           color: black1111,
                        //           fontWeight: FontWeight.w500,
                        //           fontSize: 10,
                        //         )),
                        //   ),
                        // ),


                      ],
                    ),
                  ),
                );
              });
        }
    ),
  );
}

Widget _getContentForSelectedCategoryForSalesManagerRouter(String category,BuildContext context) {
  switch (category) {
    case "Pending":
      return pending(context);
    case "Assigned":
      return Assigned(context);
    default:
      return const Center(child: Text("No Data Available"));
  }
}
