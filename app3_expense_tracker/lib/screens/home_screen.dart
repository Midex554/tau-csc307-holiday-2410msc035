import 'package:material_ui/material_ui.dart';
import '../models/transaction_item.dart';
import '../theme/app_theme.dart';
import '../utils/categories.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _allCategories = 'All categories';

  final List<TransactionItem> _items = [];
  TransactionType? _typeFilter; // null = all
  String _categoryFilter = _allCategories;

  double get _totalIncome => _items
      .where((t) => t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get _totalExpense => _items
      .where((t) => !t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  List<TransactionItem> get _filtered {
    return _items.where((t) {
      final typeOk = _typeFilter == null || t.type == _typeFilter;
      final catOk =
          _categoryFilter == _allCategories || t.category == _categoryFilter;
      return typeOk && catOk;
    }).toList();
  }

  Future<void> _openAddScreen() async {
    final result = await Navigator.push<TransactionItem>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (!mounted || result == null) return;
    setState(() {
      _items.add(result);
      _items.sort((a, b) => b.date.compareTo(a.date));
    });
  }

  void _delete(TransactionItem item) {
    final index = _items.indexWhere((t) => t.id == item.id);
    if (index == -1) return;

    setState(() => _items.removeAt(index));

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text('"${item.title}" deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              _items.insert(index.clamp(0, _items.length), item);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          'Expense Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppTheme.barGradient),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                SummaryCard(income: _totalIncome, expense: _totalExpense),
                const SizedBox(height: 20),
                _filters(),
                const SizedBox(height: 12),
                if (_items.isEmpty)
                  _emptyMessage(
                    Icons.receipt_long,
                    'No transactions yet.\nTap Add to record one.',
                  )
                else if (list.isEmpty)
                  _emptyMessage(
                    Icons.filter_alt_off,
                    'No transactions match this filter.',
                  )
                else
                  ...list.map(
                        (t) => Dismissible(
                      key: ValueKey(t.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) => _delete(t),
                      background: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.only(right: 24),
                        alignment: Alignment.centerRight,
                        decoration: BoxDecoration(
                          color: AppTheme.expenseColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: TransactionTile(item: t),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _filters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: _typeFilter == null,
              onSelected: (_) => setState(() => _typeFilter = null),
            ),
            ChoiceChip(
              label: const Text('Income'),
              selected: _typeFilter == TransactionType.income,
              onSelected: (_) =>
                  setState(() => _typeFilter = TransactionType.income),
            ),
            ChoiceChip(
              label: const Text('Expense'),
              selected: _typeFilter == TransactionType.expense,
              onSelected: (_) =>
                  setState(() => _typeFilter = TransactionType.expense),
            ),
          ],
        ),
        const SizedBox(height: 12),
        InputDecorator(
          decoration: InputDecoration(
            labelText: 'Filter by category',
            prefixIcon: const Icon(Icons.filter_list),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _categoryFilter,
              isExpanded: true,
              items: [_allCategories, ...Categories.all]
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _categoryFilter = v);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyMessage(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(icon, size: 56, color: Colors.grey),
          const SizedBox(height: 12),
          Text(text, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}