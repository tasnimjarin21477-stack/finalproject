import 'package:flutter/material.dart';
import 'expense_service.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final service = ExpenseService();

  TextEditingController title = TextEditingController();
  TextEditingController amount = TextEditingController();

  List expenses = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future loadData() async {
    final data = await service.fetchExpenses();

    setState(() {
      expenses = data;
    });
  }

  Future add() async {
    await service.addExpense(
      title.text,
      amount.text,
    );

    title.clear();
    amount.clear();

    loadData();
  }

  Future delete(int id) async {
    await service.deleteExpense(id);
    loadData();
  }
  double getTotal() {
  double total = 0;

  for (var e in expenses) {
    total = total + double.tryParse(e['amount'].toString())!;
  }

  return total;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense Tracker"),

        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await service.supabase.auth.signOut();

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
          )
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(15),

        child: Column(
          children: [

Text(
  "Total Expense: ${getTotal()} ৳",
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),
            TextField(
              controller: title,
              decoration: InputDecoration(hintText: "Title"),
            ),

            TextField(
              controller: amount,
              decoration: InputDecoration(hintText: "Amount"),
            ),

            ElevatedButton(
              onPressed: add,
              child: Text("Add"),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: expenses.length,
                itemBuilder: (context, index) {

                  final e = expenses[index];

                  return ListTile(
                    title: Text(e['title']),
                    subtitle: Text(e['amount']),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => delete(e['id']),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}