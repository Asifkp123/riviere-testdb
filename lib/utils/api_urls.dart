//
// // const String backendUrl = "https://riviere-clound-functions-286707382981.us-central1.run.app";
// const String backendUrl = "http://192.168.0.112:8080";
// /// don't delete
// //  const String backendUrl = "http://localhost:8080";


import 'package:flutter/foundation.dart';

const String backendUrl = kDebugMode
    ? "http://192.168.0.112:8080" // Debug
    : "https://riviere-clound-functions-286707382981.us-central1.run.app"; // Release