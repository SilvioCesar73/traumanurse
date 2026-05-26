# Trauma Nurse

Trauma Nurse é um aplicativo Flutter/Dart voltado à avaliação neurológica no trauma em contexto educacional, clínico-simulado e de apoio ao raciocínio. O app organiza registros da Escala de Coma de Glasgow, GCS-P/Glasgow modificada, sinais e sintomas, necessidades humanas básicas, sugestões diagnósticas/resultados/intervenções baseadas em CIPE e plano assistencial.

## Objetivo

Apoiar o ensino, a simulação e o raciocínio clínico em enfermagem no contexto do trauma, mantendo rastreabilidade entre sinais/sintomas selecionados e sugestões de plano assistencial.

O aplicativo não substitui avaliação profissional, julgamento clínico do enfermeiro, protocolos institucionais ou decisões da equipe de saúde. A interpretação da GCS é uma classificação da escala, não um diagnóstico médico ou diagnóstico de enfermagem definitivo.

## Tecnologias utilizadas

- Flutter
- Dart
- Hive
- Drift/SQLite
- PDF/Printing

## Instalação das dependências

```bash
flutter pub get
```

## Regeneração de arquivos gerados

Sempre que modelos Hive ou Drift forem alterados, regerar os arquivos `.g.dart` com:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Execução no navegador

```bash
flutter run -d chrome
```

## Testes

```bash
flutter test
```

## Política de retenção de dados

Os dados são armazenados localmente no dispositivo e excluídos automaticamente após 12 horas. O usuário também pode excluir registros manualmente na tela de resultados salvos.

## Privacidade e minimização de dados

Recomenda-se utilizar código de identificação e minimizar dados pessoais identificáveis. O campo principal deve ser usado preferencialmente como código de identificação, número temporário, pulseira, ocorrência ou outro marcador assistencial, e não necessariamente como prontuário nominal.

## Arquivos de dados

Os arquivos efetivamente carregados pelo app estão declarados no `pubspec.yaml`:

- `assets/data/sinais_sintomas_tce.json`
- `assets/data/Diagnosticos_Completos.json`
- `assets/images/`

Arquivos antigos, duplicados ou não carregados foram movidos para `docs/legacy/` para preservação histórica sem duplicar carregamento pelo aplicativo.
