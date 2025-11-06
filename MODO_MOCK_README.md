# Modo Mock - Login sin API

## ✅ Configuración Completada

El login ahora funciona **sin necesidad de la API del backend**. Esto te permite desarrollar y mostrar el diseño de las pantallas sin depender del servidor.

## 🎯 Cómo Funciona

1. **Modo Mock Activado**: Por defecto, el modo mock está activado en `AppConfig.useMockMode`
2. **Login Simulado**: Cualquier email y contraseña (con al menos 6 caracteres) funcionará
3. **Roles Automáticos**: El sistema detecta el rol basado en el email:
   - `admin@...` → Rol Administrador
   - `vendedor@...` o `seller@...` → Rol Vendedor
   - `cajero@...` o `cashier@...` → Rol Cajero
   - Cualquier otro → Rol Vendedor (por defecto)

## 📝 Ejemplos de Login

Puedes usar cualquier combinación válida:

```
Email: admin@lagata.com
Contraseña: 123456
```

```
Email: vendedor@lagata.com
Contraseña: password123
```

```
Email: juan@lagata.com
Contraseña: 123456
```

**Requisitos:**
- Email válido (debe contener `@`)
- Contraseña con al menos 6 caracteres

## 🔄 Cambiar a Modo Real

Cuando la API esté disponible, puedes desactivar el modo mock:

1. Edita `LaGata_Movil/.env` y cambia:
   ```
   USE_MOCK_MODE=false
   ```

2. O edita `LaGata_Movil/lib/src/config/app_config.dart` y cambia el valor por defecto.

## 🎨 Indicador Visual

En la pantalla de login verás un indicador que dice **"Modo Desarrollo - Sin API"** para recordarte que estás en modo mock.

## 📁 Archivos Modificados

- ✅ `lib/src/config/app_config.dart` - Modo mock activado por defecto
- ✅ `lib/src/data/services/auth_service.dart` - Mejorado el método `_mockLogin`
- ✅ `lib/src/presentation/pages/auth/login_page.dart` - Agregado indicador visual

## 🚀 Próximos Pasos

Ahora puedes:
1. Ejecutar la app y hacer login con cualquier credencial válida
2. Navegar a todas las pantallas para mostrar el diseño
3. Desarrollar la UI sin depender del backend

¡Listo para desarrollar! 🎉


