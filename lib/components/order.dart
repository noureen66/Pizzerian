//Factory Method
import 'dart:convert';
import 'package:http/http.dart' as http;

class Order {
  final int id;
  final String item;


  Order({
    required this.id,
    required this.item,

  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? 0,
      item: json['title'] ?? 'Unknown',
 
    );
  }
}

Future<List<Order>> fetchOrders() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
  );

  if (response.statusCode == 200) {
    List data = jsonDecode(response.body);
    return data.map((orderJson) => Order.fromJson(orderJson)).toList();
  } else {
    throw Exception('Failed to load orders');
  }
}
