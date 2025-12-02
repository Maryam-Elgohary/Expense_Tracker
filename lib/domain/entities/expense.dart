enum ExpenseCategory {
  food,
  transport,
  shopping,
  utilities,
  entertainment,
  others,
}

class Expense {
  final String id;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
  });
}
