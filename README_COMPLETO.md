captura 1
![Login](login.png)
catura2
![Pagina1](pagina1.png)
catura3
![Pagina2](pagina2.png)
catura4
![Pagina3](pagina3.png)
catura5
![Pagina4](pagina4.png)
catura6
![Carrito](carrito.png)



 🛒 Sistema de Pedidos Online - CRUD Completo con Autenticación

Una aplicación completa de gestión de pedidos online desarrollada con **Flutter** (frontend) y **Node.js/Express** (backend) con **sistema de autenticación** y roles de usuario.

## 🔐 Sistema de Autenticación

La aplicación incluye un sistema de login con dos tipos de usuarios:

### 👤 Usuarios del Sistema
- **Admin**: `admin` / `admin123`
  - Acceso completo a gestión de productos
  - Visualización y gestión de todos los pedidos
  - Panel de administración

- **Cliente**: `cliente` / `cliente123`
  - Navegación y compra de productos
  - Gestión de carrito de compras
  - Visualización de sus propios pedidos

## 🚀 Inicio Rápido

### Ejecutar con scripts automáticos:
```bash
# Windows
.\start.bat

# O manualmente:
.\run-backend.bat
# En otra terminal, ejecutar la app Flutter
```

### Manualmente:

1. **Instalar dependencias del backend:**
```bash
cd backend
npm install
```

2. **Instalar dependencias del frontend:**
```bash
cd frontend/pedidos_app
flutter pub get
```

3. **Ejecutar el backend:**
```bash
cd backend
npm run dev    # Modo desarrollo con datos en memoria
# O: npm start  # Modo producción con MongoDB
```

4. **Ejecutar el frontend:**
```bash
cd frontend/pedidos_app
flutter run -d chrome  # Para navegador web
# O: flutter run        # Para dispositivo móvil
```

## 🏗️ Arquitectura del Proyecto

```
act4/
├── backend/                 # API REST con Node.js + Express
│   ├── app-memory.js       # Servidor con datos en memoria (desarrollo)
│   ├── app.js              # Servidor con MongoDB (producción)
│   ├── models/             # Modelos de datos
│   │   ├── Producto.js
│   │   └── Pedido.js
│   └── package.json
├── frontend/pedidos_app/    # App Flutter
│   ├── lib/
│   │   ├── models/         # Modelos de datos
│   │   │   ├── producto.dart
│   │   │   ├── pedido.dart
│   │   │   ├── usuario.dart
│   │   │   └── item_carrito.dart
│   │   ├── services/       # Servicios de API
│   │   │   ├── api_service.dart
│   │   │   └── auth_service.dart
│   │   ├── providers/      # Gestión de estado (Provider)
│   │   │   ├── productos_provider.dart
│   │   │   ├── pedidos_provider.dart
│   │   │   ├── carrito_provider.dart
│   │   │   └── auth_provider.dart
│   │   ├── screens/        # Pantallas de la app
│   │   │   ├── login_screen.dart
│   │   │   ├── home_screen.dart
│   │   │   ├── carrito_screen.dart
│   │   │   ├── checkout_screen.dart
│   │   │   ├── pedidos_screen.dart
│   │   │   └── admin_productos_screen.dart
│   │   ├── widgets/        # Componentes reutilizables
│   │   └── main.dart       # Punto de entrada
└── scripts/                # Scripts de automatización
```

## 📱 Funcionalidades

### 🔒 Autenticación y Autorización
- ✅ Login con usuario y contraseña
- ✅ Tokens JWT para autenticación
- ✅ Roles de usuario (Admin/Cliente)
- ✅ Protección de rutas por rol
- ✅ Logout seguro

### 🛍️ Gestión de Productos (Admin)
- ✅ **Crear** nuevos productos
- ✅ **Leer** lista de productos
- ✅ **Actualizar** productos existentes
- ✅ **Eliminar** productos
- ✅ Gestión de stock e imágenes

### 🛒 Carrito de Compras
- ✅ Agregar productos al carrito
- ✅ Actualizar cantidades
- ✅ Remover productos
- ✅ Cálculo automático de totales
- ✅ Persistencia temporal

### 📦 Gestión de Pedidos
- ✅ **Crear** nuevos pedidos
- ✅ **Leer** historial de pedidos
- ✅ **Actualizar** estados (Admin)
- ✅ **Eliminar** pedidos (Admin)
- ✅ Estados: Pendiente, En Proceso, Enviado, Entregado, Cancelado

### 🎨 Interfaz de Usuario
- ✅ Material Design 3
- ✅ Interfaz responsive
- ✅ Navegación intuitiva
- ✅ Búsqueda de productos
- ✅ Imágenes de productos
- ✅ Formato de moneda

## 🔧 Tecnologías Utilizadas

### Backend
- **Node.js** - Runtime de JavaScript
- **Express.js** - Framework web
- **MongoDB** - Base de datos (producción)
- **Datos en memoria** - Para desarrollo rápido
- **JWT** - Autenticación con tokens
- **bcrypt** - Hash de contraseñas
- **CORS** - Cross-Origin Resource Sharing

### Frontend
- **Flutter** - Framework de desarrollo móvil/web
- **Dart** - Lenguaje de programación
- **Provider** - Gestión de estado
- **HTTP** - Cliente REST
- **Material Design 3** - Sistema de diseño

## 🌐 API Endpoints

### Autenticación
- `POST /api/auth/login` - Iniciar sesión

### Productos
- `GET /api/productos` - Listar productos (público)
- `GET /api/productos/:id` - Obtener producto por ID (público)
- `POST /api/productos` - Crear producto (requiere admin)
- `PUT /api/productos/:id` - Actualizar producto (requiere admin)
- `DELETE /api/productos/:id` - Eliminar producto (requiere admin)

### Pedidos
- `GET /api/pedidos` - Listar pedidos (autenticado)
- `GET /api/pedidos/:id` - Obtener pedido por ID (autenticado)
- `POST /api/pedidos` - Crear pedido (autenticado)
- `PATCH /api/pedidos/:id/estado` - Actualizar estado (requiere admin)
- `DELETE /api/pedidos/:id` - Eliminar pedido (requiere admin)

## 📋 Estados de Pedidos

- **Pendiente** - Pedido recién creado
- **En Proceso** - Pedido en preparación
- **Enviado** - Pedido en camino
- **Entregado** - Pedido completado
- **Cancelado** - Pedido cancelado

## 🔍 Cómo Usar

### Como Cliente:
1. **Iniciar sesión** con `cliente` / `cliente123`
2. **Navegar productos** en la pantalla principal
3. **Buscar productos** usando la barra de búsqueda
4. **Agregar al carrito** productos deseados
5. **Ver carrito** y ajustar cantidades
6. **Finalizar pedido** completando datos de entrega
7. **Ver mis pedidos** en el historial

### Como Administrador:
1. **Iniciar sesión** con `admin` / `admin123`
2. **Gestionar productos** desde el menú Admin
3. **Crear/Editar/Eliminar** productos
4. **Ver todos los pedidos** del sistema
5. **Actualizar estados** de pedidos
6. **Gestionar inventario** y precios

## 🗄️ Configuración de Base de Datos

### Desarrollo (Datos en memoria)
- Ejecutar con `npm run dev`
- Datos precargados automáticamente
- Perfecto para testing rápido

### Producción (MongoDB)
1. Configurar MongoDB local o Atlas
2. Actualizar `.env` con la URL de conexión
3. Ejecutar con `npm start`

## 🐛 Solución de Problemas

### El backend no inicia:
- Verificar que Node.js esté instalado
- Ejecutar `npm install` en la carpeta backend
- Verificar que el puerto 3000 esté libre

### La app Flutter no conecta:
- Para emulador Android: usar `10.0.2.2:3000`
- Para iOS simulator: usar `localhost:3000`
- Para dispositivo físico: usar IP local `192.168.x.x:3000`

### Problemas de autenticación:
- Verificar que el backend esté ejecutándose
- Comprobar credenciales: `admin/admin123` o `cliente/cliente123`
- Revisar logs del servidor para errores

## 🚀 Próximas Mejoras

- [ ] Notificaciones push
- [ ] Pasarela de pagos
- [ ] Chat en tiempo real
- [ ] Dashboard de analytics
- [ ] Múltiples imágenes por producto
- [ ] Sistema de reseñas
- [ ] Descuentos y cupones

## 📄 Licencia

Este proyecto es para fines educativos y de demostración.
