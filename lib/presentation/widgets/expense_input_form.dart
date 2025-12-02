import 'package:basic_expense_tracker_app/presentation/manager/cubit/expense_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/expense.dart';

class ExpenseInputForm extends StatefulWidget {
  const ExpenseInputForm({super.key});

  @override
  State<ExpenseInputForm> createState() => _ExpenseInputFormState();
}

class _ExpenseInputFormState extends State<ExpenseInputForm> {
  final TextEditingController _amountController = TextEditingController();
  ExpenseCategory? _selectedCategory;
  final Uuid _uuid = const Uuid();

  void _submitExpense() {
    final amount = double.tryParse(_amountController.text);

    if (amount == null || _selectedCategory == null || amount <= 0) {
      // Basic validation feedback
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount and select a category.'),
        ),
      );
      return;
    }

    context.read<ExpenseCubit>().createExpense(amount, _selectedCategory!);

    // Clear form after successful submission
    _amountController.clear();
    setState(() {
      _selectedCategory = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Amount Input
            Text('Amount', style: Theme.of(context).textTheme.bodySmall),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                prefixText: '\$',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Category Dropdown
            Text('Category', style: Theme.of(context).textTheme.bodySmall),
            DropdownButtonFormField<ExpenseCategory>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                hintText: 'Select',
                border: OutlineInputBorder(),

                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
              ),
              items: ExpenseCategory.values.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category.name.capitalize()),
                );
              }).toList(),
              dropdownColor: Colors.white,

              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 24),

            // Add Expense Button
            ElevatedButton.icon(
              onPressed: _submitExpense,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Add Expense', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

// Extension to capitalize the first letter for display
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
