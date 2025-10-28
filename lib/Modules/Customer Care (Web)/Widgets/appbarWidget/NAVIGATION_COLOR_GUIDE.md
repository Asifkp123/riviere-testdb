# NavigationRowWidget Color Guide

## Overview
The `NavigationRowWidget` supports different color schemes based on the `from` parameter.

## Color Schemes

### 1. **Home Mode** (`from: "home"`)

#### Background:
- **Color**: Blue (`#122CB1`)
- **Image**: Water image background (`assets/waterImageAppBar.png`)

#### Navigation Items:
- **All Labels**: White
- **All Icons**: White
- **Selected Item**: White (same as unselected)
- **Unselected Item**: White

**Use Case**: Main home page with blue water background

```dart
NavigationRowWidget(
  from: "home",
  selectedPage: "Activities",
  // ... other properties
)
```

### 2. **Table Mode** (`from: "Table"`)

#### Background:
- **Color**: White
- **Image**: None

#### Navigation Items:
- **Selected Label**: Blue
- **Selected Icon**: Blue
- **Unselected Label**: Grey
- **Unselected Icon**: Grey

**Use Case**: Dashboard pages with white background where selected item needs to stand out

```dart
NavigationRowWidget(
  from: "Table",
  selectedPage: "Activities",
  // ... other properties
)
```

### 3. **Default Mode** (any other value or null)

#### Background:
- **Color**: Uses `backgroundColor` parameter
- **Image**: None

#### Navigation Items:
- **Selected**: Uses `selectedItemColor` parameter
- **Unselected**: Uses `unselectedItemColor` parameter

**Use Case**: Custom implementations with specific color requirements

```dart
NavigationRowWidget(
  from: "custom",
  backgroundColor: Colors.purple,
  selectedItemColor: Colors.yellow,
  unselectedItemColor: Colors.white,
  selectedPage: "Activities",
  // ... other properties
)
```

## Complete Examples

### Example 1: Home Mode
```dart
const SizedBox(
  height: 60,
  child: NavigationRowWidget(
    from: "home",
    selectedPage: "Activities",
    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
  ),
)
```

**Result**:
- Blue background with water image
- All navigation items are white
- Selected item has bold font weight

### Example 2: Table Mode
```dart
const SizedBox(
  height: 60,
  child: NavigationRowWidget(
    from: "Table",
    selectedPage: "Pending Task",
    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
  ),
)
```

**Result**:
- White background
- Selected item (Pending Task) is blue
- Unselected items are grey
- Selected item has bold font weight

## Visual Comparison

### Home Mode
```
┌────────────────────────────────────────────────────────┐
│  [Blue Background with Water Image]                     │
│  🏠 Activities  📋 Pending Task  💬 Chats  👥 Customers │
│  (all white)   (all white)      (all white)(all white) │
└────────────────────────────────────────────────────────┘
```

### Table Mode (with "Activities" selected)
```
┌────────────────────────────────────────────────────────┐
│  [White Background]                                     │
│  🏠 Activities  📋 Pending Task  💬 Chats  👥 Customers │
│  (blue bold)   (grey)           (grey)     (grey)      │
└────────────────────────────────────────────────────────┘
```

## Parameters Reference

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `from` | `String?` | ❌ | Determines the color scheme ("home", "Table", or custom) |
| `backgroundColor` | `Color` | ✅ | Fallback background color (used when from is not "home" or "Table") |
| `selectedItemColor` | `Color` | ❌ | Fallback color for selected items (default: white) |
| `unselectedItemColor` | `Color` | ❌ | Fallback color for unselected items (default: white70) |
| `textColor` | `Color` | ❌ | Brand text color (default: white) |
| `brandName` | `String?` | ❌ | Brand name to display (default: "Rivière") |
| `selectedPage` | `String?` | ❌ | Name of currently selected page |
| `padding` | `EdgeInsetsGeometry?` | ❌ | Padding around content (default: 20h, 15v) |
| `brandSpacing` | `double?` | ❌ | Space between brand and navigation (default: 40) |
| `height` | `double?` | ❌ | Explicit height for the widget |

## Best Practices

1. **Always wrap in SizedBox** with explicit height:
   ```dart
   SizedBox(
     height: 60,
     child: NavigationRowWidget(...),
   )
   ```

2. **Use "home" for main pages** with blue background
3. **Use "Table" for dashboard/list pages** with white background
4. **Pass explicit `from` parameter** for consistent styling
5. **Set `selectedPage` correctly** to highlight current page

## Migration from Old Implementation

If you're using the old implementation without `from` parameter:

**Before:**
```dart
Container(
  height: 60,
  decoration: BoxDecoration(
    color: Color(0xFF122CB1),
    image: DecorationImage(...),
  ),
  child: NavigationRowWidget(
    backgroundColor: Colors.transparent,
    selectedPage: "Activities",
  ),
)
```

**After:**
```dart
SizedBox(
  height: 60,
  child: NavigationRowWidget(
    from: "home",
    selectedPage: "Activities",
  ),
)
```























