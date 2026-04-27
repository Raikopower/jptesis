import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../providers/service_provider.dart';
import '../../services/api_service.dart';
import '../../config/api_config.dart';
import 'booking_confirmed_screen.dart';

class TechnicianOffersScreen extends StatefulWidget {
  final int solicitudId;
  const TechnicianOffersScreen({super.key, required this.solicitudId});
  @override
  State<TechnicianOffersScreen> createState() => _TechnicianOffersScreenState();
}

class _TechnicianOffersScreenState extends State<TechnicianOffersScreen> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ServiceProvider>().loadOfertas(widget.solicitudId));
  }

  Future<void> _seleccionar(int ofertaId, String tecnicoNombre) async {
    setState(() => _loading = true);
    final result = await ApiService.post(ApiConfig.acceptOffer(ofertaId), {});
    setState(() => _loading = false);
    if (!mounted) return;
    if (result['success']) {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (_) => BookingConfirmedScreen(solicitudId: widget.solicitudId, tecnicoNombre: tecnicoNombre),
      ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result['error']), backgroundColor: AppColors.error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final sp = context.watch<ServiceProvider>();
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('J&P Tech Support'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ofertas Recibidas', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                Text('${sp.ofertas.length} técnicos especializados están listos para ayudarte con tu solicitud de Soporte PC.', style: const TextStyle(color: AppColors.textSecondary)),
              ],
            ),
          ),
          Expanded(
            child: sp.loading
                ? const Center(child: CircularProgressIndicator())
                : sp.ofertas.isEmpty
                    ? const Center(child: Text('Esperando ofertas de técnicos...'))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: sp.ofertas.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) {
                          final o = sp.ofertas[i];
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Stack(children: [
                                      CircleAvatar(radius: 30, backgroundColor: AppColors.primary.withOpacity(0.1), child: const Icon(Icons.person, size: 30, color: AppColors.primary)),
                                      Positioned(bottom: 0, right: 0, child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.white, blurRadius: 2, spreadRadius: 1)]))),
                                    ]),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(o.nombre ?? 'Técnico', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                                          Row(children: [
                                            const Icon(Icons.star, color: AppColors.star, size: 14),
                                            const SizedBox(width: 2),
                                            Text('${o.calificacionPromedio.toStringAsFixed(1)} (${o.totalResenas})', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                          ]),
                                          Container(
                                            margin: const EdgeInsets.only(top: 4),
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(4)),
                                            child: Text(o.especialidad ?? 'SOPORTE PC', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                const Divider(),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('PRECIO OFERTA', style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w700)),
                                        Text('S/. ${o.precio.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primary)),
                                      ],
                                    ),
                                    ElevatedButton(
                                      onPressed: _loading ? null : () => _seleccionar(o.id, o.nombre ?? 'Técnico'),
                                      style: ElevatedButton.styleFrom(minimumSize: const Size(120, 44)),
                                      child: const Text('SELECCIONAR'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.primary.withOpacity(0.2))),
            child: Row(
              children: [
                const Icon(Icons.shield_outlined, color: AppColors.primary),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Seguridad J&P Garantizada', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Todos nuestros técnicos han pasado por un proceso de verificación de identidad y capacidad técnica.', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(6)), child: const Text('SLA\n99.8%', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700))),
                    const SizedBox(height: 4),
                    Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(6)), child: const Text('Soporte\n24/7', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
