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
    provider.setDialogOpen(true);

    print("first pickedAddress $initialAddress");
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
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
                        onPressed: () {
                          Navigator.pop(dialogContext);
                        },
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
                        // onPressed: () {
                        //   print("pickedAddress  second ${provider.address}");

                        //   print("pickedLocation $initialLocation");
                        //   print("pickedAddress $initialAddress ");
                        //   // first return value before popping screens
                        //   onLocationPicked?.call(initialLocation, initialAddress);

                        //   provider.showSnackBar('Location picked successfully', context);

                        //   // then close both dialog and screen
                        //   Navigator.pop(dialogContext); // close dialog
                        //   Navigator.pop(context);
                        // },

                        onPressed: () {
                          // Restore initial location & address
                          provider.setLocationAndAddress(initialLocation, initialAddress);

                          // Close dialog first
                          Navigator.pop(dialogContext);

                          // Then call callback and pop screen
                          onLocationPicked?.call(initialLocation, initialAddress);

                          // Pop the map screen using the outer context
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
    ).then((_) {
      Future.delayed(const Duration(milliseconds: 800), () {
        provider.setDialogOpen(false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MapProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: clFFFFFF,
          body: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Card(
                          elevation: 4,
                          color: Colors.white,
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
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
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () =>
                                _showConfirmationDialog(context, provider),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: violet3F9D,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 16),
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
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Expanded(
                child: Stack(
                  children: [
                    provider.isMapInitialized
                        ? Container(
                            margin:
                                const EdgeInsets.symmetric(horizontal: 10.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: GoogleMap(
                                initialCameraPosition:
                                    provider.selectedLocation != null
                                        ? CameraPosition(
                                            target: provider.selectedLocation!,
                                            zoom: 15,
                                          )
                                        : provider.defaultPosition,
                                onMapCreated: (controller) {
                                  provider.setMapController(controller);
                                },
                                markers: provider.markers,
                                onTap: (latLng) {
                                  if (provider.isDialogOpen) return;
                                  provider.updateSelectedLocation(latLng);
                                },
                                myLocationEnabled: true,
                                myLocationButtonEnabled: true,
                                zoomControlsEnabled: true,
                                mapToolbarEnabled: true,
                                compassEnabled: true,
                              ),
                            ),
                          )
                        : const Center(
                            child: CircularProgressIndicator(),
                          ),
                    if (provider.isLoading)
                      Container(
                        color: Colors.black.withOpacity(0.3),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    Positioned(
                      right: 16,
                      bottom: provider.selectedLocation != null ? 120 : 16,
                      child: FloatingActionButton(
                        backgroundColor: violet3F9D,
                        onPressed: provider.getCurrentLocation,
                        child:
                            const Icon(Icons.my_location, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
