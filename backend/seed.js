const mongoose = require('mongoose');
const Producto = require('./models/producto');
require('dotenv').config();

// Productos de ejemplo
const productosEjemplo = [
  {
    nombre: "Pizza Margherita",
    descripcion: "Pizza clásica con tomate, mozzarella y albahaca fresca",
    precio: 18.99,
    stock: 25,
    imagen: "https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=300"
  },
  {
    nombre: "Hamburguesa BBQ",
    descripcion: "Hamburguesa de carne con salsa BBQ, cebolla caramelizada y queso",
    precio: 15.50,
    stock: 30,
    imagen: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300"
  },
  {
    nombre: "Ensalada César",
    descripcion: "Lechuga romana, pollo grillado, crutones y aderezo césar",
    precio: 12.00,
    stock: 20,
    imagen: "https://images.unsplash.com/photo-1551248429-40975aa4de74?w=300"
  },
  {
    nombre: "Pasta Carbonara",
    descripcion: "Pasta con huevo, panceta, queso parmesano y pimienta negra",
    precio: 16.75,
    stock: 15,
    imagen: "https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=300"
  },
  {
    nombre: "Tacos de Pollo",
    descripcion: "Tres tacos de pollo con guacamole, pico de gallo y crema",
    precio: 13.25,
    stock: 40,
    imagen: "https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=300"
  },
  {
    nombre: "Sushi Variado",
    descripcion: "Selección de 12 piezas de sushi fresco del día",
    precio: 28.50,
    stock: 10,
    imagen: "https://images.unsplash.com/photo-1553621042-f6e147245754?w=300"
  }
];

async function poblarBaseDatos() {
  try {
    // Conectar a MongoDB
    await mongoose.connect(process.env.MONGO_URI || 'mongodb://localhost:27017/pedidos_app');
    console.log('✅ Conectado a MongoDB');

    // Limpiar productos existentes
    await Producto.deleteMany({});
    console.log('🧹 Productos existentes eliminados');

    // Insertar productos de ejemplo
    const productosInsertados = await Producto.insertMany(productosEjemplo);
    console.log(`✨ ${productosInsertados.length} productos insertados exitosamente`);

    console.log('📦 Productos creados:');
    productosInsertados.forEach(producto => {
      console.log(`- ${producto.nombre}: $${producto.precio}`);
    });

  } catch (error) {
    console.error('❌ Error:', error);
  } finally {
    await mongoose.connection.close();
    console.log('🔌 Conexión cerrada');
  }
}

poblarBaseDatos();
