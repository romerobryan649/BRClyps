# BRClyps — paquete corregido para Codemagic

Este paquete contiene el código Flutter correcto de la interfaz BRClyps y un `codemagic.yaml` coherente con el flujo Android.

## Archivos que deben quedar en la raíz del repositorio GitHub

- `lib/main.dart`
- `pubspec.yaml`
- `analysis_options.yaml`
- `codemagic.yaml`

## Pasos de compilación que ejecutará Codemagic

1. Generar los archivos de plataforma Android con Flutter.
2. Ejecutar `flutter pub get`.
3. Ejecutar `flutter build apk --release`.

## Importante

Este es un prototipo de interfaz. No incluye todavía backend, cuentas reales, carga ni almacenamiento de videos, comentarios persistentes, pagos ni recompensas monetarias.

El archivo `lib/main.dart` de este paquete usa `package:flutter/material.dart`. No uses el `main.dart` de la aplicación de contador que produjo el error `material_ui`.

La compilación se configuró para `mac_mini_m2`, que fue la máquina que llegó a ejecutar Gradle en los registros compartidos.
