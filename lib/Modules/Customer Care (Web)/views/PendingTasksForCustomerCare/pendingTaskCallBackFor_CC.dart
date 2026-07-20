import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/loadMoreForPendingTask.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pending_task_location_task_widget.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/pagination_provider.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../ExistingCustomer_Details.dart';

// Placeholder for undefined constants
const double standardPadding = 16.0;
const Color blueDDF3 = Color(0xFFDDF3FF); // Example color
const Color whiteF4F4 = Color(0xFFF4F4F4);
const Color whiteFFFF = Color(0xFFFFFFFF);
const Color blueECFF = Color(0xFFECFFFF);
const Color greenFFC7 = Color(0xFFFFC7C7);
const FontWeight wt500 = FontWeight.w500;
const double font12 = 12.0;
const Color black1111 = Color(0xFF111111);

// Placeholder for undefined providers and models
class PendingTaskCallBackForCC extends StatefulWidget {
  const PendingTaskCallBackForCC({super.key});

  @override
  _PendingTaskCallBackForCCState createState() => _PendingTaskCallBackForCCState();
}

class _PendingTaskCallBackForCCState extends State<PendingTaskCallBackForCC> {
  @override
  void initState() {
    super.initState();
    // Fetch pending tasks after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchInitalPendingTasks("CALL_BACK",context);

      Provider.of<PendingTasksProvider>(context, listen: false)
          .fetchAllPendingCallBackCount();

    });
  }

  Widget build(BuildContext context) {
      final ScrollController verticalScrollController = ScrollController();
    var width=MediaQuery.of(context).size.width;

    final height = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Flexible(
      fit: FlexFit.tight,
      child: Column(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Consumer<PendingTasksProvider>(
              builder: (context1,val,child) {
                int verifiedCustomerCount = val.pendingTaskList.where((activity) => activity.customerStatus.trim().toLowerCase() == "resolved").length;
                int pendingCount = val.pendingTaskList.length - verifiedCustomerCount;
                return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: height/16.5,
                      width: width/5,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Row(mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(text: "Total", fontSize: width/138,fontweight: FontWeight.w500,),
                            sizedBoxWT30,
                            // Text_Widget(text: val.pendingTaskDocCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            Text_Widget(text: val.callBack_TotalCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxWT5,
                    Container(
                      height: height/16.5,
                      width: width/5,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Row(mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(text: "Completed", fontSize: width/138,fontweight: FontWeight.w500,),
                            sizedBoxWT30,
                            // Text_Widget(text: verifiedCustomerCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            Text_Widget(text: val.callBack_ResolvedCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxWT5,
                    Container(
                      height: height/16.5,
                      width: width/5,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Row(mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(text: "Attending", fontSize: width/138,fontweight: FontWeight.w500,),
                            sizedBoxWT30,
                            Text_Widget(text: val.callBack_AttendinglCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxWT5,
                    Container(
                      height: height/16.5,
                      width: width/5,
                      decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5),
                        child: Row(mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(text: "Pending", fontSize: width/138,fontweight: FontWeight.w500,),
                            sizedBoxWT30,
                            // Text_Widget(text:  pendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                            Text_Widget(text:  val.callBack_PendingCount.toString(), fontSize: width/98,fontweight: FontWeight.w700,color: blue3F9D,),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxWT5,
                    InkWell(
                      onTap: () {
                        print("dowmloadddd..");
                        val.exportActivityReportToExcel("CALL_BACK",context);
                      },
                      child: Container(
                        height: height/16.5,
                        width: width/7.5,
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              spreadRadius: -0.25,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/web/images/excel icon.png",scale:4.5,),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "Download",
                              fontSize: width/108,
                              fontweight: wt500,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
          ),
          Flexible(
            fit: FlexFit.tight,
            child: Padding(
              padding: const EdgeInsets.all(standardPadding),
              child: Consumer3<PendingTasksProvider,CustomerCareWebMainProvider,SalesExecutiveProvider>(
                builder: (context, val,carePro,salesPro, _) {
                  if (val.isLoadingFetchpendingTask) {
                    return const Center(child: CircularProgressIndicator(color: Colors.blue));
                  }
                  if (val.pendingTaskList.isEmpty) {
                    return Center(
                      child: Text("No records found", style: GoogleFonts.poppins(color: Colors.black54)),
                    );
                  }

                  final headings = [
                    "SL.No", "Region", "Route", "Customer Name",
                    "Customer ID", "Phone Number", "Customer Message", "Date", "Time",
                    "Forwarded By", "Remarks", "Follow Up By","Called By", "Date ", "Time "
                  ];
                  // final paginatedTasks = paginationProvider.getPaginatedPendingtasks(val.filterpendingTaskList);
                  return SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Main scrollable content
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SingleChildScrollView(
                              // controller: verticalScrollController,
                              scrollDirection: Axis.vertical,
                              child: DataTable(
                                border: const TableBorder.symmetric(
                                  inside: BorderSide(color: Colors.transparent),
                                ),
                                columnSpacing: 0,
                                horizontalMargin: 0,
                                headingRowColor: MaterialStateProperty.all(blueDDF3),
                                dataRowColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                                  return null; // Use default color
                                }),
                                columns: headings.map((heading) => DataColumn(
                                  label: SizedBox(
                                    width: 150,
                                    child: Text(
                                      heading,
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.poppins(
                                        fontWeight:heading=='Date '||heading=='Time '?FontWeight.bold:wt500,
                                        fontSize: font12,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                )).toList(),
                                rows: val.pendingTaskList.asMap().entries.map((entry) {
                                  final i = entry.key;
                                  final task = entry.value;

                                  return DataRow(
                                    color: MaterialStateProperty.all(
                                        i % 2 == 1 ? whiteF4F4 : whiteFFFF,
                                    ),
                                    cells: [
                                      // "${i + 1}",
                                      task.sl.toString(),
                                      task.customerRegion,
                                      task.customerRoute,
                                      task.customerName,
                                      task.customerId,
                                      task.customerMainPhoneNumber,
                                      task.customerMessage.isEmpty ? "----------" : task.customerMessage,
                                      task.date,
                                      task.time,
                                      task.agentName,
                                      task.complaintBrief.isEmpty ? "----------" : task.complaintBrief,
                                      task.attentingBy,
                                      task.calledBy,
                                      formatDateForDisplay(task.calledDate),
                                      formatTimeForDisplay(task.calledTime),
                                    ].map((cellData) => DataCell(
                                      InkWell(
                                        onTap: () async {
                                          print(task.id+"asdasdasddddddddddddddd");
                                          // await carePro.fetchCustomerDetailsNewStructure(task.customerId,context);                                        carePro.fetchCustomerDetailsNewStructure(task.customerPhoneNumber[0],context);
                                          carePro.messageSavedBool= false;
                                          // carePro.getAllProducts(region,customerPrice);
                                          // carePro.getCoupenProducts(region);

                                          await carePro.  fetchCustomerDetailsForExistingCus(task.customerId);                                      carePro.fetchCustomerDetailsNewStructure(task.customerPhoneNumber[0],context);
                                          salesPro.weeklyAverageConsumption(task.customerId);

                                          carePro.fetchCustomerDetailsNewStructure(task.customerPhoneNumber[0],context);
                                          callNext(
                                            ExistingCustomer_Details(
                                              customer:task.customerId,
                                              region: task.customerRegion,
                                              customers:[] ,
                                              from: "Customer Care",


                                            ),
                                            context,
                                          );

                                        },
                                        child: Container(
                                          width: 150,
                                          child: Text(
                                            cellData,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                              fontWeight:i==12||i==13?FontWeight.bold:wt500,
                                              fontSize: i==12||i==13?14:font12,
                                              color: black1111,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )).toList(),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),


                        // Fixed Status column
                        Container(
                          width: 130,
                          decoration: BoxDecoration(
                            border: Border(left: BorderSide(color: Colors.grey.shade300, width: 1)),
                          ),
                          child: SingleChildScrollView(
                            controller: verticalScrollController,
                            physics: const NeverScrollableScrollPhysics(),
                            child: Column(
                              children: [
                                // Header
                                Container(
                                  height: 56,
                                  width: double.infinity,
                                  decoration: const BoxDecoration(color: blueDDF3),
                                  child: Center(
                                    child: Text(
                                      "Status",
                                      style: GoogleFonts.poppins(
                                        fontWeight: wt500,
                                        fontSize: font12,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                ),

                                // Status cells
                                for (int i = 0; i < val.pendingTaskList.length; i++)
                                  Container(
                                    height: 48,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      // color: i % 2 == 1 ? whiteF4F4 : whiteFFFF,
                                    ),
                                    child: Center(
                                      child: Consumer<PendingTasksProvider>(
                                        builder: (context, value1, child) {
                                          final task = val.pendingTaskList[i];
                                          final cell = task.calledStatus;

                                          final List<String> statusOptions = ["Pending", "Attending", "Completed"];

                                          return Container(
                                            height: 42,
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              color: cell == "Pending"
                                                  ? const Color(0xff008ED0)
                                                  : cell == "Attending"
                                                  ? const Color(0xFFFFF4CC)
                                                  : const Color(0xFFC7FFC7),
                                            ),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                value: cell,
                                                icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                                                dropdownColor: Colors.white,
                                                style: GoogleFonts.poppins(
                                                  fontWeight: wt500,
                                                  fontSize: font12,
                                                  color: black1111,
                                                ),
                                                items: statusOptions.map((String value) {
                                                  return DropdownMenuItem<String>(
                                                    value: value,
                                                    child: Text(value),
                                                  );
                                                }).toList(),
                                                onChanged: (newValue) async {
                                                  if (newValue != null && newValue != cell) {
                                                    await value1.changeCallingStatus( newValue,task.id,);
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        content: Text("Status updated to $newValue"),
                                                        backgroundColor: Colors.green,
                                                        behavior: SnackBarBehavior.floating,
                                                        duration: const Duration(seconds: 2),
                                                      ),
                                                    );
                                                  }
                                                },

                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),


                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          PaginationForPendingTaskWidget(callType: "CALL_BACK")
       // _buildPagination(context),
        ],
      ),
    );

  }
  Widget _buildStatusCell(dynamic activity, double width, double height, BuildContext context, Color colorRow) {
    // Ensure value is one of the allowed statuses, default to "IPENDING" if invalid
    String currentStatus = activity.cancelledOrderStatus.toUpperCase();
    if (!["PENDING", "ATTENDING", "CALLED"].contains(currentStatus)) {
      currentStatus = "PENDING"; // Default value
    }

    return Center(
        child: Column(
          children: [
            SizedBox(height: 10),
            Container(
              height: height / 30,
              width: 100,
              decoration: BoxDecoration(color: colorRow),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: currentStatus,
                  icon: const Icon(Icons.arrow_drop_down, size: 16),
                  iconEnabledColor: Colors.black,
                  style: GoogleFonts.poppins(
                    fontSize: width / 145,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  dropdownColor: Colors.white,
                  isExpanded: true,
                  items: <String>["PENDING", "ATTENDING", "CALLED"].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: value == "PENDING"
                              ? Colors.red.shade100
                              : value == "ATTENDING"
                              ? Colors.yellow.shade100 // Adjusted color for ATTENDING
                              : value == "CALLED"
                              ? Colors.green.shade100
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          value,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null && newValue != currentStatus) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: whiteF4F4,
                          content: Container(
                            height: height / 6,
                            width: width / 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Confirm Status Change",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 17,
                                  ),
                                ),
                                sizedBoxHT15,
                                Text(
                                  "Change status to \"$newValue\"?",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                sizedBoxHT20,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () => Navigator.pop(context),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(63),
                                          color: clFFFFFF,
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Cancel",
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16,
                                              color: blue2C3F,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        // setState(() {


                                        Provider.of<PendingTasksProvider>(context, listen: false).updateCancelledandScheduledStatus(activity.id, newValue);
                                        // });
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Status changed successfully'),
                                            duration: Duration(seconds: 2),
                                            backgroundColor: Colors.green,
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(63),
                                          color: blue2C3F,
                                        ),
                                        child: Text(
                                          "Confirm",
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: clFFFFFF,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  },
                  selectedItemBuilder: (BuildContext context) {
                    return <String>["PENDING", "ATTENDING", "CALLED"].map<Widget>((String value) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: value == "PENDING"
                              ? Colors.red.shade100
                              : value == "ATTENDING"
                              ? Colors.yellow.shade100 // Adjusted color for ATTENDING
                              : value == "CALLED"
                              ? Colors.green.shade100
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          value,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: width / 145,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ],
        ));
  }



  Widget buildSearchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  List<Widget> buildDateFields(BuildContext context, MainProvider mProvider) {
    return [
      TextField(
        decoration: InputDecoration(
          hintText: 'Start Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      TextField(
        decoration: InputDecoration(
          hintText: 'End Date',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    ];
  }

  Widget buildDropdownField(
      String label,
      List<String> items,
      ValueNotifier<String?> selectedValueNotifier,
      Function(String?) onChanged,
      double width,
      double height,
      double fontSize,
      double iconSize,
      ) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white,
        border: Border.all(color: const Color(0xFF9B9B9B)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ValueListenableBuilder<String?>(
        valueListenable: selectedValueNotifier,
        builder: (context, selectedValue, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: DropdownButton<String>(
              hint: Text(
                label,
                style: TextStyle(
                  fontSize: fontSize,
                  color: Colors.black,
                ),
              ),
              value: selectedValue,
              isExpanded: true,
              underline: Container(),
              icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
              onChanged: (value) {
                selectedValueNotifier.value = value;
                onChanged(value);
              },
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
  Widget buildSearchButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      child: const Text('Search'),
    );
  }

  Widget buildReplayButton(MainProvider mProvider) {
    return IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () {
        // Reset filters or reload data
      },
    );
  }
}
class NoBouncingScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics(); // Clamps scrolling to content bounds
  }
}


Widget _buildPageButton({
  String? text,
  IconData? icon,
  bool isSelected = false,
  VoidCallback? onPressed,
}) {
  print('Building page button: text=$text, isSelected=$isSelected');
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4.0),
    child: GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : whiteFFFF,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: grey9B9B),
        ),
        child: Center(
          child: text != null
              ? Text_Widget(
            text: text,
            fontSize: 16,
            fontweight: FontWeight.w500,
            color: isSelected ? whiteFFFF : black1111,
          )
              : Icon(
            icon,
            color: isSelected ? whiteFFFF : black1111,
            size: 24,
          ),
        ),
      ),
    ),
  );
}

String formatDateForDisplay(String? rawDate) {
  if (rawDate == null || rawDate.isEmpty) return "--";
  try {
    final parsedDate = DateTime.parse(rawDate);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  } catch (_) {
    return rawDate; // fallback for already-formatted strings like "01-08-2025"
  }
}

String formatTimeForDisplay(String? rawTime) {
  if (rawTime == null || rawTime.isEmpty) return "--";

  try {
    // Handle 24-hour format
    if (rawTime.contains(':') && rawTime.length >= 5) {
      final parts = rawTime.split(':');
      if (parts.length >= 2) {
        // Rebuild string to hh:mm:ss for parsing
        String normalized = "${parts[0].padLeft(2, '0')}:${parts[1].padLeft(2, '0')}:00";
        final parsedTime = DateFormat("HH:mm:ss").parse(normalized);
        return DateFormat("h:mm a").format(parsedTime);
      }
    }

    // Handle already AM/PM format
    final parsed = DateFormat("h:mm:ss a").parse(rawTime);
    return DateFormat("h:mm a").format(parsed);
  } catch (_) {
    return rawTime; // fallback
  }
}
