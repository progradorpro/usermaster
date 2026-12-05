# 👤 UserMaster – App Base con Clean Architecture

Aplicación móvil en **Flutter** con la interfaz gráfica y la navegación de un sistema de usuarios: Splash, Inicio de sesión, Registro, Recuperación de contraseña y Dashboard. Está organizada con **Clean Architecture**, maneja el estado con **flutter_bloc**, inyecta dependencias con **get_it** y se despliega sola en **GitHub Pages** con GitHub Actions.

> En esta etapa no hay backend: la autenticación y los datos se simulan con estados locales y `Future.delayed`.

🌐 **Demo desplegada:** https://progradorpro.github.io/usermaster/

## ✅ Requisitos funcionales
| Pantalla | Qué hace |
| :--- | :--- |
| **Splash** | Logo de Flutter centrado sobre el color principal. Dura **exactamente 3 segundos** y redirige al Login. |
| **Login** | Campos de correo y contraseña. El botón **Ingresar** muestra un indicador circular por **2 segundos** y lleva al Dashboard. Enlaces a **Registrarse** y **¿Olvidaste tu contraseña?** |
| **Registro** | Nombre completo, correo, contraseña y confirmar contraseña. **Crear cuenta** valida que las contraseñas coincidan, simula el registro y vuelve al Login. |
| **Recuperar contraseña** | Campo de correo. **Enviar enlace de recuperación** muestra un `SnackBar` confirmando el envío. |
| **Dashboard** | `BottomNavigationBar` con **Inicio** y **Perfil**. Inicio saluda ("Hola, Usuario") y muestra un `ListView` con **6 tarjetas** (`Card`) de elementos recientes. |
| **Perfil** | Avatar genérico, nombre y correo. El botón rojo **Cerrar sesión** borra el historial de navegación (`pushNamedAndRemoveUntil`) y vuelve al Login. |

## 🏛️ Arquitectura
```
lib/
├── core/                       # Recursos compartidos
│   ├── constants/              # Colores, rutas y duraciones
│   ├── errors/                 # Failure
│   ├── themes/                 # Tema claro y oscuro
│   ├── utils/                  # Validadores y formato de fechas
│   └── widgets/                # PrimaryButton, CustomTextField, AppLogo (reutilizables)
├── data/                       # Capa de datos
│   ├── datasources/            # Fuentes simuladas con Future.delayed
│   ├── models/                 # UserModel, RecentItemModel (fromJson / toJson)
│   └── repositories/           # Implementaciones de los contratos
├── domain/                     # Capa de dominio (sin Flutter)
│   ├── entities/               # User, RecentItem
│   ├── exceptions/             # AuthException
│   ├── repositories/           # Contratos abstractos
│   └── usecases/               # LoginUser, RegisterUser, SendPasswordReset, LogoutUser, GetRecentItems
├── presentation/               # Capa de presentación
│   ├── blocs/                  # AuthBloc y HomeCubit
│   ├── pages/                  # Splash, Login, Register, ForgotPassword, Dashboard, tabs
│   ├── routes/                 # AppRouter (rutas con nombre)
│   └── widgets/                # AuthHeader, AuthScaffold, RecentItemCard
├── injection_container.dart    # Registro de dependencias con get_it
├── app.dart                    # MaterialApp, temas y rutas
└── main.dart                   # Punto de entrada
test/
├── domain/                     # Pruebas de casos de uso
├── utils/                      # Pruebas de validadores
└── widget_test.dart            # Flujo completo Splash → Login → Dashboard → Logout
```

**Flujo de dependencias:** `presentation → domain ← data`. La capa de dominio no conoce Flutter ni la fuente de datos; por eso cambiar la fuente simulada por una API real solo toca la capa `data`.

## 🧰 Tecnologías
- Flutter 3.47 o superior (usa el paquete `material_ui`) · Dart 3.13+
- `flutter_bloc` (gestión de estado) · `get_it` (inyección de dependencias) · `equatable`

## 🚀 Cómo ejecutar
```bash
git clone https://github.com/progradorpro/usermaster.git
cd usermaster
flutter pub get
flutter run            # en un emulador Android
flutter run -d chrome  # en el navegador
flutter test           # pruebas
```

> Si `flutter pub get` falla por la versión, actualiza Flutter con `flutter upgrade`.

## 🔄 CI/CD – Despliegue automático
El archivo [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml) se ejecuta en cada push a `main`: instala dependencias, corre `flutter analyze` y `flutter test`, compila la web con `--base-href /usermaster/` y la publica en GitHub Pages.

Configuración única en GitHub: **Settings → Pages → Source: GitHub Actions**.

## 🌿 Gitflow
| Rama | Contenido |
| :--- | :--- |
| `main` | Versión estable, etiqueta `v1.0.0` |
| `develop` | Integración |
| `feature/core-setup` | Tema, constantes, validadores y widgets reutilizables |
| `feature/domain-data` | Entidades, contratos, casos de uso y fuentes simuladas |
| `feature/splash-login` | Splash, Login, AuthBloc e inyección de dependencias |
| `feature/register-forgot-password` | Registro y recuperación de contraseña |
| `feature/dashboard` | Dashboard, Inicio, Perfil y cierre de sesión |
| `feature/ci-cd` | Pruebas y workflow de GitHub Pages |
| `release/v1.0.0` | Preparación de la versión |

Commits con [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/): `feat: add login UI`, `feat: add register_page`, `ci: deploy to github pages`…

## 👤 Autor
**Jose Fernando Morales** – [@progradorpro](https://github.com/progradorpro)
Análisis y Desarrollo de Software (ADSO) – SENA, Ficha 3312824.
