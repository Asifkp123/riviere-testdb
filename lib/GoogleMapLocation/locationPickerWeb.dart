// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:provider/provider.dart';
// import '../Constants/myColors.dart';
// import '../Modules/Customer Care (Web)/Controllers/mapProvider.dart';
//
// class DetailedMapWebScreen extends StatelessWidget {
//   final Function(LatLng location, String address)? onLocationPicked;
//
//   const DetailedMapWebScreen({
//     Key? key,
//     this.onLocationPicked,
//   }) : super(key: key);
//
//   Future<void> _showConfirmationDialog(
//       BuildContext context, MapProvider provider) async {
//     if (provider.address.isEmpty || provider.selectedLocation == null) {
//       provider.showSnackBar('Please select a location first', context);
//       return;
//     }
//
//     final LatLng frozenLocation = LatLng(
//       provider.selectedLocation!.latitude,
//       provider.selectedLocation!.longitude,
//     );
//     final String frozenAddress = provider.address;
//
//     double screenWidth = MediaQuery.of(context).size.width;
//
//     await showGeneralDialog( // ✅ FIX: use non-animated dialog to prevent layout shift
//       barrierDismissible: false,
//       context: context,
//       barrierLabel: 'Confirm',
//       transitionDuration: Duration.zero,
//       pageBuilder: (dialogContext, _, __) {
//         return Dialog(
//           backgroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20.0),
//           ),
//           child: Container(
//             width: screenWidth / 2,
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.all(5),
//                       decoration: BoxDecoration(
//                         color: Theme.of(context).primaryColor.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const Icon(Icons.location_on, color: Colors.red, size: 20),
//                     ),
//                     const SizedBox(width: 15),
//                     const Text(
//                       'Confirm Location',
//                       style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//                 Container(
//                   padding: const EdgeInsets.all(15),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Row(
//                         children: [
//                           Icon(Icons.home, size: 20, color: Colors.grey),
//                           SizedBox(width: 10),
//                           Text('Address', style: TextStyle(fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                       const SizedBox(height: 8),
//                       Text(frozenAddress),
//                       const Divider(height: 20),
//                       const Row(
//                         children: [
//                           Icon(Icons.gps_fixed, size: 20, color: Colors.grey),
//                           SizedBox(width: 10),
//                           Text('Coordinates', style: TextStyle(fontWeight: FontWeight.w600)),
//                         ],
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         'Lat: ${frozenLocation.latitude.toStringAsFixed(6)}\n'
//                             'Lng: ${frozenLocation.longitude.toStringAsFixed(6)}',
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TextButton(
//                         onPressed: () {
//                           Navigator.pop(dialogContext);
//                         },
//                         style: TextButton.styleFrom(
//                           side: const BorderSide(color: violet3F9D),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                         ),
//                         child: const Text('Cancel', style: TextStyle(color: violet3F9D)),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: violet3F9D,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                         ),
//                         onPressed: () {
//                           Navigator.pop(dialogContext);
//
//                           if (onLocationPicked != null) {
//                             onLocationPicked!(frozenLocation, frozenAddress);
//                           }
//
//                           provider.showSnackBar(
//                               'Location picked successfully', context);
//
//                           Navigator.pop(context);
//
//                           // ✅ FIX: re-animate camera to fix marker shift
//                           Future.delayed(const Duration(milliseconds: 300), () {
//                             provider.animateCamera(frozenLocation, 15);
//                           });
//                         },
//                         child: const Text(
//                           'Confirm',
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<MapProvider>(
//       builder: (context, provider, child) {
//         return Scaffold(
//           body: provider.isMapInitialized
//               ? Stack(
//             children: [
//               // ✅ FIX: give map padding so button area doesn’t overlap and shift viewport
//               GoogleMap(
//                 padding: const EdgeInsets.only(bottom: 100),
//                 initialCameraPosition: provider.defaultPosition,
//                 onMapCreated: (controller) {
//                   provider.setMapController(controller);
//                 },
//                 markers: provider.markers,
//                 onTap: (location) {
//                   provider.updateSelectedLocation(location);
//                 },
//                 myLocationEnabled: true,
//                 myLocationButtonEnabled: false,
//                 zoomControlsEnabled: true,
//                 mapToolbarEnabled: false,
//                 compassEnabled: true,
//               ),
//
//               // search box
//               SafeArea(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Card(
//                     elevation: 4,
//                     color: Colors.white,
//                     child: Row(
//                       children: [
//                         IconButton(
//                           onPressed: () => Navigator.of(context).pop(),
//                           icon: const Icon(Icons.arrow_back_ios,
//                               size: 18, color: Colors.black),
//                         ),
//                         Expanded(
//                           child: TextField(
//                             controller: provider.searchController,
//                             decoration: const InputDecoration(
//                               hintText: 'Search location',
//                               border: InputBorder.none,
//                               contentPadding:
//                               EdgeInsets.symmetric(horizontal: 16),
//                             ),
//                             onSubmitted: (value) =>
//                                 provider.searchLocation(value),
//                           ),
//                         ),
//                         IconButton(
//                           icon: const Icon(Icons.search),
//                           onPressed: () => provider.searchLocation(
//                               provider.searchController.text),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//
//               // Pick This Location button
//               Positioned(
//                 bottom: 40, // ✅ slightly higher for more consistent view
//                 left: 30,
//                 right: 30,
//                 child: ElevatedButton(
//                   onPressed: () => _showConfirmationDialog(context, provider),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: violet3F9D,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                     elevation: 2,
//                   ),
//                   child: const Text(
//                     'Pick This Location',
//                     style: TextStyle(
//                         fontSize: 15, fontWeight: FontWeight.w600),
//                   ),
//                 ),
//               ),
//
//               if (provider.isLoading)
//                 Container(
//                   color: Colors.black.withOpacity(0.3),
//                   child: const Center(
//                     child: CircularProgressIndicator(),
//                   ),
//                 ),
//
//               Positioned(
//                 right: 16,
//                 bottom: provider.selectedLocation != null ? 110 : 16,
//                 child: FloatingActionButton(
//                   backgroundColor: violet3F9D,
//                   onPressed: () => provider.getCurrentLocation(),
//                   child: const Icon(Icons.my_location, color: Colors.white),
//                 ),
//               ),
//             ],
//           )
//               : const Center(child: CircularProgressIndicator()),
//         );
//       },
//     );
//   }
// }

///dont remove
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../Constants/myColors.dart';
import '../Modules/Customer Care (Web)/Controllers/mapProvider.dart';

class DetailedMapWebScreen extends StatelessWidget {
  final Function(LatLng location, String address)? onLocationPicked;

  const DetailedMapWebScreen({
    Key? key,
    this.onLocationPicked,
  }) : super(key: key);

  Future<void> _showConfirmationDialog(
      BuildContext context, MapProvider provider) async {
    if (provider.address.isEmpty || provider.selectedLocation == null) {
      provider.showSnackBar('Please select a location first', context);
      return;
    }

    final initialLocation = provider.selectedLocation!;
    final initialAddress = provider.address;

    double screenWidth = MediaQuery.of(context).size.width;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            width: screenWidth / 2,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        'Confirm Location',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.home, size: 20, color: Colors.grey),
                          const SizedBox(width: 10),
                          Text(
                            'Address',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        provider.address,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const Divider(height: 20),
                      Row(
                        children: [
                          const Icon(Icons.gps_fixed,
                              size: 20, color: Colors.grey),
                          const SizedBox(width: 10),
                          Text(
                            'Coordinates',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Lat: ${provider.selectedLocation!.latitude.toStringAsFixed(6)}\n'
                            'Lng: ${provider.selectedLocation!.longitude.toStringAsFixed(6)}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: const BorderSide(color: violet3F9D),
                          ),
                        ),
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: violet3F9D,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          backgroundColor: violet3F9D,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          onLocationPicked?.call(
                              initialLocation, initialAddress);

                          provider.showSnackBar(
                              'Location picked successfully', context);

                          Navigator.pop(dialogContext);
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Confirm',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MapProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: Stack(
            children: [
              // 🌍 Google Map
              provider.isMapInitialized
                  ? GoogleMap(
                initialCameraPosition: provider.defaultPosition,
                onMapCreated: (controller) {
                  provider.setMapController(controller);
                },
                markers: provider.markers,
                onTap: provider.updateSelectedLocation,
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                zoomControlsEnabled: true,
                mapToolbarEnabled: true,
                compassEnabled: true,
              )
                  : const Center(child: CircularProgressIndicator()),

              // 🔍 Search bar overlay
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Card(
                    elevation: 4,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              size: 18,
                              color: Colors.black,
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: provider.searchController,
                              decoration: const InputDecoration(
                                hintText: 'Search location',
                                border: InputBorder.none,
                                contentPadding:
                                EdgeInsets.symmetric(horizontal: 16),
                              ),
                              onSubmitted: provider.searchLocation,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: () {
                              provider.searchLocation(
                                  provider.searchController.text);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // 📍 "Pick This Location" Button (with hover + unfocus)
              Positioned(
                bottom: provider.selectedLocation != null ? 120 : 100,
                left: 30,
                right: 50,
                child: MouseRegion(
                  onEnter: (_) {
                    FocusScope.of(context).unfocus(); // ✅ Unfocus on hover
                  },
                  child: ElevatedButton(
                    onPressed: () {
                      FocusScope.of(context).unfocus(); // ✅ Unfocus on click
                      _showConfirmationDialog(context, provider);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: violet3F9D,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Pick This Location',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),

              // ⏳ Loading Overlay
              if (provider.isLoading)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),

              // 🎯 My Location FAB
              Positioned(
                right: 16,
                bottom: provider.selectedLocation != null ? 120 : 16,
                child: FloatingActionButton(
                  backgroundColor: violet3F9D,
                  onPressed: () {
                    provider.getCurrentLocation();
                  },
                  child: const Icon(Icons.my_location, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
