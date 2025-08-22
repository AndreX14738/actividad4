import 'package:flutter/foundation.dart';
import '../models/usuario.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  Usuario? _usuario;
  String? _token;
  bool _isLoading = false;
  String? _error;

  Usuario? get usuario => _usuario;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _usuario != null && _token != null;
  bool get isAdmin => _usuario?.esAdmin ?? false;
  bool get isCliente => _usuario?.esCliente ?? false;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await AuthService.login(username, password);
      
      if (result['success']) {
        _usuario = result['usuario'];
        _token = result['token'];
        _error = null;
        notifyListeners();
        return true;
      } else {
        _error = result['error'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Error inesperado: $e';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    _usuario = null;
    _token = null;
    _error = null;
    notifyListeners();
  }

  void limpiarError() {
    _error = null;
    notifyListeners();
  }

  String get saludoUsuario {
    if (_usuario == null) return 'Invitado';
    return 'Hola, ${_usuario!.nombre}';
  }

  String get rolDisplay {
    if (_usuario == null) return '';
    return _usuario!.esAdmin ? '👑 Administrador' : '👤 Cliente';
  }
}
