# Sensores e Geolocalização em Flutter

Projeto do Workshop Técnico de **Sensores e Geolocalização** (PUC Minas, Laboratório de Desenvolvimento para Dispositivos Móveis).

Um app Flutter com uma tela e quatro painéis, cada um mostrando uma parte do assunto:

| Painel | O que mostra | Pacote |
|---|---|---|
| Permissão | Pedir a permissão de localização e tratar a recusa | `geolocator` |
| GPS | Posição atual, precisão e distância até um ponto | `geolocator` |
| Movimento | Acelerômetro, giroscópio e magnetômetro em tempo real | `sensors_plus` |
| Bateria | Leitura contínua do GPS e o custo de bateria dela | `geolocator` |

## Como executar

Você precisa do Flutter SDK (`flutter doctor` sem erros) e de um emulador Android ou aparelho físico.
Versão testada: Flutter 3.50.0, Dart 3.14.0.

```bash
git clone https://github.com/lehsiilva/WorkShop-Sensores.git
cd WorkShop-Sensores/notificacoes
flutter pub get
flutter run
```

A pasta do app se chama `notificacoes` por herança do projeto anterior; o conteúdo é só de sensores.

### Testando no emulador Android

- **GPS:** abra *Extended controls* (botão `...`) > *Location*, escolha uma posição e clique em *Set location*. Para simular um trajeto, use *Routes*.
- **Sensores de movimento:** *Extended controls* > *Virtual sensors*, e mexa no aparelho virtual.
- **Permissão negada:** em *Configurações* do emulador, revogue a localização do app e abra de novo.
- **GPS desligado:** desligue a localização nas configurações rápidas do emulador.

Num aparelho físico, os sensores funcionam direto.

## Permissões

Android e iOS exigem duas coisas: **declarar** a permissão e **pedi-la** ao usuário em tempo de execução, quando ele pode negar. A segunda parte é feita pelo `LocationPermissionService`.

**Android** (`notificacoes/android/app/src/main/AndroidManifest.xml`):

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

**iOS** (`notificacoes/ios/Runner/Info.plist`): chave `NSLocationWhenInUseUsageDescription`, com o texto mostrado ao usuário.

Acelerômetro, giroscópio e magnetômetro **não** precisam de permissão.

## Estrutura do projeto

```
notificacoes/lib/
  main.dart                          # inicia o app
  screens/
    home_screen.dart                 # tela única, com os quatro painéis
  services/                          # lógica, sem interface
    sensor_service.dart              # ponto central: reúne e delega
    location_permition_service.dart  # permissões de localização
    gps_service.dart                 # posição e distância
    movimento_service.dart           # acelerômetro, giroscópio, magnetômetro
    bateria_service.dart             # leitura contínua e ciclo de vida
  widgets/                           # um painel por parte
    painel_permissao.dart
    painel_gps.dart
    painel_movimento.dart
    painel_bateria.dart
```

**Regra da arquitetura:** os *services* fazem o trabalho e os *widgets* só mostram o resultado. O `SensorService.instance` reúne os services num único lugar, sem duplicar a lógica de ninguém.

## Equipe

| Pessoa | Parte | Responsável |
|---|---|---|
| 1 | Fundamentos, arquitetura e README | Daniel Pimenta |
| 2 | Permissões | Thayná Andrade |
| 3 | Geolocalização | Lucas Reis |
| 4 | Sensores de movimento | Letícia Lopes |
| 5 | Bateria e ciclo de vida | Luis Felipe Rodrigues Almeida |
| 6 | Integração, tela e demonstração | — |

Detalhes da parte da bateria (teoria e roteiro de demonstração) em [`docs/pessoa5-bateria.md`](docs/pessoa5-bateria.md).

## Limitações conhecidas

- O `PainelMovimento` ainda não pausa os sensores quando o app vai para segundo plano. O `PainelBateria` já faz isso com `WidgetsBindingObserver` e o mesmo padrão pode ser reaproveitado.
- O sensor de proximidade não está incluído: o `sensors_plus` não o traz, e seria preciso o pacote `proximity_sensor`.
- O nome do pacote (`notificacoes`), o `applicationId` e o nome exibido vêm do projeto anterior. Renomear exige ajustar o import do teste e o bundle id.

## Referências

- geolocator: https://pub.dev/packages/geolocator
- sensors_plus: https://pub.dev/packages/sensors_plus
- Android, visão geral dos sensores: https://developer.android.com/develop/sensors-and-location/sensors/sensors_overview
- Android, localização: https://developer.android.com/develop/sensors-and-location/location