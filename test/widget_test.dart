import 'package:flutter_test/flutter_test.dart';
import 'package:gestor_app/main.dart';

void main() {
  testWidgets('muestra la pantalla de inicio de sesion', (tester) async {
    await tester.pumpWidget(const GestorCupertinoApp());

    expect(find.text('GestorApp'), findsOneWidget);
    expect(find.text('Iniciar sesion'), findsOneWidget);
  });
}
