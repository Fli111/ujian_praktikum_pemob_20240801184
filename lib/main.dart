import 'package:flutter/material.dart';

import 'HalamanDetailPengeluaran.dart';
import 'HalamanLaporanDanPengaturan.dart';
import 'HalamanTambahPengeluaranBaru.dart';
import 'HalamanUtama.dart';
import 'expense_model.dart';

void main() {
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatefulWidget {
  const ExpenseApp({super.key});

  @override
  State<ExpenseApp> createState() => _ExpenseAppState();
}

class _ExpenseAppState extends State<ExpenseApp> {
  List<Expense> _expenses = [];
  bool _isStarted = false;
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedTab = 0;

  void _startRecording() {
    setState(() => _isStarted = true);
  }

  void _toggleTheme() {
    setState(
      () => _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light,
    );
  }

  void _saveExpense(Expense expense) {
    setState(() {
      _expenses.insert(0, expense);
      _selectedTab = 0;
    });
    _showMessage('Pengeluaran berhasil disimpan');
  }

  void _deleteExpense(Expense expense) {
    setState(() {
      _expenses.removeWhere((item) => item.id == expense.id);
    });
    _showMessage('Pengeluaran berhasil dihapus');
  }

  void _openDetail(Expense expense) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) =>
            HalamanDetailPengeluaran(
              expense: expense,
              isDark: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
            ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CatatUang - 20240801184',
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      themeMode: _themeMode,
      home: _isStarted
          ? Scaffold(
              appBar: AppBar(
                title: Text(
                  const [
                    'Ringkasan • NIM 20240801184',
                    'Tambah pengeluaran',
                    'Laporan',
                  ][_selectedTab],
                ),
                actions: [
                  IconButton(
                    key: const Key('theme-toggle-button'),
                    tooltip: _themeMode == ThemeMode.light
                        ? 'Mode gelap'
                        : 'Mode terang',
                    onPressed: _toggleTheme,
                    icon: Icon(
                      _themeMode == ThemeMode.light
                          ? Icons.dark_mode_outlined
                          : Icons.light_mode_outlined,
                    ),
                  ),
                ],
              ),
              body: SafeArea(
                child: IndexedStack(
                  index: _selectedTab,
                  children: [
                    HalamanUtama(
                      expenses: _expenses,
                      onExpenseTap: _openDetail,
                      onExpenseDelete: _deleteExpense,
                    ),
                    HalamanTambahPengeluaranBaru(
                      onSave: _saveExpense,
                    ),
                    HalamanLaporanDanPengaturan(
                      expenses: _expenses,
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedTab,
                onDestinationSelected: (index) =>
                    setState(() => _selectedTab = index),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.receipt_long_outlined),
                    selectedIcon: const Icon(Icons.receipt_long),
                    label: 'Ringkasan',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.add_circle_outline),
                    selectedIcon: const Icon(Icons.add_circle),
                    label: 'Tambah',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.insert_chart_outlined),
                    selectedIcon: const Icon(Icons.insert_chart),
                    label: 'Laporan',
                  ),
                ],
              ),
            )
          : SplashPage(
              isDark: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
              onStart: _startRecording,
            ),
    );
  }
}

ThemeData buildAppTheme(Brightness brightness) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.indigo,
    brightness: brightness,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: brightness == Brightness.dark
        ? const Color(0xFF121318)
        : const Color(0xFFF6F7FB),
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.indigo, width: 1.5),
      ),
    ),
  );
}

class SplashPage extends StatelessWidget {
  const SplashPage({
    required this.isDark,
    required this.onToggleTheme,
    required this.onStart,
    super.key,
  });

  final bool isDark;
  final VoidCallback onToggleTheme;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CatatUang'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Mode terang' : 'Mode gelap',
            onPressed: onToggleTheme,
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet,
                      color: AppColors.indigo,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Halo, selamat datang!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: mutedColor(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Uangmu, lebih teratur.',
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w800, height: 1.15),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Catat pengeluaran harian dan lihat ke mana uangmu pergi.',
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: mutedColor(context), height: 1.5),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: AppColors.mint,
                          foregroundColor: AppColors.teal,
                          child: Icon(Icons.person_outline),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Profil mahasiswa',
                                style: TextStyle(
                                  color: mutedColor(context),
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 3),
                              const Text(
                                'NIM 20240801184',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.verified_outlined,
                          color: AppColors.teal,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.indigo,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.auto_graph, color: Colors.white70),
                        const SizedBox(height: 16),
                        const Text(
                          'Mulai langkah kecilmu',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Satu catatan hari ini, lebih paham besok.',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton(
                      key: const Key('start-recording-button'),
                      onPressed: onStart,
                      child: const Text(
                        'Mulai pencatatan',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
