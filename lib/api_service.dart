import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/product.dart';

class ApiService {
  // Base URL for the API (pointing to the root /api path)
  static const String baseUrl = 'http://localhost:3000/api';

  // 1. Fetch all orders from SSMS via Node.js
  static Future<List<Map<String, dynamic>>> fetchOrders() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/orders'));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        return data.map((item) => item as Map<String, dynamic>).toList();
      }
    } catch (e) {
      print('Error fetching orders: $e');
    }
    return [];
  }

  // 2. Insert a new order into SSMS via Node.js
  static Future<void> insertOrder(String id, double total, String status, DateTime date) async {
    try {
      await http.post(
        Uri.parse('$baseUrl/orders'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'id': id,
          'total': total,
          'status': status,
          'date': date.toIso8601String(),
        }),
      );
    } catch (e) {
      print('Error inserting order: $e');
    }
  }

  // 3. Update order status in SSMS via Node.js
  static Future<void> updateOrderStatus(String id, String status) async {
    try {
      await http.put(
        Uri.parse('$baseUrl/orders/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'status': status}),
      );
    } catch (e) {
      print('Error updating order: $e');
    }
  }

  // 4. Fetch all 30 products from SSMS database via Node.js
  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products'));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        return data.map((item) => Product.fromJson(item)).toList();
      }
    } catch (e) {
      print('Error fetching products: $e');
    }
    return [];
  }
}