import 'package:basic_expense_tracker_app/domain/entities/expense.dart';
import 'package:basic_expense_tracker_app/domain/usecases/add_expense.dart';
import 'package:basic_expense_tracker_app/domain/usecases/get_expenses.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';


part 'expense_state.dart';

class ExpenseCubit extends Cubit<ExpenseState> {
  final GetExpenses getExpenses;
  final AddExpense addExpense;

  ExpenseCubit({required this.getExpenses, required this.addExpense})
    : super(ExpenseInitial());

  Future<void> loadExpenses() async {
    emit(ExpenseLoading());
    final failureOrExpenses = await getExpenses.call();
    failureOrExpenses.fold(
      (failure) => emit(const ExpenseError(message: 'Failed to load expenses')),
      (expenses) => emit(ExpenseLoaded(expenses: expenses)),
    );
  }

  Future<void> createExpense(double amount, ExpenseCategory category) async {
    // Only proceed if we have a valid loaded state
    if (state is! ExpenseLoaded) {
      emit(
        const ExpenseError(message: 'Cannot add expense: state is not loaded.'),
      );
      return;
    }

    final newExpense = Expense(
      id: DateTime.now().toString(), // Simple ID for now
      amount: amount,
      category: category,
      date: DateTime.now(),
    );

    final failureOrSuccess = await addExpense.call(newExpense);

    // If successful, re-load the expenses to update the list
    failureOrSuccess.fold(
      (failure) => emit(const ExpenseError(message: 'Failed to add expense')),
      (_) => loadExpenses(), // Reload to update UI
    );
  }
}
