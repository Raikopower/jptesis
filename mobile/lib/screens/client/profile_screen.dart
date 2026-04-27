import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ServiceProvider>().loadMisSolicitudes());
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final sp = context.watch<ServiceProvider>();
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Perfil'),
        actions: [IconButton(icon: const Icon(Icons.settings_outlined), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              color: AppColors.surface,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        backgroundImage: user?.avatarUrl != null ? NetworkImage(user!.avatarUrl!) : null,
                        child: user?.avatarUrl == null ? const Icon(Icons.person, size: 50, color: AppColors.primary) : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 32, height: 32,
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          child: const Icon(Icons.edit, size: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(user?.nombre ?? 'Usuario', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text(user?.correo ?? '', style: const TextStyle(color: AppColors.textSecondary)),
                  Text(user?.telefono ?? '', style: const TextStyle(color: AppColors.textSecondary)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _StatCard(value: sp.solicitudes.length.toString(), label: 'SERVICIOS', icon: Icons.build_circle_outlined),
                      const SizedBox(width: 16),
                      _StatCard(value: '12', label: 'FAVORITOS', icon: Icons.favorite_outline, iconColor: Colors.redAccent),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Últimos servicios
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Últimos servicios', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  TextButton(onPressed: () {}, child: const Text('Ver todo', style: TextStyle(color: AppColors.primary))),
                ],
              ),
            ),
            if (sp.solicitudes.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Column(children: [
                  Icon(Icons.history, size: 48, color: AppColors.textHint),
                  SizedBox(height: 8),
                  Text('No hay servicios recientes', style: TextStyle(color: AppColors.textSecondary)),
                ]),
              )
            else
              ...sp.solicitudes.take(3).map((s) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: Row(
                  children: [
                    Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.computer, color: AppColors.primary)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.categoriaNombre ?? 'Servicio', style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(s.tecnicoNombre != null ? '${s.tecnicoNombre} • ${s.folio}' : s.folio, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(children: [const Icon(Icons.star, color: AppColors.star, size: 14), const SizedBox(width: 2), Text(s.tecnicoCalificacion?.toStringAsFixed(1) ?? '-', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12))]),
                        const SizedBox(height: 2),
                        Text(s.precioFinal != null ? 'S/ ${s.precioFinal!.toStringAsFixed(2)}' : s.estado, style: TextStyle(color: s.precioFinal != null ? AppColors.primary : AppColors.textSecondary, fontWeight: FontWeight.w700, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              )),

            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _MenuItem(icon: Icons.person_outline, label: 'Editar perfil', onTap: () {}),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: _MenuItem(icon: Icons.notifications_outlined, label: 'Notificaciones', onTap: () {}),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: _MenuItem(icon: Icons.help_outline, label: 'Ayuda y Soporte', onTap: () {}),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () async {
                  await auth.logout();
                  if (!context.mounted) return;
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.error.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.error.withOpacity(0.2))),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: AppColors.error),
                      SizedBox(width: 8),
                      Text('Cerrar Sesión', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w700, fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color iconColor;
  const _StatCard({required this.value, required this.label, required this.icon, this.iconColor = AppColors.primary});

  @override
  Widget build(BuildContext context) => Container(
    width: 130,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(16)),
    child: Column(children: [
      Icon(icon, color: iconColor, size: 28),
      const SizedBox(height: 8),
      Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
      Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
    ]),
  );
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500))),
        const Icon(Icons.chevron_right, color: AppColors.textHint),
      ]),
    ),
  );
}
