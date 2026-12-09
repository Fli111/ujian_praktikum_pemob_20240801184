import 'package:flutter/material.dart';

class Expense {
  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.createdAt,
    this.isSimulated = false,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    final idValue = json['id'];
    final id = idValue is num ? idValue.toInt() : int.tryParse('$idValue');
    final title = json['title'];
    if (id == null || title is! String) {
      throw const FormatException('Data pengeluaran tidak valid.');
    }

    final amountValue = json['amount'];
    final hasAmount = amountValue is num;
    return Expense(
      id: id,
      title: title,
      amount: hasAmount ? amountValue.toInt() : id * 10000,
      createdAt: DateTime.tryParse('${json['createdAt']}') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      isSimulated: json['isSimulated'] == true || !hasAmount,
    );
  }

  final int id;
  final String title;
  final int amount;
  final DateTime createdAt;
  final bool isSimulated;

  String get name => title;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'amount': amount,
    'createdAt': createdAt.toIso8601String(),
    'isSimulated': isSimulated,
  };
}

double _numberOrZero(Object? value) => value is num ? value.toDouble() : 0;

int calculateTotalExpenses(Iterable<Expense> expenses) =>
    expenses.fold(0, (total, expense) => total + expense.amount);

class AppColors {
  static const indigo = Color(0xFF3F51B5);
  static const teal = indigo;
  static const mint = Color(0xFFE8EAF6);
  static const background = Color(0xFFF6F7FB);
  static const border = Color(0xFFE5E7EF);
  static const muted = Color(0xFF71758A);
}

Color mutedColor(BuildContext context) =>
    Theme.of(context).colorScheme.onSurfaceVariant;

String formatRupiah(int amount) {
  final grouped = amount.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => '.',
  );
  return 'Rp $grouped';
}

String formatExpenseDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
