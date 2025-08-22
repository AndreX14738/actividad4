import 'package:flutter/foundation.dart';
import '../models/producto.dart';
import '../services/api_service.dart';

class ProductosProvider with ChangeNotifier {
  List<Producto> _productos = [];
  bool _isLoading = false;
  String? _error;

  List<Producto> get productos => List.unmodifiable(_productos);
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> cargarProductos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _productos = await ApiService.getProductos();
    } catch (e) {
      _error = e.toString();
      print('Error al cargar productos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> agregarProducto(Producto producto, String? token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final nuevoProducto = await ApiService.crearProducto(producto, token);
      _productos.insert(0, nuevoProducto);
    } catch (e) {
      _error = e.toString();
      print('Error al agregar producto: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> actualizarProducto(String id, Producto producto, String? token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final productoActualizado = await ApiService.actualizarProducto(id, producto, token);
      final index = _productos.indexWhere((p) => p.id == id);
      if (index != -1) {
        _productos[index] = productoActualizado;
      }
    } catch (e) {
      _error = e.toString();
      print('Error al actualizar producto: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> eliminarProducto(String id, String? token) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiService.eliminarProducto(id, token);
      _productos.removeWhere((p) => p.id == id);
    } catch (e) {
      _error = e.toString();
      print('Error al eliminar producto: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Producto? getProductoPorId(String id) {
    try {
      return _productos.firstWhere((producto) => producto.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Producto> buscarProductos(String query) {
    if (query.isEmpty) {
      return _productos;
    }
    
    return _productos.where((producto) {
      return producto.nombre.toLowerCase().contains(query.toLowerCase()) ||
             producto.descripcion.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  List<Producto> getProductosDisponibles() {
    return _productos.where((producto) => producto.stock > 0).toList();
  }

  void limpiarError() {
    _error = null;
    notifyListeners();
  }
}
