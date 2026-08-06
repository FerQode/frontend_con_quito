import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text('Junta de Regadío Quito', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Sistema ERP & Gobernanza Hídrica', style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.85))),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync_rounded),
            tooltip: 'Sincronizar Datos Campo',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sincronizando 3 lecturas pendientes con el ERP...')),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Banner (Offline / Online Indicator)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF2A9D8F).withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF2A9D8F).withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.wifi_rounded, color: Color(0xFF2A9D8F)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Modo Conectado (En Línea)', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E2923))),
                        Text('Backend ERP & SRI Ecuador operativos. Ready for Offline Sync.', style: TextStyle(fontSize: 12, color: Color(0xFF475569))),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Text('Resumen del Sistema', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),

            // KPI Grid
            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: const [
                _KpiCard(title: 'Medidores Activos', value: '1,420', icon: Icons.water_drop_outlined, color: Colors.blue),
                _KpiCard(title: 'Lecturas Pendientes', value: '3 local', icon: Icons.offline_pin_outlined, color: Colors.amber),
                _KpiCard(title: 'Facturas SRI', value: '98.5%', icon: Icons.receipt_long_outlined, color: Colors.teal),
                _KpiCard(title: 'Consumo Mensual', value: '45,200 m³', icon: Icons.speed_outlined, color: Colors.brown),
              ],
            ),

            const SizedBox(height: 24),

            Text('Módulos Principales', style: theme.textTheme.titleLarge),
            const SizedBox(height: 12),

            // Main Action Modules
            _ModuleCard(
              title: 'Toma de Lecturas en Campo',
              subtitle: 'Captura offline m³, fotos de medidores y alertas',
              icon: Icons.edit_calendar_outlined,
              badgeText: 'Offline-First',
              badgeColor: Colors.amber,
              onTap: () => context.push('/meter-reading'),
            ),
            const SizedBox(height: 12),
            _ModuleCard(
              title: 'Facturación Electrónica SRI',
              subtitle: 'Consulta de comprobantes autorizados, RIDEs PDF y XML',
              icon: Icons.receipt_outlined,
              badgeText: 'SRI Ecuador',
              badgeColor: Colors.teal,
              onTap: () => context.push('/billing'),
            ),
            const SizedBox(height: 12),
            _ModuleCard(
              title: 'Asistente IA RAG',
              subtitle: 'Consultas inteligentes sobre estatutos, agua y normativa',
              icon: Icons.auto_awesome_outlined,
              badgeText: 'Gemini RAG',
              badgeColor: Colors.purple,
              onTap: () => context.push('/rag-chat'),
            ),
            const SizedBox(height: 12),
            _ModuleCard(
              title: 'Gobernanza y Regantes',
              subtitle: 'Padrón de socios, asambleas y votaciones hídricas',
              icon: Icons.gavel_outlined,
              badgeText: 'Gobernanza',
              badgeColor: Colors.blueGrey,
              onTap: () => context.push('/governance'),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final MaterialColor color;

  const _KpiCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 2),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String badgeText;
  final Color badgeColor;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.badgeText,
    required this.badgeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: theme.colorScheme.primary, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: badgeColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(badgeText, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
