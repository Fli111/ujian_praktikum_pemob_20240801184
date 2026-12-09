import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktik/expense_model.dart';

void main() {
  test('fromJson uses simulated amount when source has no amount', () {
    final expense = Expense.fromJson({
      'id': 5,
      'title': 'Makan siang',
    });

    expect(expense.id, 5);
    expect(expense.title, 'Makan siang');
    expect(expense.amount, 50000);
    expect(expense.isSimulated, isTrue);
  });

  test('fromJson preserves supplied amount and coordinates', () {
    final expense = Expense.fromJson({
      'id': 7,
      'title': 'Transportasi',
      'amount': 25000,
      'latitude': -6.1754,
      'longitude': 106.8272,
    });

    expect(expense.amount, 25000);
    expect(expense.isSimulated, isFalse);
    expect(Expense.fromJson(expense.toJson()).toJson(), expense.toJson());
  });
}
