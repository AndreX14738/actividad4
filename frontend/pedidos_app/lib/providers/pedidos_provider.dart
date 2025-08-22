import 'package:flutter/foundation.dart';
import '../models/pedido.dart';
import '../services/api_service.dart';

class PedidosProvider with ChangeNotifier {
  List<Pedido> _pedidos = [];
  bool _isLoading = false;
  String? _error;

  List<Pedido> get pedidos => List.unmodifiable(_pedidos);
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> cargarPedidos(String? token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _pedidos = await ApiService.getPedidos(token);
    } catch (e) {
      _error = e.toString();
      print('Error al cargar pedidos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Pedido?> crearPedido({
    required List<Map<String, dynamic>> productos,
    required double total,
    required String nombreCliente,
    required String direccion,
    required String telefono,
    String? token,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final pedidoData = {
        'productos': productos,
        'total': total,
        'nombreCliente': nombreCliente,
        'direccion': direccion,
        'telefono': telefono,
      };

      final nuevoPedido = await ApiService.crearPedido(pedidoData, token);
      _pedidos.insert(0, nuevoPedido);
      notifyListeners();
      return nuevoPedido;
    } catch (e) {
      _error = e.toString();
      print('Error al crear pedido: $e');
      notifyListeners();
      return null;
    } finally {
      _isLoading = false;
    }
  }

  Future<void> actualizarEstadoPedido(String id, String nuevoEstado, String? token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final pedidoActualizado = await ApiService.actualizarEstadoPedido(id, nuevoEstado, token);
      final index = _pedidos.indexWhere((p) => p.id == id);
      if (index != -1) {
        _pedidos[index] = pedidoActualizado;
      }
    } catch (e) {
      _error = e.toString();
      print('Error al actualizar estado del pedido: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> eliminarPedido(String id, String? token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiService.eliminarPedido(id, token);
      _pedidos.removeWhere((p) => p.id == id);
    } catch (e) {
      _error = e.toString();
      print('Error al eliminar pedido: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Pedido? getPedidoPorId(String id) {
    try {
      return _pedidos.firstWhere((pedido) => pedido.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Pedido> getPedidosPorEstado(String estado) {
    return _pedidos.where((pedido) => pedido.estado == estado).toList();
  }

  double get totalVentas {
    return _pedidos
        .where((pedido) => pedido.estado != 'cancelado')
        .fold(0.0, (sum, pedido) => sum + pedido.total);
  }

  int get totalPedidosCompletados {
    return _pedidos.where((pedido) => pedido.estado == 'entregado').length;
  }

  void limpiarError() {
    _error = null;
    notifyListeners();
  }
}
