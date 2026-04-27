import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';
import '../../models/service_model.dart';
import 'service_request_screen.dart';
import 'profile_screen.dart';
import '../auth/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const _HomeContent(),
    const _SearchContent(),
    const _ServicesContent(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
          BottomNavigationBarItem(icon: Icon(Icons.build_circle_outlined), activeIcon: Icon(Icons.build_circle), label: 'Servicios'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

class _HomeContent extends StatefulWidget {
  const _HomeContent();
  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ServiceProvider>().loadCategorias());
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final sp = context.watch<ServiceProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('J&P Corporate Systems', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => sp.loadCategorias(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Barra de búsqueda
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: AppColors.textSecondary),
                    SizedBox(width: 12),
                    Text('¿Qué servicio técnico buscas?', style: TextStyle(color: AppColors.textHint)),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Banner descuento
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('20% de descuento', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                    const Text('En tu primer Soporte Remoto', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceRequestScreen())),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                        child: const Text('SOLICITAR AHORA', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 13)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Especialidades
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Especialidades', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                  TextButton(onPressed: () {}, child: const Text('Ver todas', style: TextStyle(color: AppColors.primary))),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: sp.categorias.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: sp.categorias.length > 4 ? 4 : sp.categorias.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (_, i) => _CategoriaItem(categoria: sp.categorias[i]),
                      ),
              ),
              const SizedBox(height: 20),

              // Técnicos certificados
              const Text('Expertos Certificados', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              SizedBox(
                height: 180,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (_, i) => _TechCard(index: i),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceRequestScreen())),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Solicitar Servicio', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _CategoriaItem extends StatelessWidget {
  final CategoriaModel categoria;
  const _CategoriaItem({required this.categoria});

  IconData _icon() {
    switch (categoria.icono) {
      case 'computer': return Icons.computer;
      case 'laptop': return Icons.laptop;
      case 'print': return Icons.print;
      case 'wifi': return Icons.wifi;
      case 'dns': return Icons.dns;
      case 'code': return Icons.code;
      case 'security': return Icons.security;
      default: return Icons.build;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ServiceRequestScreen())),
      child: Column(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(_icon(), color: AppColors.primary, size: 28),
          ),
          const SizedBox(height: 6),
          Text(categoria.nombre, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _TechCard extends StatelessWidget {
  final int index;
  const _TechCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final names = ['Ricardo Huamán', 'Andrea Mendoza', 'Carlos López'];
    final specs = ['Soporte PC', 'Networking', 'Laptops'];
    final prices = ['S/ 50', 'S/ 80', 'S/ 60'];

    return Container(
      width: 160,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            ),
            child: const Center(child: Icon(Icons.person, size: 50, color: AppColors.primary)),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                  child: Text(specs[index], style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 4),
                Text(names[index], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                Text('Desde ${prices[index]} por visita', style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchContent extends StatelessWidget {
  const _SearchContent();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: const Center(child: Text('Buscar técnicos')),
    );
  }
}

class _ServicesContent extends StatefulWidget {
  const _ServicesContent();
  @override
  State<_ServicesContent> createState() => _ServicesContentState();
}

class _ServicesContentState extends State<_ServicesContent> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ServiceProvider>().loadMisSolicitudes());
  }

  Color _estadoColor(String estado) {
    switch (estado) {
      case 'confirmado': return AppColors.success;
      case 'en_camino': return AppColors.info;
      case 'en_progreso': return AppColors.warning;
      case 'finalizado': return AppColors.textSecondary;
      case 'cancelado': return AppColors.error;
      default: return AppColors.urgMedia;
    }
  }

  @override
  Widget build(BuildContext context) {
    final sp = context.watch<ServiceProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Servicios')),
      body: sp.loading
          ? const Center(child: CircularProgressIndicator())
          : sp.solicitudes.isEmpty
              ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.build_circle_outlined, size: 64, color: AppColors.textHint), SizedBox(height: 16), Text('No tienes servicios aún')]))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: sp.solicitudes.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final s = sp.solicitudes[i];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(s.folio, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(color: _estadoColor(s.estado).withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                                child: Text(s.estado.toUpperCase(), style: TextStyle(color: _estadoColor(s.estado), fontSize: 11, fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(s.categoriaNombre ?? 'Servicio técnico', style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(s.descripcion, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                          if (s.tecnicoNombre != null) ...[
                            const SizedBox(height: 8),
                            Row(children: [
                              const Icon(Icons.person, size: 14, color: AppColors.primary),
                              const SizedBox(width: 4),
                              Text('Técnico: ${s.tecnicoNombre}', style: const TextStyle(fontSize: 13, color: AppColors.primary)),
                            ]),
                          ],
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
