import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const BrclypsApp());
}

const neon = Color(0xFF39FF14);
const background = Color(0xFF080B09);
const surface = Color(0xFF151B17);

class BrclypsApp extends StatelessWidget {
  const BrclypsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BRClyps',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: neon,
          secondary: neon,
          surface: surface,
        ),
        useMaterial3: true,
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int selectedIndex = 0;

  static const pages = <Widget>[
    HomeFeedPage(),
    ExplorePage(),
    CreatePage(),
    RewardsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF101411),
        indicatorColor: neon.withOpacity(0.16),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            selectedIcon: Icon(Icons.play_circle_fill),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline, size: 29),
            selectedIcon: Icon(Icons.add_circle, size: 29),
            label: 'Crear',
          ),
          NavigationDestination(
            icon: Icon(Icons.card_giftcard_outlined),
            label: 'Premios',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class BrclypsBrand extends StatelessWidget {
  const BrclypsBrand({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 30.0 : 38.0;
    final fontSize = compact ? 20.0 : 25.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: neon,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            Icons.play_arrow_rounded,
            color: background,
            size: compact ? 23 : 30,
          ),
        ),
        const SizedBox(width: 9),
        Text('BRC',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            )),
        Text('lyps',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w900,
              color: neon,
            )),
      ],
    );
  }
}

class HomeFeedPage extends StatefulWidget {
  const HomeFeedPage({super.key});

  @override
  State<HomeFeedPage> createState() => _HomeFeedPageState();
}

class _HomeFeedPageState extends State<HomeFeedPage> {
  final Set<int> liked = {};

  final samples = const [
    ('@sofia.crea', 'Un pequeño momento, una gran sonrisa ✨', 'CREATIVIDAD'),
    ('@marco.pe', 'Descubriendo lugares increíbles 🇵🇪', 'VIAJES'),
    ('@brclyps', 'Tu próximo video puede inspirar a millones 💚', 'COMUNIDAD'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
          child: Row(
            children: [
              const BrclypsBrand(),
              const Spacer(),
              IconButton(
                onPressed: () => _showInfo(context, 'Notificaciones',
                    'Las notificaciones se conectarán en una próxima versión.'),
                icon: const Icon(Icons.notifications_none),
              ),
              IconButton(
                onPressed: () => _showInfo(
                    context, 'Mensajes', 'La mensajería estará disponible más adelante.'),
                icon: const Icon(Icons.send_outlined),
              ),
            ],
          ),
        ),
        Expanded(
          child: PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: samples.length,
            itemBuilder: (context, index) {
              final sample = samples[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF183B23),
                              Color(0xFF101A13),
                              Color(0xFF27352B),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 24,
                        left: 18,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.black45,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'VIDEO DE DEMOSTRACIÓN',
                            style: TextStyle(fontSize: 10, letterSpacing: 1),
                          ),
                        ),
                      ),
                      Center(
                        child: Container(
                          width: 94,
                          height: 94,
                          decoration: BoxDecoration(
                            color: neon.withOpacity(0.15),
                            shape: BoxShape.circle,
                            border: Border.all(color: neon, width: 2),
                          ),
                          child: const Icon(Icons.play_arrow_rounded,
                              color: neon, size: 62),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        right: 78,
                        bottom: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(sample.$1,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 7),
                            Text(sample.$2),
                            const SizedBox(height: 10),
                            Text('#${sample.$3}  #BRClyps',
                                style: const TextStyle(
                                    color: neon, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 12,
                        bottom: 25,
                        child: Column(
                          children: [
                            IconButton(
                              onPressed: () => setState(() {
                                liked.contains(index)
                                    ? liked.remove(index)
                                    : liked.add(index);
                              }),
                              icon: Icon(
                                liked.contains(index)
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: liked.contains(index)
                                    ? Colors.redAccent
                                    : Colors.white,
                                size: 29,
                              ),
                            ),
                            Text(liked.contains(index) ? '1' : '0',
                                style: const TextStyle(fontSize: 11)),
                            const SizedBox(height: 12),
                            IconButton(
                              onPressed: () => _showInfo(context, 'Comentarios',
                                  'Los comentarios reales se conectarán a la base de datos.'),
                              icon: const Icon(Icons.mode_comment_outlined),
                            ),
                            const Text('Comentar',
                                style: TextStyle(fontSize: 10)),
                            const SizedBox(height: 12),
                            IconButton(
                              onPressed: () => _showInfo(context, 'Compartir',
                                  'La función de compartir se habilitará en la siguiente etapa.'),
                              icon: const Icon(Icons.share_outlined),
                            ),
                            const Text('Compartir',
                                style: TextStyle(fontSize: 10)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BrclypsBrand(),
          const SizedBox(height: 24),
          const Text('Explora BRClyps',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          TextField(
            decoration: InputDecoration(
              hintText: 'Buscar videos y creadores',
              prefixIcon: const Icon(Icons.search, color: neon),
              filled: true,
              fillColor: surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Tendencias',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: ['Para ti', 'Música', 'Humor', 'Deportes', 'Viajes', 'Baile']
                .map((tag) => Chip(
                      label: Text('#$tag'),
                      backgroundColor: surface,
                      side: BorderSide(color: neon.withOpacity(0.25)),
                    ))
                .toList(),
          ),
          const SizedBox(height: 24),
          const Text('Pronto podrás descubrir creadores y videos.',
              style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const BrclypsBrand(),
            const SizedBox(height: 28),
            const Icon(Icons.video_call_outlined, size: 76, color: neon),
            const SizedBox(height: 18),
            const Text('Crea tu próximo BRClyp',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text(
              'Aquí conectaremos la cámara y la carga de videos de hasta 15 segundos.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: neon,
                foregroundColor: background,
              ),
              onPressed: () => _showInfo(context, 'Publicar video',
                  'La carga de videos reales aún no está conectada.'),
              icon: const Icon(Icons.add),
              label: const Text('Preparar publicación'),
            ),
          ],
        ),
      ),
    );
  }
}

class RewardsPage extends StatelessWidget {
  const RewardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BrclypsBrand(),
          const SizedBox(height: 28),
          const Text('Monedas y recompensas',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF214A29), Color(0xFF111B14)],
              ),
              border: Border.all(color: neon.withOpacity(0.45)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.diamond_outlined, color: neon, size: 34),
                SizedBox(height: 12),
                Text('Saldo de demostración',
                    style: TextStyle(color: Colors.white70)),
                Text('0 monedas',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: neon)),
                SizedBox(height: 8),
                Text(
                  'No representa dinero ni un derecho de cobro. El sistema real se diseñará y verificará antes de activarse.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('Oportunidades',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const ListTile(
            leading: Icon(Icons.emoji_events_outlined, color: neon),
            title: Text('Retos de la comunidad'),
            subtitle: Text('Próximamente'),
          ),
          const ListTile(
            leading: Icon(Icons.card_giftcard, color: neon),
            title: Text('Regalos virtuales'),
            subtitle: Text('Próximamente'),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Align(
              alignment: Alignment.centerLeft, child: BrclypsBrand()),
          const SizedBox(height: 34),
          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: neon.withOpacity(0.15),
              border: Border.all(color: neon, width: 2),
            ),
            child: const Icon(Icons.person, size: 52, color: neon),
          ),
          const SizedBox(height: 12),
          const Text('Tu perfil BRClyps',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const Text('@nuevo_creador',
              style: TextStyle(color: Colors.white60)),
          const SizedBox(height: 20),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ProfileStat(value: '0', label: 'Videos'),
              _ProfileStat(value: '0', label: 'Seguidores'),
              _ProfileStat(value: '0', label: 'Seguidos'),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _showInfo(context, 'Editar perfil',
                  'La edición de perfil se conectará cuando exista el registro de usuarios.'),
              child: const Text('Editar perfil'),
            ),
          ),
          const SizedBox(height: 18),
          const Text('Tus publicaciones aparecerán aquí.',
              style: TextStyle(color: Colors.white60)),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
          Text(label,
              style: const TextStyle(color: Colors.white60, fontSize: 12)),
        ],
      );
}

void _showInfo(BuildContext context, String title, String message) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: surface,
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Entendido', style: TextStyle(color: neon)),
        ),
      ],
    ),
  );
}
