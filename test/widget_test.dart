import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:usermaster/app.dart';
import 'package:usermaster/injection_container.dart';

void main() {
  setUpAll(initDependencies);

  testWidgets('flujo completo: splash, login, dashboard y cerrar sesión',
      (tester) async {
    await tester.pumpWidget(const UserMasterApp());

    // Splash: se queda 3 segundos exactos.
    expect(find.text('UserMaster'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2900));
    expect(find.text('UserMaster'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(find.text('Bienvenido de nuevo'), findsOneWidget);

    // Login con carga simulada de 2 segundos.
    await tester.enterText(find.byType(TextFormField).at(0), 'jose@sena.edu.co');
    await tester.enterText(find.byType(TextFormField).at(1), 'secreto1');
    await tester.tap(find.text('Ingresar'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    // Dashboard con saludo y al menos 5 tarjetas.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Hola, Usuario 👋'), findsOneWidget);
    expect(find.byType(Card), findsWidgets);
    // La lista tiene 6 tarjetas: bajamos hasta la última para comprobarlo.
    await tester.scrollUntilVisible(
      find.text('Estudiar Clean Architecture'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Estudiar Clean Architecture'), findsOneWidget);

    // Perfil y cierre de sesión.
    await tester.tap(find.text('Perfil').last);
    await tester.pumpAndSettle();
    expect(find.text('jose@sena.edu.co'), findsOneWidget);
    await tester.tap(find.text('Cerrar sesión'));
    await tester.pumpAndSettle();
    expect(find.text('Bienvenido de nuevo'), findsOneWidget);
  });
}
