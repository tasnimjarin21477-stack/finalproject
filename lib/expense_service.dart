 import 'package:supabase_flutter/supabase_flutter.dart';

class ExpenseService {

  final supabase = Supabase.instance.client;


  Future addExpense(String title, String amount) async {
    await supabase.from('expenses').insert({
      'title': title,
      'amount': amount,
    });
  }


  Future<List> fetchExpenses() async {
    final data = await supabase.from('expenses').select();
    return data;
  }

  
  Future deleteExpense(int id) async {
    await supabase.from('expenses').delete().eq('id', id);
  }
}