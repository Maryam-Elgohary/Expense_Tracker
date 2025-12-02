import 'package:basic_expense_tracker_app/presentation/manager/cubit/expense_cubit.dart';
import 'package:basic_expense_tracker_app/presentation/screens/expense_tracker_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/expense_repository_impl.dart';
import 'domain/repositories/expense_repository.dart';
import 'domain/usecases/add_expense.dart';
import 'domain/usecases/get_expenses.dart';

// --- NEW main() FUNCTION ---
void main() {
  // Now, we simply run the root MyApp widget.
  runApp(const MyApp());
}

// --- NEW MyApp WIDGET ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Dependency Initialization (The same logic moved here)
    final ExpenseRepository repository = ExpenseRepositoryImpl();
    final GetExpenses getExpenses = GetExpenses(repository);
    final AddExpense addExpense = AddExpense(repository);

    // 2. Return the ExpenseTrackerApp, passing the initialized dependencies.
    return ExpenseTrackerApp(getExpenses: getExpenses, addExpense: addExpense);
  }
}

// --- ORIGINAL ExpenseTrackerApp (Remains the same) ---
class ExpenseTrackerApp extends StatelessWidget {
  final GetExpenses getExpenses;
  final AddExpense addExpense;

  const ExpenseTrackerApp({
    super.key,
    required this.getExpenses,
    required this.addExpense,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        // Match the button style from the image
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1E88E5), // A nice blue
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: BlocProvider(
        // Inject use cases into the Cubit
        create: (_) =>
            ExpenseCubit(getExpenses: getExpenses, addExpense: addExpense),
        child: const ExpenseTrackerPage(),
      ),
    );
  }
}
