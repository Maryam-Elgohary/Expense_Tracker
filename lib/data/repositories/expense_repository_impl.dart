import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart'; // Add 'uuid' package to pubspec.yaml

import '../../core/error/failures.dart';
import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  // In-memory list acting as a local data source
  final List<Expense> _expenses = [];
  final Uuid _uuid = Uuid();

  // For demonstration, pre-populate with the data from the image
  ExpenseRepositoryImpl() {
    _expenses.addAll([]);
  }

  @override
  Future<Either<Failure, void>> addExpense(Expense expense) async {
    try {
      // Simulate adding to a database
      await Future.delayed(const Duration(milliseconds: 100));
      _expenses.add(expense);
      return const Right(null);
    } catch (e) {
      return Left(LocalDatabaseFailure());
    }
  }

  @override
  Future<Either<Failure, List<Expense>>> getExpenses() async {
    try {
      // Simulate fetching from a database
      await Future.delayed(const Duration(milliseconds: 100));
      return Right(List.from(_expenses.reversed)); // Return newest first
    } catch (e) {
      return Left(LocalDatabaseFailure());
    }
  }
}
