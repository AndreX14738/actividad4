@echo off
echo 🚀 Iniciando App de Gestión de Pedidos
echo.

echo 📦 Instalando dependencias del backend...
cd backend
call npm install
echo.

echo 🌱 Poblando base de datos con productos de ejemplo...
call node seed.js
echo.

echo 🖥️  Iniciando servidor backend...
start "Backend Server" cmd /k "npm start"
echo ✅ Servidor backend iniciado en http://localhost:3000
echo.

echo 📱 Configurando Flutter...
cd ..\frontend\pedidos_app
call flutter pub get
echo.

echo 📋 Instrucciones:
echo.
echo 1. El backend está corriendo en http://localhost:3000
echo 2. Puedes verificar la API en: http://localhost:3000/api/productos
echo 3. Para ejecutar la app Flutter, usa: flutter run
echo 4. Para emulador Android, la URL del API es: http://10.0.2.2:3000/api
echo 5. Para dispositivo físico, cambia la IP en api_service.dart
echo.

echo 🎉 ¡Todo listo! Presiona cualquier tecla para continuar...
pause >nul
