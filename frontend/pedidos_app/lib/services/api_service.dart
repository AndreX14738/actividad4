import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';
import '../models/pedido.dart';

class ApiService {
  // Cambia esta URL por la IP de tu computadora cuando pruebes en dispositivo físico
  // Para emulador Android: 10.0.2.2:3000
  // Para simulador iOS: localhost:3000
  // Para dispositivo físico: tu_ip_local:3000
  // Para web (Chrome): localhost:3000
  static const String baseUrl = 'http://localhost:3000/api';
  
  static const Map<String, String> headers = {
    'Content-Type': 'application/json; charset=UTF-8',
  };

  static Map<String, String> _getAuthHeaders(String? token) {
    final authHeaders = Map<String, String>.from(headers);
    if (token != null && token.isNotEmpty) {
      authHeaders['Authorization'] = 'Bearer $token';
    }
    return authHeaders;
  }

  // === PRODUCTOS ===
  
  static Future<List<Producto>> getProductos() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/productos'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((item) => Producto.fromJson(item)).toList();
      } else {
        throw Exception('Error al cargar productos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Producto> getProducto(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/productos/$id'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Producto.fromJson(data);
      } else {
        throw Exception('Error al cargar producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Producto> crearProducto(Producto producto, String? token) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/productos'),
        headers: _getAuthHeaders(token),
        body: json.encode(producto.toJson()),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        return Producto.fromJson(data);
      } else {
        throw Exception('Error al crear producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Producto> actualizarProducto(String id, Producto producto, String? token) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/productos/$id'),
        headers: _getAuthHeaders(token),
        body: json.encode(producto.toJson()),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Producto.fromJson(data);
      } else {
        throw Exception('Error al actualizar producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<void> eliminarProducto(String id, String? token) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/productos/$id'),
        headers: _getAuthHeaders(token),
      );

      if (response.statusCode != 200) {
        throw Exception('Error al eliminar producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // === PEDIDOS ===

  static Future<List<Pedido>> getPedidos(String? token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pedidos'),
        headers: _getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((item) => Pedido.fromJson(item)).toList();
      } else {
        throw Exception('Error al cargar pedidos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Pedido> getPedido(String id, String? token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pedidos/$id'),
        headers: _getAuthHeaders(token),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Pedido.fromJson(data);
      } else {
        throw Exception('Error al cargar pedido: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Pedido> crearPedido(Map<String, dynamic> pedidoData, String? token) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/pedidos'),
        headers: _getAuthHeaders(token),
        body: json.encode(pedidoData),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        return Pedido.fromJson(data);
      } else {
        final errorData = json.decode(response.body);
        throw Exception('Error al crear pedido: ${errorData['error'] ?? response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Pedido> actualizarEstadoPedido(String id, String estado, String? token) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/pedidos/$id/estado'),
        headers: _getAuthHeaders(token),
        body: json.encode({'estado': estado}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Pedido.fromJson(data);
      } else {
        throw Exception('Error al actualizar estado: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<void> eliminarPedido(String id, String? token) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/pedidos/$id'),
        headers: _getAuthHeaders(token),
      );

      if (response.statusCode != 200) {
        throw Exception('Error al eliminar pedido: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
