import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'expense_model.dart';

class HalamanTambahPengeluaranBaru extends StatefulWidget {
  const HalamanTambahPengeluaranBaru({
    required this.onSave,
    super.key,
  });

  final ValueChanged<Expense> onSave;

  @override
  State<HalamanTambahPengeluaranBaru> createState() =>
      _HalamanTambahPengeluaranBaruState();
}

class _HalamanTambahPengeluaranBaruState
    extends State<HalamanTambahPengeluaranBaru> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final expense = Expense(
      id: DateTime.now().microsecondsSinceEpoch,
      title: _nameController.text.trim(),
      amount: int.parse(_amountController.text.replaceAll('.', '')),
      createdAt: DateTime.now(),
    );
    widget.onSave(expense);
    _nameController.clear();
    _amountController.clear();
    _formKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Text(
                'Catat transaksi',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                'Isi detail pengeluaranmu.',
                style: TextStyle(color: mutedColor(context)),
              ),
              const SizedBox(height: 24),
              _FieldLabel(
                text: 'Nama pengeluaran',
              ),
              const SizedBox(height: 8),
              TextFormField(
                key: const Key('expense-name-field'),
                controller: _nameController,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Contoh: Makan siang',
                  prefixIcon: const Icon(Icons.edit_note_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama pengeluaran wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              const _FieldLabel(text: 'Nominal'),
              const SizedBox(height: 8),
              TextFormField(
                key: const Key('expense-amount-field'),
                controller: _amountController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: 'Masukkan nominal',
                  prefixText: 'Rp  ',
                  prefixIcon: const Icon(Icons.payments_outlined),
                ),
                validator: (value) {
                  final amount = int.tryParse(value ?? '');
                  if (amount == null || amount <= 0) {
                    return 'Masukkan nominal lebih dari 0.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 28),
              SizedBox(
                height: 52,
                child: FilledButton(
                  key: const Key('save-expense-button'),
                  onPressed: _save,
                  child: const Text('Simpan pengeluaran'),
                ),
              ),
            ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
  );
}
