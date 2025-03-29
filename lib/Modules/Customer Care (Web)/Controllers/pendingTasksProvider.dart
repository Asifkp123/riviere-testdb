import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../modalClass/activityModel.dart';

class PendingTasksProvider with ChangeNotifier {


  int pendingTaskPageSize=4;
  DocumentSnapshot? pendingTaskLastDocument;
  List<List<DocumentSnapshot>>pendingTaskPages=[];
  int pendingTaskCurrentPageIndex=-1;
  bool isLoadingFetchpendingTask=false;
  int pendingTaskDocCount=0;
  List<ActivityModel>pendingTaskList=[];
  List<ActivityModel> filterpendingTaskList=[];
  final FirebaseFirestore db = FirebaseFirestore.instance;





  void fetchInitalPendingTasks(String callType)async{
    print("Activity fetch started for call type: $callType");
    isLoadingFetchpendingTask=true;
    notifyListeners();
    try{

      dynamic collectionRef=db.collection("CUSTOMER_CARE_PENDING_TASKS").where("CALL_TYPE",isEqualTo: callType);
      dynamic query =db.collection("CUSTOMER_CARE_PENDING_TASKS")
          .where("CALL_TYPE",isEqualTo: callType)
          .orderBy("CREATED_AT",descending: true)
          .limit(pendingTaskPageSize);

      print("Total documents found: ${pendingTaskDocCount}");
      final countQuery = collectionRef.count();
      final snapshot = await countQuery.get();
      pendingTaskDocCount=snapshot.count!;
      notifyListeners();

      final value1 = await query.get();
      if(value1.docs.isNotEmpty){
        print("uuuuuuuuuuuuuuuuu");
        pendingTaskPages.clear();
        pendingTaskList.clear();
        filterpendingTaskList.clear();
        pendingTaskPages=[value1.docs];
        pendingTaskCurrentPageIndex=1;
        pendingTaskLastDocument=value1.docs.last;
        processFetchedActivities(value1.docs);
        print("Fetched ${value1.docs.length} documents");

      }
      else {
        pendingTaskList.clear();
        filterpendingTaskList.clear();
        print("No documents found for CALL_TYPE: $callType");
      }
    }
    catch(e){
      print("Unable to fetch the activites $e");
    }
    finally{
      isLoadingFetchpendingTask=false;
      notifyListeners();
    }
  }
  Future<void> fetchActivityAtPage(int pageIndex,String callType) async {
    if (pageIndex < 0 ||
        pageIndex >=
            (pendingTaskDocCount / pendingTaskPageSize).ceil()) {
      return;
    }
    isLoadingFetchpendingTask = true;
    notifyListeners();

    if (pageIndex < pendingTaskPages.length) {
      pendingTaskCurrentPageIndex = pageIndex;
      processFetchedActivities(pendingTaskPages[pageIndex]);
      isLoadingFetchpendingTask = false;
      notifyListeners();
      return;
    }

    for (int i = pendingTaskPages.length; i <= pageIndex; i++) {
      await fetchNextActivity(callType);
    }

    if (pageIndex < pendingTaskPages.length) {
      pendingTaskCurrentPageIndex = pageIndex;
      processFetchedActivities(pendingTaskPages[pageIndex]);
    }
    isLoadingFetchpendingTask = false;
    notifyListeners();
  }


  Future<void> fetchNextActivity(String callType) async {
    print("Next activity fetch started");

    // Check if we've reached the total number of pages
    int totalPages = (pendingTaskDocCount / pendingTaskPageSize).ceil();
    if (pendingTaskCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      return;
    }

    isLoadingFetchpendingTask = true;
    notifyListeners();

    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db.collection("CUSTOMER_CARE_PENDING_TASKS")
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(pendingTaskLastDocument!)
          .limit(pendingTaskPageSize);

      final value1 = await query.get();

      if (value1.docs.isNotEmpty) {
        // Clear the existing activity list instead of appending
        // activityList.clear();
        // filterActivityList.clear();

        // Add the new page of documents to activityPages
        pendingTaskPages.add(value1.docs);

        // Update the last document for subsequent pagination
        pendingTaskLastDocument = value1.docs.last;

        // Increment current page index
        pendingTaskCurrentPageIndex++;

        // Process the new documents, replacing the existing data
        processFetchedActivities(value1.docs);

        print("Fetched ${value1.docs.length} documents for page $pendingTaskCurrentPageIndex");
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingFetchpendingTask = false;
      notifyListeners();
    }
  }
  void fetchPreviousActivity() {
    print("Previous activity");

    // Ensure we don't go below the first page
    if (pendingTaskCurrentPageIndex <= 1) return;

    // Decrement page index
    pendingTaskCurrentPageIndex--;

    // Clear existing list
    pendingTaskList.clear();
    filterpendingTaskList.clear();

    // If we have the page in our loaded pages, use it
    if (pendingTaskPages.isNotEmpty && pendingTaskCurrentPageIndex - 1 < pendingTaskPages.length) {
      // Update last document to the last document of the previous page
      pendingTaskLastDocument = pendingTaskPages[pendingTaskCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(pendingTaskPages[pendingTaskCurrentPageIndex - 1]);
    }

    notifyListeners();
  }

  void processFetchedActivities(List<DocumentSnapshot> docs){
    pendingTaskList.clear();
    filterpendingTaskList.clear();

    // Correctly calculate the start serial number
    int startSerialNumber = (pendingTaskCurrentPageIndex - 1) * pendingTaskPageSize + 1;

    for(int i=0;i<docs.length;i++){
      var doc = docs[i];
      Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

      String createdAt = "-";
      if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
        createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
      }
      String formattedTime = "-";
      if (map["TIME"] != null && map["TIME"] is String) {
        try {
          DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
          formattedTime = DateFormat('hh:mm a').format(parsedTime);
        } catch (e) {
          formattedTime = map["TIME"]; // Fallback to raw value if parsing fails
        }
      }
      String formattedDate = "-";
      if (map["DATE"] != null) {
        if (map["DATE"] is Timestamp) {
          formattedDate = DateFormat('dd-MM-yyyy')
              .format((map["DATE"] as Timestamp).toDate());
        } else if (map["DATE"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["DATE"]);
            formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedDate = map["DATE"]; // Fallback if parsing fails
          }
        }
      }
      String formattedVacationFromDate = "-";
      if (map["VACATION_FROM"] != null) {
        if (map["VACATION_FROM"] is Timestamp) {
          formattedVacationFromDate = DateFormat('dd-MM-yyyy')
              .format((map["VACATION_FROM"] as Timestamp).toDate());
        } else if (map["VACATION_FROM"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
            formattedVacationFromDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedVacationFromDate = map["VACATION_FROM"]; // Fallback if parsing fails
          }
        }
      }

      String formattedVacationToDate = "-";
      if (map["VACATION_TO"] != null) {
        if (map["VACATION_TO"] is Timestamp) {
          formattedVacationToDate = DateFormat('dd-MM-yyyy')
              .format((map["VACATION_TO"] as Timestamp).toDate());
        } else if (map["VACATION_TO"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
            formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedVacationToDate = map["VACATION_TO"]; // Fallback if parsing fails
          }
        }
      }
      String shiftedDate = "-";
      if (map["SHIFTING_DATE"] != null) {
        if (map["SHIFTING_DATE"] is Timestamp) {
          formattedVacationToDate = DateFormat('dd-MM-yyyy')
              .format((map["SHIFTING_DATE"] as Timestamp).toDate());
        } else if (map["SHIFTING_DATE"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
            formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedVacationToDate = map["SHIFTING_DATE"]; // Fallback if parsing fails
          }
        }
      }

      String fiveGallonCount = "";

      if (map != null && map.containsKey("FIVE_GALLON_BOTTLE")) {
        var fiveGallonData = map["FIVE_GALLON_BOTTLE"];
        int bottleCount = fiveGallonData["COUNT"] ?? 0;

        fiveGallonCount = bottleCount.toString(); // Assign value to fiveGallonCount
        print("Five Gallon Bottle Quantity: $fiveGallonCount");
      } else {
        print("No Five Gallon Bottle data found.");
      }

      pendingTaskList.add(ActivityModel(
          // startSerialNumber + i, // Correct serial number calculation
          // doc.id,
          // map["CALL_TYPE"]??"-",
          // map["COMPLAINT_BRIEF"]??"-",
          // createdAt,
          // map["CUSTOMER_ID"]??"-",
          // map["CUSTOMER_MESSAGE"]??"-",
          // map["NAME"]??"-",
          // map["PHONE"]??"-",
          // map["REGION"]??"-",
          // map["ROUTE"]??"-",
          // formattedDate,
          // map["FORWARDED_BY_ID"]??"-",
          // map["ADDED_BY_NAME"]??"-",
          // map["ISSUE"]??"-",
          // map["ROLE"]??"-",
          // formattedTime,
          // map["BUILDING_NAME"]??"-",
          // map["CUSTOMER_CATEGORY"]??"-",
          // map["DELIVARY_DAY"]??"-",
          // map["FLOOR"]??"-",
          // map["ROOM_NUMBER"]??"-",
          // formattedVacationFromDate,
          // formattedVacationToDate,
          // map["ASSIGNED_TO"]??"-",
          // map["DELIVERY_DAY"]??"-"

        startSerialNumber + i, // Correct serial number calculation
        doc.id,
        map["CALL_TYPE"]??"-",
        map["COMPLAINT_BRIEF"]??"-",
        createdAt,
        map["CUSTOMER_ID"]??"-",
        map["CUSTOMER_MESSAGE"]??"-",
        map["NAME"]??"-",
        map["PHONE"]??"-",
        map["REGION"]??"-",
        map["ROUTE"]??"-",
        formattedDate,
        map["FORWARDED_BY_ID"]??"-",
        map["ADDED_BY_NAME"]??"-",
        map["ISSUE"]??"-",
        map["ROLE"]??"-",
        formattedTime,
        map["BUILDING_NAME"]??"-",
        map["CUSTOMER_CATEGORY"]??"-",
        map["DELIVARY_DAY"]??"-",
        map["FLOOR"]??"-",
        map["ROOM_NUMBER"]??"-",
        formattedVacationFromDate,
        formattedVacationToDate,
        map["ASSIGNED_TO"]??"-",
        map["DELIVERY_DAY"]??"-",
        map["DSR_IN_SHIFT"]??"-",
        map["LAND_MARK"]??"-",
        shiftedDate,
        map["SHIFTED_BUILDING_NAME"]??"-",
        map["SHIFTED_BUILDING_NUMBER"]??"-",
        map["SHIFTED_FLOOR"]??"-",
        map["SHIFTED_LAND_MARK"]??"-",
        map["SHIFTED_ROOM_NUMBER"]??"-",
        map["SHIFTED_STREET_NAME"]??"-",
        map["SHIFTED_REGION"]??"-",
        map["SHIFTED_ROUTE"]??"-",
        map["WEEKLY_CONSUMPTION"]??"-",
        map["LOCATION"]??"-",
        map["STREET_NAME"]??"-",
        map["MAIN_ROAD"]??"-",
        fiveGallonCount,
        map["QUANTITY"]??"-",
          map["DELIVARY_DATE"]??"-"
        startSerialNumber + i, // Correct serial number calculation
        doc.id,
        map["CALL_TYPE"]??"-",
        map["COMPLAINT_BRIEF"]??"-",
        createdAt,
        map["CUSTOMER_ID"]??"-",
        map["CUSTOMER_MESSAGE"]??"-",
        map["NAME"]??"-",
        map["PHONE"]??"-",
        map["REGION"]??"-",
        map["ROUTE"]??"-",
        formattedDate,
        map["FORWARDED_BY_ID"]??"-",
        map["ADDED_BY_NAME"]??"-",
        map["ISSUE"]??"-",
        map["ROLE"]??"-",
        formattedTime,
        map["BUILDING_NAME"]??"-",
        map["CUSTOMER_CATEGORY"]??"-",
        map["DELIVARY_DAY"]??"-",
        map["FLOOR"]??"-",
        map["ROOM_NUMBER"]??"-",
        formattedVacationFromDate,
        formattedVacationToDate,
        map["ASSIGNED_TO"]??"-",
        map["DELIVERY_DAY"]??"-",
        map["DSR_IN_SHIFT"]??"-",
        map["LAND_MARK"]??"-",
        shiftedDate,
        map["SHIFTED_BUILDING_NAME"]??"-",
        map["SHIFTED_BUILDING_NUMBER"]??"-",
        map["SHIFTED_FLOOR"]??"-",
        map["SHIFTED_LAND_MARK"]??"-",
        map["SHIFTED_ROOM_NUMBER"]??"-",
        map["SHIFTED_STREET_NAME"]??"-",
        map["SHIFTED_REGION"]??"-",
        map["SHIFTED_ROUTE"]??"-",
        map["WEEKLY_CONSUMPTION"]??"-",
        map["LOCATION"]??"-",
        map["STREET_NAME"]??"-",
        map["MAIN_ROAD"]??"-",
        fiveGallonCount,
        map["QUANTITY"]??"-",

      ));

      print("act=={$map}");
      notifyListeners();
    }
    filterpendingTaskList = List.from(pendingTaskList);
    notifyListeners();
  }
  int _pageIndex = 0;

  int get pageIndex => _pageIndex; // Define the getter

  void setPageIndex(int index) { // Define the method
    _pageIndex = index;
    notifyListeners(); // Notify listeners to update UI
  }

}