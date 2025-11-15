
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:expance_tracking_app/model/transaction_model.dart';
import 'package:expance_tracking_app/services/storage_service.dart';


class TransactionController extends GetxController {
  final StrogeService storageService;

  TransactionController({required this.storageService});

  // reactive list
  RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  final Uuid _uuid = Uuid();

  // computed getters
  double get totalIncome => transactions
      .where((t) => t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => transactions
      .where((t) => !t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  @override
  void onInit() {
    super.onInit();
    loadFromStorage();
  }

  void loadFromStorage() {
    final raw = storageService.readTransactions();
    transactions.value = raw
        .map((e) => TransactionModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  void _saveToStorage() {
    final list = transactions.map((t) => t.tojson()).toList();
    storageService.saveTransactions(list);
  }

  void addTransaction({
    required String title,
    required double amount,
    required String category,
    required bool isIncome,
    required DateTime date,
    String? notes,
  }) {
    final tx = TransactionModel(
      id: _uuid.v4(),
      title: title,
      amount: amount,
      category: category,
      isIncome: isIncome,
      date: date,
      notes: notes,
    );
    transactions.add(tx);
    _saveToStorage();
  }

  void deleteTransaction(String id) {
    transactions.removeWhere((t) => t.id == id);
    _saveToStorage();
  }

  void updateTransaction(TransactionModel updated) {
    final index = transactions.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      transactions[index] = updated;
      _saveToStorage();
    }
  }

  // filter helpers (example)
  List<TransactionModel> transactionsForMonth(int year, int month) {
    return transactions
        .where((t) => t.date.year == year && t.date.month == month)
        .toList();
  }
}

