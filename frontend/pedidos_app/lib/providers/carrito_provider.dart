import 'package:flutter/foundation.dart';
import '../models/producto.dart';
import '../models/item_carrito.dart';

class CarritoProvider with ChangeNotifier {
  final List<ItemCarrito> _items = [];

  List<ItemCarrito> get items => List.unmodifiable(_items);

  int get cantidadTotal {
    return _items.fold(0, (sum, item) => sum + item.cantidad);
  }

  double get totalCarrito {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  bool get estaVacio => _items.isEmpty;

  void agregarProducto(Producto producto) {
    // Verificar si el producto ya está en el carrito
    final index = _items.indexWhere((item) => item.producto.id == producto.id);
    
    if (index != -1) {
      // Si ya existe, incrementar cantidad (si hay stock)
      if (_items[index].cantidad < producto.stock) {
        _items[index].incrementar();
      }
    } else {
      // Si no existe, agregar nuevo item
      if (producto.stock > 0) {
        _items.add(ItemCarrito(producto: producto));
      }
    }
    
    notifyListeners();
  }

  void removerProducto(String productoId) {
    _items.removeWhere((item) => item.producto.id == productoId);
    notifyListeners();
  }

  void incrementarCantidad(String productoId) {
    final index = _items.indexWhere((item) => item.producto.id == productoId);
    if (index != -1) {
      _items[index].incrementar();
      notifyListeners();
    }
  }

  void decrementarCantidad(String productoId) {
    final index = _items.indexWhere((item) => item.producto.id == productoId);
    if (index != -1) {
      if (_items[index].cantidad > 1) {
        _items[index].decrementar();
      } else {
        // Si la cantidad es 1, remover el item del carrito
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void limpiarCarrito() {
    _items.clear();
    notifyListeners();
  }

  bool tieneProducto(String productoId) {
    return _items.any((item) => item.producto.id == productoId);
  }

  int getCantidadProducto(String productoId) {
    final item = _items.firstWhere(
      (item) => item.producto.id == productoId,
      orElse: () => ItemCarrito(producto: Producto(
        id: '', 
        nombre: '', 
        descripcion: '', 
        precio: 0, 
        stock: 0, 
        imagen: ''
      )),
    );
    return item.producto.id.isEmpty ? 0 : item.cantidad;
  }

  // Método para obtener los datos del carrito para crear un pedido
  List<Map<String, dynamic>> getProductosParaPedido() {
    return _items.map((item) => item.toJson()).toList();
  }

  @override
  String toString() {
    return 'Carrito{items: ${_items.length}, total: $totalCarrito}';
  }
}
