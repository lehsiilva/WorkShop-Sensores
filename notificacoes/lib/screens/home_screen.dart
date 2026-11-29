import 'package:flutter/material.dart';
import '../widgets/painel_bateria.dart';
import '../widgets/painel_gps.dart';
import '../widgets/painel_movimento.dart';
import '../widgets/painel_permissao.dart';

/// Tela única do app (Pessoa 6): um bloco por parte do workshop,
/// na mesma ordem da apresentação.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sensores e Geolocalização')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          // Pessoa 2: Permissões de localização
          PermissionPanel(),
          // O PermissionPanel não tem margem própria; este espaço o separa do próximo card.
          SizedBox(height: 16),
          // Pessoa 3: Geolocalização (GPS)
          PainelGps(),
          // Pessoa 4: Sensores de movimento
          PainelMovimento(),
          // Pessoa 5: Bateria e ciclo de vida (leitura contínua do GPS)
          // Mesmo padrão do PainelGps: o painel cria o próprio serviço.
          // Quando o SensorService compilar, a Pessoa 6 pode trocar por
          // PainelBateria(service: SensorService.instance.bateria).
          PainelBateria(),
        ],
      ),
    );
  }
}
