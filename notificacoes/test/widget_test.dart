// Teste de fumaça: verifica se o app abre sem erro e mostra a tela inicial.
// (O teste de contador do template do Flutter foi removido: o app não tem contador.)

import 'package:flutter_test/flutter_test.dart';

import 'package:notificacoes/main.dart';

void main() {
  testWidgets('App abre e mostra a tela inicial', (WidgetTester tester) async {
    // Monta o app e desenha o primeiro quadro.
    await tester.pumpWidget(const WorkshopApp());

    // O painel de GPS da tela inicial deve aparecer.
    expect(find.text('Geolocalização (GPS)'), findsOneWidget);
  });
}
