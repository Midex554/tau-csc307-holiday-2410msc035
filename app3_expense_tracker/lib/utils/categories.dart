import 'package:material_ui/material_ui.dart';
import '../models/transaction_item.dart';

class Categories {
  static const List<String> expense = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Health',
    'Education',
    'Entertainment',
    'Other',
  ];

  static const List<String> income = [
    'Salary',
    'Allowance',
    'Gift',
    'Business',
    'Other',
  ];

  static List<String> forType(TransactionType type) =>
      type == TransactionType.income ? income : expense;

  static List<String> get all => {...expense, ...income}.toList();

  static IconData iconFor(String category) {
    switch (category) {
      case 'Food':
        return Icons.restaurant;
      case 'Transport':
        return Icons.directions_bus;
      case 'Shopping':
        return Icons.shopping_bag;
      case 'Bills':
        return Icons.receipt_long;
      case 'Health':
        return Icons.favorite;
      case 'Education':
        return Icons.school;
      case 'Entertainment':
        return Icons.movie;
      case 'Salary':
        return Icons.payments;
      case 'Allowance':
        return Icons.account_balance_wallet;
      case 'Gift':
        return Icons.card_giftcard;
      case 'Business':
        return Icons.storefront;
      default:
        return Icons.category;
    }
  }
}