void main() {
  String s = "2026 - 05 - 16  09:54:30";
  print(s.replaceAll(' - ', '-'));
  try {
    print(DateTime.parse(s.replaceAll(' - ', '-')));
  } catch (e) {
    print("Error 1: $e");
  }

  try {
    print(DateTime.parse(s.replaceAll(' - ', '-').replaceAll('  ', ' ')));
  } catch (e) {
    print("Error 2: $e");
  }
}
