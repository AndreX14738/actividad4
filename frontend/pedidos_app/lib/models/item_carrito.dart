import 'producto.dart';

class ItemCarrito {
  final Producto producto;
  int cantidad;

  ItemCarrito({
    required this.producto,
    this.cantidad = 1,
  });

  double get subtotal => producto.precio * cantidad;

  void incrementar() {
    if (cantidad < producto.stock) {
      cantidad++;
    }
  }

  void decrementar() {
    if (cantidad > 1) {
      cantidad--;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'producto': producto.id,
      'cantidad': cantidad,
      'precio': producto.precio,
    };
  }

  @override
  String toString() {
    return 'ItemCarrito{producto: ${producto.nombre}, cantidad: $cantidad, subtotal: $subtotal}';
  }
}
