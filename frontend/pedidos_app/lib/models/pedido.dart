import 'producto.dart';

class ProductoPedido {
  final Producto producto;
  final int cantidad;
  final double precio;

  ProductoPedido({
    required this.producto,
    required this.cantidad,
    required this.precio,
  });

  double get subtotal => precio * cantidad;

  factory ProductoPedido.fromJson(Map<String, dynamic> json) {
    return ProductoPedido(
      producto: Producto.fromJson(json['producto']),
      cantidad: json['cantidad'] ?? 0,
      precio: (json['precio'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'producto': producto.id,
      'cantidad': cantidad,
      'precio': precio,
    };
  }
}

class Pedido {
  final String id;
  final List<ProductoPedido> productos;
  final double total;
  final String estado;
  final String nombreCliente;
  final String direccion;
  final String telefono;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Pedido({
    required this.id,
    required this.productos,
    required this.total,
    required this.estado,
    required this.nombreCliente,
    required this.direccion,
    required this.telefono,
    this.createdAt,
    this.updatedAt,
  });

  factory Pedido.fromJson(Map<String, dynamic> json) {
    return Pedido(
      id: json['_id'] ?? '',
      productos: (json['productos'] as List<dynamic>?)
              ?.map((item) => ProductoPedido.fromJson(item))
              .toList() ??
          [],
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      estado: json['estado'] ?? 'pendiente',
      nombreCliente: json['nombreCliente'] ?? '',
      direccion: json['direccion'] ?? '',
      telefono: json['telefono'] ?? '',
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : null,
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productos': productos.map((p) => p.toJson()).toList(),
      'total': total,
      'estado': estado,
      'nombreCliente': nombreCliente,
      'direccion': direccion,
      'telefono': telefono,
    };
  }

  String get estadoFormatted {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return '⏳ Pendiente';
      case 'procesando':
        return '🔄 Procesando';
      case 'enviado':
        return '🚚 Enviado';
      case 'entregado':
        return '✅ Entregado';
      case 'cancelado':
        return '❌ Cancelado';
      default:
        return estado;
    }
  }

  @override
  String toString() {
    return 'Pedido{id: $id, total: $total, estado: $estado}';
  }
}
