// extension DayShortener on String {
//   String toShortDays() {
//     const Map<String, String> dayMap = {
//       "monday": "Mon",
//       "tuesday": "Tue",
//       "wednesday": "Wed",
//       "thursday": "Thu",
//       "friday": "Fri",
//       "saturday": "Sat",
//       "sunday": "Sun",
//     };
//
//     String value = replaceAll("[", "").replaceAll("]", "").trim();
//
//     List<String> days = value.split(",").map((e) => e.trim()).toList();
//
//     // If only one day → return full name
//     if (days.length == 1) {
//       String day = days.first;
//       return day[0].toUpperCase() + day.substring(1).toLowerCase();
//     }
//
//     bool allValid = days.every((d) => dayMap.containsKey(d.toLowerCase()));
//
//     if (!allValid) return value;
//
//     return days.map((d) => dayMap[d.toLowerCase()]!).join(", ");
//   }
// }


extension DayShortener on String {
  String toShortDays() {
    const Map<String, String> dayMap = {
      "monday": "Mon",
      "tuesday": "Tue",
      "wednesday": "Wed",
      "thursday": "Thu",
      "friday": "Fri",
      "saturday": "Sat",
      "sunday": "Sun",
    };

    String value = replaceAll("[", "").replaceAll("]", "").trim();

    if (value.isEmpty) return "";

    List<String> days = value.split(",").map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

    if (days.isEmpty) return "";

    if (days.length == 1) {
      String day = days.first;
      return day[0].toUpperCase() + day.substring(1).toLowerCase();
    }

    bool allValid = days.every((d) => dayMap.containsKey(d.toLowerCase()));
    if (!allValid) return value;

    return days.map((d) => dayMap[d.toLowerCase()]!).join(", ");
  }
}
