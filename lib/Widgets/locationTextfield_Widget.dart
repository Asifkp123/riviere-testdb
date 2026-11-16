import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

import '../Constants/fontSize.dart';
import '../Constants/myColors.dart';
import '../Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import 'package:riviere/GoogleMapLocation/locationPicker.dart';
import 'package:riviere/GoogleMapLocation/locationPickerWeb.dart';
import 'package:riviere/GoogleMapLocation/dgis_location_picker_export.dart';

// ============================================================================
// ORIGINAL UNTOUCHED IMPLEMENTATION (COMMENTED OUT FOR EASY REVERT)
// To revert back: uncomment this original class and comment out the duplicate below.
// ============================================================================
/*
class LocationTextfield_Widget extends StatelessWidget {
  final TextEditingController? controller;
  final VoidCallback? onPressed;
  final VoidCallback? onMapPressed;
  final VoidCallback? onLinkPressed;
  final bool? readOnly;
  final String? Function(String?) validator;
  final FocusNode? focusNode;
  final bool openExternalLink;
  final bool showLinkIcon;
  final IconData linkIcon;
  final double? latitude;
  final double? longitude;
  final Function(LatLng location, String address, String streetName)? onLocationPicked;

  LocationTextfield_Widget({
    super.key,
    this.controller,
    this.onPressed,
    this.onMapPressed,
    this.onLinkPressed,
    this.readOnly = false,
    required this.validator,
    this.focusNode,
    this.openExternalLink = false,
    this.showLinkIcon = false,
    this.linkIcon = Icons.link,
    this.latitude,
    this.longitude,
    this.onLocationPicked,
  });

  void _openGoogleMaps(BuildContext context) {
    if (onLinkPressed != null) {
      onLinkPressed!();
      return;
    }

    final text = controller?.text.trim() ?? '';
    final lat = latitude;
    final lng = longitude;

    if (isGoogleMapsUrl(text)) {
      openGoogleMapsLocation(text);
    } else if (lat != null && lng != null && lat != 0 && lng != 0) {
      openGoogleMapsLocation('$lat,$lng');
    } else {
      final parsed = parseLatLngFromUrlOrText(text);
      if (parsed != null) {
        openGoogleMapsLocation('${parsed.latitude},${parsed.longitude}');
      } else if (text.isNotEmpty) {
        openGoogleMapsLocation(text);
      } else {
        showToast("No location assigned yet");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = controller?.text.trim() ?? '';
    final isMapLink = isGoogleMapsUrl(text);
    final mapAction = onMapPressed ?? onPressed;
    final shouldShowLink = showLinkIcon || (openExternalLink && isMapLink);

    return TextFormField(
      focusNode: focusNode,
      onTap: () {
        if (openExternalLink && isMapLink) {
          openGoogleMapsLocation(text);
        } else if (mapAction != null) {
          mapAction();
        }
      },
      readOnly: readOnly!,
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(),
      style: GoogleFonts.poppins(
        textStyle: TextStyle(
          fontSize: font14,
          color: black0000,
        ),
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: whiteFFFF,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: whiteFFFF),
        ),
        suffixIcon: shouldShowLink
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      linkIcon,
                      color: const Color(0xFF3F9DD1),
                      size: 20,
                    ),
                    tooltip: "Open link in Google Maps",
                    onPressed: () => _openGoogleMaps(context),
                  ),
                  IconButton(
                    icon: Image.asset(
                      'assets/mapButton.png',
                      scale: 3.5,
                    ),
                    tooltip: "Pick location on map",
                    onPressed: mapAction,
                  ),
                ],
              )
            : IconButton(
                icon: Image.asset(
                  'assets/mapButton.png',
                  scale: 3.5,
                ),
                tooltip: "Pick location on map",
                onPressed: mapAction,
              ),
      ),
      validator: validator,
    );
  }
}
*/

// ============================================================================
// NEW ENHANCED IMPLEMENTATION (WITH GOOGLE MAPS / 2GIS PROVIDER SELECTOR)
// Default selection: 2GIS.
// To revert: comment out this implementation and uncomment the original above.
// ============================================================================

enum MapProviderType { google, dgis }

class LocationTextfield_Widget extends StatefulWidget {
  final TextEditingController? controller;
  final VoidCallback? onPressed;
  final VoidCallback? onMapPressed;
  final VoidCallback? onLinkPressed;
  final bool? readOnly;
  final String? Function(String?) validator;
  final FocusNode? focusNode;
  final bool openExternalLink;
  final bool showLinkIcon;
  final IconData linkIcon;
  final double? latitude;
  final double? longitude;
  final String? hint;
  final Function(LatLng location, String address, String streetName)? onLocationPicked;

  const LocationTextfield_Widget({
    super.key,
    this.controller,
    this.onPressed,
    this.onMapPressed,
    this.onLinkPressed,
    this.readOnly = false,
    required this.validator,
    this.focusNode,
    this.openExternalLink = false,
    this.showLinkIcon = false,
    this.linkIcon = Icons.link,
    this.latitude,
    this.longitude,
    this.hint,
    this.onLocationPicked,
  });

  @override
  State<LocationTextfield_Widget> createState() => _LocationTextfield_WidgetState();
}

class _LocationTextfield_WidgetState extends State<LocationTextfield_Widget> {
  // 2GIS is the default selection as required
  MapProviderType _selectedProvider = MapProviderType.dgis;

  void _openExternalLocation(BuildContext context) {
    if (widget.onLinkPressed != null) {
      widget.onLinkPressed!();
      return;
    }

    final text = widget.controller?.text.trim() ?? '';
    final lat = widget.latitude;
    final lng = widget.longitude;

    if (_selectedProvider == MapProviderType.dgis) {
      // 2GIS redirection: open 2GIS app if installed, or fallback to browser
      if ((lat != null && lng != null && lat != 0 && lng != 0) || text.isNotEmpty) {
        openDgisLocation(text, latitude: lat, longitude: lng);
      } else {
        showToast("No location assigned yet");
      }
    } else {
      // Google Maps redirection
      if (isGoogleMapsUrl(text)) {
        openGoogleMapsLocation(text);
      } else if (lat != null && lng != null && lat != 0 && lng != 0) {
        openGoogleMapsLocation('$lat,$lng');
      } else {
        final parsed = parseLatLngFromUrlOrText(text);
        if (parsed != null) {
          openGoogleMapsLocation('${parsed.latitude},${parsed.longitude}');
        } else if (text.isNotEmpty) {
          openGoogleMapsLocation(text);
        } else {
          showToast("No location assigned yet");
        }
      }
    }
  }

  LatLng? _resolveInitialLocation() {
    if (widget.latitude != null &&
        widget.longitude != null &&
        widget.latitude != 0 &&
        widget.longitude != 0) {
      return LatLng(widget.latitude!, widget.longitude!);
    }
    final text = widget.controller?.text.trim() ?? '';
    return parseLatLngFromUrlOrText(text);
  }

  void _openMap(BuildContext context) {
    if (_selectedProvider == MapProviderType.dgis) {
      // Open 2GIS Picker
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DgisDetailedMapScreen(
            initialLocation: _resolveInitialLocation(),
            initialAddress: widget.controller?.text,
            onLocationPicked: (location, address, street) {
              if (widget.onLocationPicked != null) {
                widget.onLocationPicked!(location, address, street);
              }
              if (widget.controller != null) {
                widget.controller!.text = address;
              }
            },
          ),
        ),
      );
    } else {
      // Open Google Maps Picker
      if (widget.onMapPressed != null) {
        widget.onMapPressed!();
      } else if (widget.onPressed != null) {
        widget.onPressed!();
      } else {
        if (kIsWeb) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailedMapWebScreen(
                onLocationPicked: (location, address) {
                  if (widget.onLocationPicked != null) {
                    widget.onLocationPicked!(location, address, '');
                  } else {
                    if (widget.controller != null) {
                      widget.controller!.text = address;
                    }
                    Navigator.pop(context);
                  }
                },
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailedMapScreen(
                initialLocation: _resolveInitialLocation(),
                initialAddress: widget.controller?.text,
                onLocationPicked: (location, address, street) {
                  if (widget.onLocationPicked != null) {
                    widget.onLocationPicked!(location, address, street);
                  } else {
                    if (widget.controller != null) {
                      widget.controller!.text = address;
                    }
                    Navigator.pop(context);
                  }
                },
              ),
            ),
          );
        }
      }
    }
  }

  Widget _buildProviderSelector() {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F2F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSegment(
            type: MapProviderType.google,
            label: 'G Map',
          ),
          const SizedBox(width: 2),
          _buildSegment(
            type: MapProviderType.dgis,
            label: '2GIS',
          ),
        ],
      ),
    );
  }

  Widget _buildSegment({required MapProviderType type, required String label}) {
    final isSelected = _selectedProvider == type;
    return GestureDetector(
      onTap: () {
        if (_selectedProvider != type) {
          setState(() {
            _selectedProvider = type;
          });
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F9DD1) : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF3F9DD1).withValues(alpha: 0.25),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10.5,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.controller?.text.trim() ?? '';
    final isMapLink = isGoogleMapsUrl(text);
    final shouldShowLink = widget.showLinkIcon || (widget.openExternalLink && isMapLink);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text field for location
        Expanded(
          child: TextFormField(
            focusNode: widget.focusNode,
            onTap: () {
              if (widget.openExternalLink && isMapLink) {
                _openExternalLocation(context);
              } else {
                _openMap(context);
              }
            },
            readOnly: widget.readOnly ?? false,
            controller: widget.controller,
            keyboardType: const TextInputType.numberWithOptions(),
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: font14,
                color: black0000,
              ),
            ),
            decoration: InputDecoration(
              hintText: widget.hint ?? 'Enter Location',
              hintStyle: GoogleFonts.poppins(
                fontSize: font14,
                color: Colors.grey[400],
              ),
              filled: true,
              fillColor: whiteFFFF,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: whiteFFFF),
              ),
              suffixIcon: shouldShowLink
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            widget.linkIcon,
                            color: const Color(0xFF3F9DD1),
                            size: 20,
                          ),
                          tooltip: _selectedProvider == MapProviderType.dgis
                              ? "Open location in 2GIS"
                              : "Open location in Google Maps",
                          onPressed: () => _openExternalLocation(context),
                        ),
                        IconButton(
                          icon: Image.asset(
                            'assets/mapButton.png',
                            scale: 3.5,
                          ),
                          tooltip: "Pick location on map",
                          onPressed: () => _openMap(context),
                        ),
                      ],
                    )
                  : IconButton(
                      icon: Image.asset(
                        'assets/mapButton.png',
                        scale: 3.5,
                      ),
                      tooltip: "Pick location on map",
                      onPressed: () => _openMap(context),
                    ),
            ),
            validator: widget.validator,
          ),
        ),

        const SizedBox(width: 6),

        // Map provider selector [ Google Maps | 2GIS ]
        _buildProviderSelector(),
      ],
    );
  }
}
