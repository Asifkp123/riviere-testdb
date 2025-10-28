# Reusable Navigation Bar Documentation

## Overview
The `ReusableNavigationBar` is a flexible, customizable navigation bar widget that can be used across different pages in your Flutter application. It supports custom colors, selected page highlighting, badges, and various styling options.

## Files Created

### 1. `reusable_navigation_bar.dart`
Contains the main `ReusableNavigationBar` widget and supporting classes:
- `NavigationItem` class for defining navigation items
- `ReusableNavigationBar` widget for the main navigation bar
- `CustomerCareNavigationItems` factory class for predefined navigation items

### 2. `appbarWithblue.dart` (Updated)
Updated to use the reusable navigation bar with Customer Care specific styling.

### 3. `navigation_bar_examples.dart`
Contains usage examples for different scenarios.

## Usage

### Basic Usage

```dart
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/appbarWidget/reusable_navigation_bar.dart';

ReusableNavigationBar(
  backgroundColor: Colors.blue,
  selectedItemColor: Colors.white,
  unselectedItemColor: Colors.white70,
  textColor: Colors.white,
  brandName: "My App",
  selectedPage: "Activities", // This will highlight the Activities item
  navigationItems: [
    NavigationItem(
      label: "Activities",
      icon: Icons.description_outlined,
      onTap: () => print("Activities tapped"),
    ),
    NavigationItem(
      label: "Pending Task",
      icon: Icons.assignment_outlined,
      onTap: () => print("Pending Task tapped"),
      showBadge: true,
      badgeCount: 5, // Shows a red badge with count
    ),
  ],
)
```

### Using Predefined Customer Care Navigation

```dart
// Use the existing appbarWithblue with selected page
appbarWithblue(selectedPage: "Activities")

// Or use the reusable bar directly with Customer Care items
ReusableNavigationBar(
  backgroundColor: const Color(0xFF122CB1),
  selectedItemColor: Colors.white,
  unselectedItemColor: Colors.white70,
  textColor: Colors.white,
  brandName: "Rivière",
  selectedPage: "Activities",
  backgroundImage: const DecorationImage(
    image: AssetImage("assets/waterImageAppBar.png"),
    fit: BoxFit.fill,
  ),
  navigationItems: CustomerCareNavigationItems.getDefaultItems(context),
)
```

## Parameters

### ReusableNavigationBar Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `backgroundColor` | `Color` | ✅ | Background color of the navigation bar |
| `selectedItemColor` | `Color` | ❌ | Color for selected navigation item (default: white) |
| `unselectedItemColor` | `Color` | ❌ | Color for unselected navigation items (default: white70) |
| `textColor` | `Color` | ❌ | Text color for brand name (default: white) |
| `brandName` | `String?` | ❌ | Brand name to display on the left (default: "Rivière") |
| `brandTextStyle` | `TextStyle?` | ❌ | Custom text style for brand name |
| `selectedPage` | `String?` | ❌ | Name of the currently selected page |
| `navigationItems` | `List<NavigationItem>` | ✅ | List of navigation items to display |
| `padding` | `EdgeInsetsGeometry?` | ❌ | Padding around the navigation bar content |
| `height` | `double?` | ❌ | Height of the navigation bar |
| `backgroundImage` | `DecorationImage?` | ❌ | Background image for the navigation bar |

### NavigationItem Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `label` | `String` | ✅ | Text label for the navigation item |
| `icon` | `IconData` | ✅ | Icon for the navigation item |
| `onTap` | `VoidCallback` | ✅ | Function to call when item is tapped |
| `showBadge` | `bool` | ❌ | Whether to show a badge (default: false) |
| `badgeCount` | `int?` | ❌ | Number to display in the badge |
| `badgeText` | `String?` | ❌ | Custom text to display in the badge |

## Examples

### 1. Simple Navigation Bar
```dart
ReusableNavigationBar(
  backgroundColor: Colors.blue,
  selectedPage: "Home",
  navigationItems: [
    NavigationItem(
      label: "Home",
      icon: Icons.home,
      onTap: () => Navigator.pushNamed(context, '/home'),
    ),
    NavigationItem(
      label: "Settings",
      icon: Icons.settings,
      onTap: () => Navigator.pushNamed(context, '/settings'),
    ),
  ],
)
```

### 2. Navigation Bar with Badges
```dart
ReusableNavigationBar(
  backgroundColor: Colors.purple,
  selectedItemColor: Colors.yellow,
  selectedPage: "Messages",
  navigationItems: [
    NavigationItem(
      label: "Messages",
      icon: Icons.message,
      onTap: () => print("Messages"),
      showBadge: true,
      badgeCount: 3,
    ),
    NavigationItem(
      label: "Notifications",
      icon: Icons.notifications,
      onTap: () => print("Notifications"),
      showBadge: true,
      badgeText: "NEW",
    ),
  ],
)
```

### 3. Custom Styled Navigation Bar
```dart
ReusableNavigationBar(
  backgroundColor: Colors.grey[900]!,
  selectedItemColor: Colors.orange,
  unselectedItemColor: Colors.grey[400]!,
  textColor: Colors.white,
  brandName: "My Custom App",
  brandTextStyle: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    fontFamily: 'serif',
  ),
  selectedPage: "Dashboard",
  height: 80,
  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
  navigationItems: customNavigationItems,
)
```

## Integration in Pages

### Method 1: Using appbarWithblue (Recommended for Customer Care)
```dart
class ActivitiesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          appbarWithblue(selectedPage: "Activities"),
          Expanded(
            child: YourPageContent(),
          ),
        ],
      ),
    );
  }
}
```

### Method 2: Using ReusableNavigationBar directly
```dart
class CustomPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ReusableNavigationBar(
            backgroundColor: Colors.blue,
            selectedPage: "Custom Page",
            navigationItems: yourCustomItems,
          ),
          Expanded(
            child: YourPageContent(),
          ),
        ],
      ),
    );
  }
}
```

## Benefits

1. **Reusability**: Use the same navigation bar across different pages
2. **Customization**: Customize colors, styling, and behavior
3. **Selected State**: Automatically highlight the selected page
4. **Badge Support**: Show notification badges on navigation items
5. **Responsive**: Adapts to different screen sizes
6. **Consistent**: Maintains consistent navigation experience across the app

## Migration Guide

If you're migrating from the old navigation bar:

1. Replace the old navigation bar widget with `ReusableNavigationBar`
2. Define your navigation items using `NavigationItem` class
3. Pass the `selectedPage` parameter to highlight the current page
4. Customize colors and styling as needed

## Best Practices

1. Always pass the `selectedPage` parameter to highlight the current page
2. Use consistent colors across your app for better UX
3. Keep navigation item labels short and clear
4. Use appropriate icons that match the functionality
5. Consider using badges for important notifications
6. Test the navigation bar on different screen sizes






















