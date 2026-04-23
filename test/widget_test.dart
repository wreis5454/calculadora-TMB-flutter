import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:piloto/main.dart';

/// Teste principal da aplicação
void main() {
  testWidgets('LoginHome displays correctly', (WidgetTester tester) async {
    // Constrói o app e carrega o primeiro frame
    await tester.pumpWidget(const MyApp());

    // Verifica se o título "Calculadora TMB" é exibido
    expect(find.text('Calculadora TMB'), findsOneWidget);

    // Verifica se o subtítulo é exibido
    expect(
      find.text('Calcule sua Taxa Metabólica Basal e acompanhe sua evolução'),
      findsOneWidget,
    );

    // Verifica se o botão "Começar" é exibido
    expect(find.text('Começar'), findsOneWidget);

    // Clica no botão e aguarda a navegação
    await tester.tap(find.text('Começar'));
    await tester.pumpAndSettle();

    // Após a navegação, verifica se a LoginPage é exibida
    expect(
      find.text('Bem-vindo de Volta! Por favor, faça login para continuar.'),
      findsOneWidget,
    );
  });
}
