import 'package:material_ui/material_ui.dart';

/// Estructura común de las pantallas de autenticación: contenido centrado,
/// con desplazamiento y un ancho máximo para que se vea bien en la web.
class AuthScaffold extends StatelessWidget {
  final Widget child;
  final bool showBackButton;

  const AuthScaffold({
    super.key,
    required this.child,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showBackButton
          ? AppBar(
              backgroundColor: Colors.transparent,
              foregroundColor: Theme.of(context).colorScheme.onSurface,
              elevation: 0,
            )
          : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
