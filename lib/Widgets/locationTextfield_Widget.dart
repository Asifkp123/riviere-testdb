import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Constants/fontSize.dart';
import '../Constants/myColors.dart';
import '../Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';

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
