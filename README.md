# BRClyps — versión inicial del proyecto Flutter

**Marca:** BRClyps  
**Eslogan:** MIRA, DISFRUTA Y CREA  
**Identidad:** negro + verde neón.

## Qué incluye
- Aplicación Flutter con navegación inferior.
- Inicio con feed vertical de tarjetas de demostración.
- Explorar y campo de búsqueda visual.
- Pantalla Crear.
- Pantalla de monedas/recompensas de demostración.
- Perfil de demostración.
- Interacciones locales de interfaz (por ejemplo, marcar "me gusta").

## Limitaciones importantes
Esta entrega es un **prototipo de interfaz**, no una red social lista para producción. No tiene todavía:
- autenticación ni cuentas reales;
- carga, almacenamiento o reproducción de videos reales;
- comentarios, seguidores, búsqueda conectada ni notificaciones;
- pagos, retiros ni recompensas monetarias;
- moderación, reportes, bloqueo ni controles de seguridad.

No hay saldo real en la pantalla de recompensas. No se debe prometer dinero por vistas. Antes de activar recompensas o pagos hay que diseñar reglas transparentes, financiación sostenible, prevención de fraude y cumplimiento de políticas de tiendas y anuncios.

## Cómo convertirlo en un proyecto Android compilable
Este ZIP contiene el código Dart y la configuración de paquetes, pero no contiene las carpetas de plataforma Android/Gradle generadas por Flutter. En un entorno con Flutter SDK se debe:
1. Crear un proyecto Flutter nuevo.
2. Copiar `lib/main.dart`, `pubspec.yaml` y `analysis_options.yaml` a la raíz del proyecto.
3. Ejecutar `flutter pub get`.
4. Ejecutar `flutter run` para probar en un dispositivo.
5. Configurar firma y ejecutar `flutter build appbundle` para generar el AAB, después de las pruebas.

La compilación requiere Flutter SDK y herramientas Android; no se puede instalar este ZIP directamente como APK. La conexión de Firebase y el backend será una etapa posterior.
