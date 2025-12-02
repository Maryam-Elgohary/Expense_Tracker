import 'package:basic_expense_tracker_app/presentation/manager/cubit/expense_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/expense_input_form.dart';
import '../widgets/expense_list.dart';

class ExpenseTrackerPage extends StatelessWidget {
  const ExpenseTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Initiate loading on first build
    context.read<ExpenseCubit>().loadExpenses();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // 1. Input Form (Matches the design image)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: ExpenseInputForm(),
          ),

          // Separator
          const Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
          const SizedBox(height: 16),

          // 2. Expense List (Using BlocBuilder to react to state changes)
          Expanded(
            child: BlocBuilder<ExpenseCubit, ExpenseState>(
              builder: (context, state) {
                if (state is ExpenseLoading || state is ExpenseInitial) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ExpenseError) {
                  return Center(child: Text(state.message));
                } else if (state is ExpenseLoaded) {
                  return ExpenseList(expenses: state.expenses);
                }
                return const Center(child: Text('Unknown state'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
