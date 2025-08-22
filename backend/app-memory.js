const express = require('express');
const cors = require('cors');

const app = express();

// Middlewares
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Base de datos en memoria
const usuarios = [
  {
    _id: '1',
    username: 'admin',
    password: 'admin123',
    rol: 'admin',
    nombre: 'Administrador',
    email: 'admin@tienda.com'
  },
  {
    _id: '2',
    username: 'cliente',
    password: 'cliente123',
    rol: 'cliente',
    nombre: 'Cliente Demo',
    email: 'cliente@tienda.com'
  }
];

let productos = [
  {
    _id: '1',
    nombre: "Pizza Margherita",
    descripcion: "Pizza clásica con tomate, mozzarella y albahaca fresca",
    precio: 18.99,
    stock: 25,
    imagen: "https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=300",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    _id: '2',
    nombre: "Hamburguesa BBQ",
    descripcion: "Hamburguesa de carne con salsa BBQ, cebolla caramelizada y queso",
    precio: 15.50,
    stock: 30,
    imagen: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    _id: '3',
    nombre: "Ensalada César",
    descripcion: "Lechuga romana, pollo grillado, crutones y aderezo césar",
    precio: 12.00,
    stock: 20,
    imagen: "https://images.unsplash.com/photo-1551248429-40975aa4de74?w=300",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    _id: '4',
    nombre: "Pasta Carbonara",
    descripcion: "Pasta con huevo, panceta, queso parmesano y pimienta negra",
    precio: 16.75,
    stock: 15,
    imagen: "https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=300",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    _id: '5',
    nombre: "Tacos de Pollo",
    descripcion: "Tres tacos de pollo con guacamole, pico de gallo y crema",
    precio: 13.25,
    stock: 40,
    imagen: "https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=300",
    createdAt: new Date(),
    updatedAt: new Date()
  },
  {
    _id: '6',
    nombre: "Sushi Variado",
    descripcion: "Selección de 12 piezas de sushi fresco del día",
    precio: 28.50,
    stock: 10,
    imagen: "https://images.unsplash.com/photo-1553621042-f6e147245754?w=300",
    createdAt: new Date(),
    updatedAt: new Date()
  }
];

let pedidos = [];
let nextId = 7;
let nextPedidoId = 1;

// === RUTAS DE AUTENTICACIÓN ===

// Login
app.post('/api/auth/login', (req, res) => {
  try {
    const { username, password } = req.body;
    
    if (!username || !password) {
      return res.status(400).json({ error: 'Username y password requeridos' });
    }

    const usuario = usuarios.find(u => u.username === username && u.password === password);
    
    if (!usuario) {
      return res.status(401).json({ error: 'Credenciales inválidas' });
    }

    // Devolver datos del usuario (sin password)
    const { password: _, ...usuarioSinPassword } = usuario;
    res.json({
      usuario: usuarioSinPassword,
      token: `token_${usuario._id}_${Date.now()}`, // Token simple para demo
      message: 'Login exitoso'
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Verificar token (middleware simple)
function verificarAuth(req, res, next) {
  const token = req.headers.authorization?.replace('Bearer ', '');
  
  if (!token) {
    return res.status(401).json({ error: 'Token requerido' });
  }
  
  // Verificación simple del token
  if (token.startsWith('token_')) {
    req.usuario = { id: token.split('_')[1] };
    next();
  } else {
    res.status(401).json({ error: 'Token inválido' });
  }
}

// Verificar si es admin
function verificarAdmin(req, res, next) {
  const token = req.headers.authorization?.replace('Bearer ', '');
  const userId = token?.split('_')[1];
  const usuario = usuarios.find(u => u._id === userId);
  
  if (!usuario || usuario.rol !== 'admin') {
    return res.status(403).json({ error: 'Acceso denegado. Se requieren permisos de administrador.' });
  }
  
  next();
}

// === RUTAS DE PRODUCTOS ===

// Obtener todos los productos
app.get('/api/productos', (req, res) => {
  try {
    res.json(productos);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Obtener producto por ID
app.get('/api/productos/:id', (req, res) => {
  try {
    const producto = productos.find(p => p._id === req.params.id);
    if (!producto) {
      return res.status(404).json({ error: 'Producto no encontrado' });
    }
    res.json(producto);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Crear nuevo producto (solo admin)
app.post('/api/productos', verificarAuth, verificarAdmin, (req, res) => {
  try {
    const nuevoProducto = {
      _id: nextId.toString(),
      ...req.body,
      createdAt: new Date(),
      updatedAt: new Date()
    };
    productos.unshift(nuevoProducto);
    nextId++;
    res.status(201).json(nuevoProducto);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Actualizar producto (solo admin)
app.put('/api/productos/:id', verificarAuth, verificarAdmin, (req, res) => {
  try {
    const index = productos.findIndex(p => p._id === req.params.id);
    if (index === -1) {
      return res.status(404).json({ error: 'Producto no encontrado' });
    }
    productos[index] = {
      ...productos[index],
      ...req.body,
      updatedAt: new Date()
    };
    res.json(productos[index]);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Eliminar producto (solo admin)
app.delete('/api/productos/:id', verificarAuth, verificarAdmin, (req, res) => {
  try {
    const index = productos.findIndex(p => p._id === req.params.id);
    if (index === -1) {
      return res.status(404).json({ error: 'Producto no encontrado' });
    }
    productos.splice(index, 1);
    res.json({ message: 'Producto eliminado correctamente' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// === RUTAS DE PEDIDOS ===

// Obtener todos los pedidos
app.get('/api/pedidos', (req, res) => {
  try {
    // Simular populate
    const pedidosConProductos = pedidos.map(pedido => ({
      ...pedido,
      productos: pedido.productos.map(item => ({
        ...item,
        producto: productos.find(p => p._id === item.producto) || {
          _id: item.producto,
          nombre: 'Producto no encontrado',
          descripcion: '',
          precio: 0,
          stock: 0,
          imagen: 'https://via.placeholder.com/150'
        }
      }))
    }));
    res.json(pedidosConProductos);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Obtener pedido por ID
app.get('/api/pedidos/:id', (req, res) => {
  try {
    const pedido = pedidos.find(p => p._id === req.params.id);
    if (!pedido) {
      return res.status(404).json({ error: 'Pedido no encontrado' });
    }
    
    // Simular populate
    const pedidoConProductos = {
      ...pedido,
      productos: pedido.productos.map(item => ({
        ...item,
        producto: productos.find(p => p._id === item.producto) || {
          _id: item.producto,
          nombre: 'Producto no encontrado',
          descripcion: '',
          precio: 0,
          stock: 0,
          imagen: 'https://via.placeholder.com/150'
        }
      }))
    };
    
    res.json(pedidoConProductos);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Crear nuevo pedido (requiere autenticación)
app.post('/api/pedidos', verificarAuth, (req, res) => {
  try {
    const nuevoPedido = {
      _id: nextPedidoId.toString(),
      ...req.body,
      estado: 'pendiente',
      createdAt: new Date(),
      updatedAt: new Date()
    };
    pedidos.unshift(nuevoPedido);
    nextPedidoId++;
    
    // Devolver con productos populados
    const pedidoConProductos = {
      ...nuevoPedido,
      productos: nuevoPedido.productos.map(item => ({
        ...item,
        producto: productos.find(p => p._id === item.producto) || {
          _id: item.producto,
          nombre: 'Producto no encontrado',
          descripcion: '',
          precio: 0,
          stock: 0,
          imagen: 'https://via.placeholder.com/150'
        }
      }))
    };
    
    res.status(201).json(pedidoConProductos);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Actualizar estado del pedido
app.patch('/api/pedidos/:id/estado', (req, res) => {
  try {
    const { estado } = req.body;
    const index = pedidos.findIndex(p => p._id === req.params.id);
    if (index === -1) {
      return res.status(404).json({ error: 'Pedido no encontrado' });
    }
    
    pedidos[index] = {
      ...pedidos[index],
      estado,
      updatedAt: new Date()
    };
    
    // Devolver con productos populados
    const pedidoConProductos = {
      ...pedidos[index],
      productos: pedidos[index].productos.map(item => ({
        ...item,
        producto: productos.find(p => p._id === item.producto) || {
          _id: item.producto,
          nombre: 'Producto no encontrado',
          descripcion: '',
          precio: 0,
          stock: 0,
          imagen: 'https://via.placeholder.com/150'
        }
      }))
    };
    
    res.json(pedidoConProductos);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Eliminar pedido
app.delete('/api/pedidos/:id', (req, res) => {
  try {
    const index = pedidos.findIndex(p => p._id === req.params.id);
    if (index === -1) {
      return res.status(404).json({ error: 'Pedido no encontrado' });
    }
    pedidos.splice(index, 1);
    res.json({ message: 'Pedido eliminado correctamente' });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Ruta de prueba
app.get('/', (req, res) => {
  res.json({ 
    message: '🚀 API de Gestión de Pedidos funcionando!',
    endpoints: {
      productos: '/api/productos',
      pedidos: '/api/pedidos'
    },
    productosDisponibles: productos.length,
    pedidosRegistrados: pedidos.length
  });
});

// Manejo de errores
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ error: 'Algo salió mal!' });
});

// Puerto
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🌟 Servidor corriendo en puerto ${PORT}`);
  console.log(`✅ Base de datos en memoria inicializada con ${productos.length} productos`);
  console.log(`🌐 API disponible en: http://localhost:${PORT}`);
  console.log(`📦 Productos: http://localhost:${PORT}/api/productos`);
  console.log(`📋 Pedidos: http://localhost:${PORT}/api/pedidos`);
});
