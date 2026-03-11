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

    if (!contains(",")) return this;

    List<String> days = split(",").map((e) => e.trim()).toList();

    bool allDaysValid = days.every((day) => dayMap.containsKey(day));

    if (!allDaysValid) return this;

    return days.map((day) => dayMap[day]!).join(", ");
  }
}