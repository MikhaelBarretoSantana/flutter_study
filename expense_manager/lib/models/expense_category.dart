class ExpenseCategory {
  final String id;
  final String name;
  final bool isDefault;

  ExpenseCategory({
    required this.id,
    required this.name,
    this.isDefault = false,
  });
}