import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AllTransactions extends StatefulWidget {
  const new({super.key});

  @override
  State<AllTransactions> createState() => _AllTransactionsState();
}

class _AllTransactionsState extends State<AllTransactions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Transactions")),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(10),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.search),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                    ),
                    hintText: "Search Transaction",
                  ),
                ),
                SizedBox(height: 10),
                transactionCard(),
                transactionCard(),
                transactionCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget transactionCard() {
  return Card(
    child: Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Row(
            children: [
              CircleAvatar(),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Money Transfer",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  Text("22, Aug 2026"),
                ],
              ),
            ],
          ),
          Spacer(),
          Text(
            "\$12,000",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ),
  );
}
