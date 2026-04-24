/*For Task 4: 2-Factory API */

import 'package:flutter/material.dart';
import 'package:my_app/components/order.dart';
import 'package:my_app/components/build_footer.dart';
import 'package:my_app/pages/favorits.dart';
import 'package:my_app/pages/home.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  late Future<List<Order>> ordersFuture;

  @override
  void initState() {
    super.initState();
    ordersFuture = fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: FutureBuilder<List<Order>>(
        future: ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else {
            final orders = snapshot.data!;
            return ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(title: Text(order.item)),
                );
              },
            );
          }
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildFooterButton(Icons.home, "Home", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            }, Colors.grey),
            buildFooterButton(Icons.favorite, "Favorits", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => FavoritsPage()),
              );
            }, Colors.grey),
            buildFooterButton(Icons.shopping_bag, "Orders", () {}, Colors.red),
          ],
        ),
      ),
    );
  }
}
