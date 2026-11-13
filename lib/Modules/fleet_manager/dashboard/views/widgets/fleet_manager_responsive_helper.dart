import 'package:flutter/material.dart';

/// Centralized responsive breakpoints and helper utilities for the Fleet Manager module.
/// Provides consistent detection for Desktop, Tablet, and Mobile across Web, Android, and iOS.
class FleetResponsive {
  /// Breakpoint between Mobile and Tablet
  static const double mobileBreakpoint = 650.0;

  /// Breakpoint between Tablet and Desktop
  static const double desktopBreakpoint = 1024.0;

  /// Returns true if the screen width is less than [mobileBreakpoint]
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;

  /// Returns true if the screen width is between [mobileBreakpoint] and [desktopBreakpoint]
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < desktopBreakpoint;
  }

  /// Returns true if the screen width is greater than or equal to [desktopBreakpoint]
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= desktopBreakpoint;

  /// Width-based check helper for LayoutBuilder
  static bool isMobileWidth(double width) => width < mobileBreakpoint;
  static bool isTabletWidth(double width) =>
      width >= mobileBreakpoint && width < desktopBreakpoint;
  static bool isDesktopWidth(double width) => width >= desktopBreakpoint;
}

