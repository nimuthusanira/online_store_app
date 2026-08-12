import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/product.dart';

class ApiService {
  
  // TODO: Replace 192.168.x.x with your computer's actual IPv4 address from ipconfig
  static const String baseUrl = 'http://172.20.10.4:3000/api';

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

  static Future<Map<String, dynamic>?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );
      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      }
    } catch (e) {
      print('Error logging in: $e');
    }
    return null;
  }

  static Future<bool> register(String name, String email, String password, String phone, String address, String city) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
          'address': address,
          'city': city,
        }),
      );
      if (response.statusCode == 201) {
        return true;
      }
    } catch (e) {
      print('Error registering: $e');
    }
    return false;
  }
}