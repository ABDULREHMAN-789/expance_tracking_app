
import 'dart:convert';

class TransactionModel{
  String id;
  String title;
  double amount;
  String category;
  bool isIncome;
  DateTime date;
  String? notes;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.isIncome,
    required this.date,
    this.notes,
});


  // stroge in getx stroge
  Map<String,dynamic> tojson()=>{
    'id': id,
    'title': title,
    'amount': amount,
    'category': category,
    'isIncome': isIncome,
    'date': date.toIso8601String(),
    'notes': notes,
  };

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] as String,
      isIncome: json['isIncome'] as bool,
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
    );
  }


}