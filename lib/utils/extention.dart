extension DayShortener on String {
  String toShortDays() {
    const Map<String, String> dayMap = {
      "Monday": "Mon",
      "Tuesday": "Tue",
      "Wednesday": "Wed",
      "Thursday": "Thu",
      "Friday": "Fri",
      "Saturday": "Sat",
      "Sunday": "Sun",
    };

    String value = replaceAll("[", "").replaceAll("]", "").trim();

    if (!value.contains(",")) return value;

    List<String> days = value.split(",").map((e) => e.trim()).toList();

    bool allValid = days.every((d) => dayMap.containsKey(d));

    if (!allValid) return value;

    return days.map((d) => dayMap[d]!).join(", ");
  }
}