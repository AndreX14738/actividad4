# 🍕 App de Gestión de Pedidos Online

Una aplicación móvil híbrida completa para gestión de pedidos desarrollada con **Flutter** y **Node.js + MongoDB**.

## 📋 Características

### 🛒 Frontend (Flutter)
- **Catálogo de productos** con búsqueda y filtros
- **Carrito de compras** interactivo con gestión de cantidades
- **Proceso de checkout** completo con información del cliente
- **Historial de pedidos** con detalles y estados
- **Panel de administración** para gestionar productos (CRUD completo)
- **Diseño responsive** y moderno con Material Design 3
- **Manejo de estado** con Provider pattern
- **Imágenes optimizadas** con cache

### 🖥️ Backend (Node.js + Express + MongoDB)
- **API RESTful** completa con endpoints para productos y pedidos
- **Base de datos MongoDB** con Mongoose para modelado
- **Validaciones** de datos y manejo de errores
- **CORS** configurado para desarrollo multiplataforma
- **Arquitectura modular** con separación de responsabilidades

## 🚀 Tecnologías Utilizadas

### Frontend
- **Flutter** 3.8+ 
- **Dart** con null safety
- **Provider** para manejo de estado
- **HTTP** para comunicación con API
- **Cached Network Image** para optimización de imágenes
- **Intl** para formateo de números y fechas

### Backend
- **Node.js** con Express.js
- **MongoDB** con Mongoose ODM
- **CORS** para requests cross-origin
- **dotenv** para variables de entorno

## 📱 Funcionalidades

### Para Clientes
1. **Explorar productos** - Navega por el catálogo completo
2. **Buscar y filtrar** - Encuentra productos específicos
3. **Agregar al carrito** - Gestiona cantidades y productos
4. **Realizar pedidos** - Completa la información de entrega
5. **Ver historial** - Revisa tus pedidos anteriores

### Para Administradores
1. **Gestionar productos** - Crear, editar y eliminar productos
2. **Control de inventario** - Gestionar stock y precios
3. **Seguimiento de pedidos** - Ver todos los pedidos del sistema

## 🛠️ Instalación y Configuración

### Prerrequisitos
- **Node.js** 16+ y npm
- **Flutter** 3.8+
- **MongoDB** (Atlas o local)
- **Android Studio** o **Xcode** para emuladores

### Backend Setup

1. **Instalar dependencias**
```bash
cd backend
npm install
```

2. **Configurar variables de entorno**
Edita el archivo `.env`:
```env
MONGO_URI=mongodb+srv://tu_usuario:tu_password@cluster.mongodb.net/pedidos_app
PORT=3000
```

3. **Poblar base de datos con productos de ejemplo**
```bash
node seed.js
```

4. **Iniciar servidor**
```bash
npm start
# o para desarrollo:
npm run dev
```

El servidor estará disponible en: `http://localhost:3000`

### Frontend Setup

1. **Instalar dependencias**
```bash
cd frontend/pedidos_app
flutter pub get
```

2. **Configurar URL del API**
Edita `lib/services/api_service.dart` y cambia la URL base:
```dart
// Para emulador Android
static const String baseUrl = 'http://10.0.2.2:3000/api';

// Para simulador iOS
static const String baseUrl = 'http://localhost:3000/api';

// Para dispositivo físico (reemplaza con tu IP)
static const String baseUrl = 'http://192.168.1.100:3000/api';
```

3. **Ejecutar aplicación**
```bash
flutter run
```

## 📐 Arquitectura del Proyecto

### Backend Structure
```
backend/
├── models/           # Modelos de Mongoose (Producto, Pedido)
├── routes/           # Rutas de Express (productos, pedidos)
├── app.js           # Servidor principal
├── seed.js          # Script para poblar datos
└── .env             # Variables de entorno
```

### Frontend Structure
```
lib/
├── models/          # Modelos de datos (Producto, Pedido, ItemCarrito)
├── providers/       # Gestión de estado con Provider
├── services/        # Servicios para API
├── screens/         # Pantallas de la aplicación
├── widgets/         # Componentes reutilizables
└── main.dart        # Punto de entrada
```

## 🔧 Configuración de Desarrollo

### MongoDB Atlas (Recomendado)
1. Crea una cuenta en [MongoDB Atlas](https://cloud.mongodb.com)
2. Crea un cluster gratuito
3. Configura un usuario de base de datos
4. Obtén la cadena de conexión
5. Actualiza `MONGO_URI` en `.env`

### MongoDB Local
```bash
# Instalar MongoDB localmente
# Actualizar .env con:
MONGO_URI=mongodb://localhost:27017/pedidos_app
```

## 📱 Testing

### Emulador Android
- La URL del API debe ser: `http://10.0.2.2:3000/api`

### Simulador iOS
- La URL del API debe ser: `http://localhost:3000/api`

### Dispositivo Físico
- Encuentra tu IP local con `ipconfig` (Windows) o `ifconfig` (Mac/Linux)
- Usa: `http://TU_IP:3000/api`
- Asegúrate de que el dispositivo esté en la misma red WiFi

## 🚀 Deployment

### Backend (Heroku/Railway/Render)
1. Sube el código del backend
2. Configura las variables de entorno
3. Actualiza la URL en el frontend

### Frontend
```bash
# Generar APK para Android
flutter build apk

# Generar Bundle para Play Store
flutter build appbundle

# Generar IPA para iOS (requiere Mac)
flutter build ios
```

## 🐛 Troubleshooting

### Problemas Comunes

**Error de conexión API:**
- Verifica que el backend esté corriendo
- Confirma la URL correcta en `api_service.dart`
- Revisa los logs del servidor

**Productos no cargan:**
- Ejecuta el script `seed.js` para poblar datos
- Verifica la conexión a MongoDB

**Build errors en Flutter:**
- Ejecuta `flutter clean` y `flutter pub get`
- Verifica la versión de Flutter: `flutter --version`

## 📄 API Endpoints

### Productos
- `GET /api/productos` - Obtener todos los productos
- `GET /api/productos/:id` - Obtener producto por ID
- `POST /api/productos` - Crear nuevo producto
- `PUT /api/productos/:id` - Actualizar producto
- `DELETE /api/productos/:id` - Eliminar producto

### Pedidos
- `GET /api/pedidos` - Obtener todos los pedidos
- `GET /api/pedidos/:id` - Obtener pedido por ID
- `POST /api/pedidos` - Crear nuevo pedido
- `PATCH /api/pedidos/:id/estado` - Actualizar estado del pedido
- `DELETE /api/pedidos/:id` - Eliminar pedido

## 👨‍💻 Autor

**Andrés** - Desarrollo Full Stack
- Aplicación desarrollada como proyecto académico
- Implementación completa de CRUD con arquitectura robusta
- Diseño responsive y experiencia de usuario optimizada

## 📝 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo `LICENSE` para detalles.

---

¡Disfruta explorando la aplicación! 🎉
