
import 'package:get_storage/get_storage.dart';


 class StrogeService{
   static const String transactionsKey = 'transaction';
   final GetStorage _box =GetStorage();

   Future<void> init()async{
     await GetStorage.init();
   }

   List<dynamic> readTransactions(){
     return _box.read<List>(transactionsKey)??[];
   }

   Future<void> saveTransactions(List<Map<String, dynamic>> list) async {
     await _box.write(transactionsKey, list);
   }
 }