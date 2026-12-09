import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktik/expense_model.dart';

Expense _expense(int id, int amount) => Expense(
  id: id,
  title: 'Pengeluaran $id',
  amount: amount,
  createdAt: DateTime(2026, 12, 9),
);

void main() {
  test('total changes when expenses are added and removed', () {
    final expenses = <Expense>[_expense(1, 10000), _expense(2, 25000)];
    expect(calculateTotalExpenses(expenses), 35000);

    expenses.add(_expense(3, 5000));
    expect(calculateTotalExpenses(expenses), 40000);

    expenses.removeWhere((expense) => expense.id == 1);
    expect(calculateTotalExpenses(expenses), 30000);
  });
}
