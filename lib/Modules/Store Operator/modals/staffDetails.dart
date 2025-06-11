class StaffMember {
  final String name;
  final String phone;
  final String role;

  StaffMember({
    required this.name,
    required this.phone,
    required this.role,
  });
}
class ProductSummary {
  final String name;
  final int loaded;
  final int unloaded;

  ProductSummary({required this.name, required this.loaded, required this.unloaded});
}