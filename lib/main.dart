import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'controller/transaction_controller.dart';
import 'home.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final storageService = StrogeService();
  runApp(MyApp(storageService: storageService));
}

class MyApp extends StatelessWidget {
  final StrogeService storageService;
  const MyApp({required this.storageService, super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TransactionController(storageService: storageService));

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home:  HomeView(),
    );
  }
}
