import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'controller/transaction_controller.dart';
import 'model/transaction_model.dart';

class AllTransactionsView extends StatelessWidget {
  const AllTransactionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final TransactionController c = Get.find();
    return Scaffold(
      appBar: AppBar(title: const Text('All Transactions')),
      body: Obx(() {
        final list = c.transactions.reversed.toList();
        if (list.isEmpty) return const Center(child: Text('No transactions'));
        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, idx) {
            final TransactionModel t = list[idx];
            return Dismissible(
              key: Key(t.id),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Icon(Icons.delete_forever, color: Colors.white),
              ),
              onDismissed: (_) => c.deleteTransaction(t.id),
              child: ListTile(
                leading: CircleAvatar(child: Text(t.isIncome ? '+' : '-')),
                title: Text(t.title),
                subtitle: Text(DateFormat.yMMMd().format(t.date)),
                trailing: Text(
                  (t.isIncome ? '+' : '-') + t.amount.toStringAsFixed(2),
                  style: TextStyle(
                    color: t.isIncome ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
