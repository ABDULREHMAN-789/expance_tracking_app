import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'add_transaction_view.dart';
import 'all_transactions_view.dart';
import 'package:intl/intl.dart';

import 'controller/transaction_controller.dart';
import 'model/transaction_model.dart'; // optional for date formatting (add intl dependency if want)

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final TransactionController c = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text('Expense Tracker App')),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => Get.to(() => const AllTransactionsView()),
            tooltip: 'All Transactions',
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddTransactionView()),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Summary cards
            Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _summaryCard('Balance', c.balance),
                  _summaryCard('Income', c.totalIncome),
                  _summaryCard('Expense', c.totalExpense),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Recent Transactions',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),

            // Recent list (first 5)
            Expanded(
              child: Obx(() {
                final list = c.transactions.reversed.toList();
                if (list.isEmpty) {
                  return const Center(child: Text('No transactions yet'));
                }
                final recent = list.length > 5 ? list.sublist(0, 5) : list;
                return ListView.builder(
                  itemCount: recent.length,
                  itemBuilder: (context, index) {
                    final TransactionModel t = recent[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(t.isIncome ? '+' : '-'),
                        ),
                        title: Text(t.title),
                        subtitle: Text(DateFormat.yMMMd().format(t.date)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              (t.isIncome ? '+' : '-') + t.amount.toStringAsFixed(2),
                              style: TextStyle(
                                color: t.isIncome ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_forever, color: Colors.red),
                              onPressed: () => c.deleteTransaction(t.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(String title, double value) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 6),
              Text(value.toStringAsFixed(2),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
