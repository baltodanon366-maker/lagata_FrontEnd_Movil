import 'api_service.dart';
import '../../config/app_config.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final ApiService _apiService = ApiService();

  /// Inicia sesión con email y contraseña
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      print('🔍 [DEBUG] AuthService: Iniciando login para $email');
      
      // Si está en modo mock, simular login sin llamar a la API
      if (AppConfig.useMockMode) {
        print('🎭 [MOCK] AuthService: Usando modo simulación (sin API)');
        return _mockLogin(email, password);
      }
      
      final response = await _apiService.post<Map<String, dynamic>>(
        '/api/auth/login',
        data: {
          'email': email,
          'passwordHash': password, // El backend espera passwordHash
        },
      );

      print('🔍 [DEBUG] AuthService: Respuesta del servidor: ${response.data}');
      print('🔍 [DEBUG] AuthService: Status code: ${response.statusCode}');
      print('🔍 [DEBUG] AuthService: Mensaje: ${response.message}');

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Error al iniciar sesión');
      }
    } catch (e) {
      print('❌ [DEBUG] AuthService: Error en login: $e');
      rethrow;
    }
  }

  /// Simula un login exitoso sin necesidad de API
  /// Cualquier email y contraseña con al menos 6 caracteres funcionará
  Future<Map<String, dynamic>> _mockLogin(String email, String password) async {
    // Simular un pequeño delay para hacerlo más realista
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Validar credenciales básicas (cualquier email y password con al menos 6 caracteres)
    if (password.length < 6) {
      throw Exception('La contraseña debe tener al menos 6 caracteres');
    }

    // Determinar el rol basado en el email
    int rolId;
    String nombre;
    
    if (email.toLowerCase().contains('admin')) {
      rolId = 1; // Admin
      nombre = 'Administrador';
    } else if (email.toLowerCase().contains('vendedor') || email.toLowerCase().contains('seller')) {
      rolId = 2; // Vendedor
      nombre = 'Vendedor';
    } else if (email.toLowerCase().contains('cajero') || email.toLowerCase().contains('cashier')) {
      rolId = 3; // Cajero
      nombre = 'Cajero';
    } else {
      // Por defecto, asignar rol de vendedor
      rolId = 2;
      nombre = email.split('@').first; // Usar la parte antes del @ como nombre
      if (nombre.isEmpty) {
        nombre = 'Usuario';
      }
      // Capitalizar primera letra
      nombre = nombre[0].toUpperCase() + nombre.substring(1);
    }

    print('🎭 [MOCK] Login exitoso para $email - Modo desarrollo (sin API)');

    // Simular respuesta exitosa del servidor
    return {
      'usuarioId': 1,
      'email': email,
      'nombre': nombre,
      'telefono': '+505 1234-5678',
      'rolId': rolId,
      'accessToken': 'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
      'refreshToken': 'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
      'message': 'Login exitoso (modo desarrollo)',
      'success': true,
    };
  }

  /// Registra un nuevo usuario
  Future<Map<String, dynamic>> register({
    required String username,
    required String nombre,
    required String email,
    required String password,
    required String telefono,
    required int rolId,
    required int usuarioCreadorId,
  }) async {
    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        '/api/auth/register',
        data: {
          'username': username,
          'nombre': nombre,
          'email': email,
          'passwordHash': password,
          'telefono': telefono,
          'rolId': rolId,
          'usuarioCreadorId': usuarioCreadorId,
        },
      );

      if (response.success) {
        return response.data ?? {};
      } else {
        throw Exception(response.message ?? 'Error al registrar usuario');
      }
    } catch (e) {
      print('❌ [DEBUG] AuthService: Error en registro: $e');
      rethrow;
    }
  }

  /// Establece el token de acceso
  void setAccessToken(String token) {
    _apiService.setAccessToken(token);
  }

  /// Establece el token de refresh
  void setRefreshToken(String token) {
    _apiService.setRefreshToken(token);
  }

  /// Cierra sesión
  Future<void> logout() async {
    try {
      // Limpiar tokens del ApiService
      _apiService.clearTokens();
    } catch (e) {
      print('❌ [DEBUG] AuthService: Error en logout: $e');
      rethrow;
    }
  }

  /// Verifica el estado de autenticación
  Future<bool> checkAuthStatus() async {
    try {
      // Si está en modo mock, siempre retornar true si hay un token
      if (AppConfig.useMockMode) {
        return _apiService.accessToken != null;
      }
      
      // Por ahora, simplemente verificar si hay un token
      return _apiService.accessToken != null;
    } catch (e) {
      print('❌ [DEBUG] AuthService: Error verificando estado: $e');
      return false;
    }
  }
}
