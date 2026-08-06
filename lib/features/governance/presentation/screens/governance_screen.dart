import 'package:flutter/material.dart';

class GovernanceScreen extends StatelessWidget {
  const GovernanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gobernanza y Padrón Hídrico'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.groups_outlined), text: 'Asambleas y Acuerdos'),
              Tab(icon: Icon(Icons.badge_outlined), text: 'Padrón de Regantes'),
            ],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
          ),
        ),
        body: TabBarView(
          children: [
            // Assemblies Tab
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                _AssemblyCard(
                  title: 'Asamblea General Ordinaria 2026',
                  date: '25 de Agosto, 2026 - 09:00 AM',
                  location: 'Casa Comunal Tumbaco, Quito',
                  status: 'CONVOCADA',
                  quorum: 'Quorum requerido: 50% + 1 socios',
                ),
                SizedBox(height: 12),
                _AssemblyCard(
                  title: 'Aprobación de Obra: Mejora Canales de Riego',
                  date: '10 de Junio, 2026',
                  location: 'Sector Yaruquí',
                  status: 'APROBADA',
                  quorum: 'Votación: 88% a favor (Aprobado)',
                ),
              ],
            ),

            // Regantes Directory Tab
            ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Buscar por cédula, RUC o nombre de regante...',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16),
                ListTile(
                  leading: CircleAvatar(child: Text('SC')),
                  title: Text('Segundo Chimborazo'),
                  subtitle: Text('CI: 1712345678 • Sector: Tumbaco - Hualauro'),
                  trailing: Chip(label: Text('Al Día'), backgroundColor: Colors.tealAccent),
                ),
                Divider(),
                ListTile(
                  leading: CircleAvatar(child: Text('CM')),
                  title: Text('Carlos Montaluisa'),
                  subtitle: Text('RUC: 1709876543001 • Sector: Yaruquí'),
                  trailing: Chip(label: Text('Al Día'), backgroundColor: Colors.tealAccent),
                ),
                Divider(),
                ListTile(
                  leading: CircleAvatar(child: Text('AA')),
                  title: Text('Asociación Agrícola Yaruquí'),
                  subtitle: Text('RUC: 1790011223001 • 15 Medidores Colectivos'),
                  trailing: Chip(label: Text('Mora 1 Mes'), backgroundColor: Colors.amberAccent),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AssemblyCard extends StatelessWidget {
  final String title;
  final String date;
  final String location;
  final String status;
  final String quorum;

  const _AssemblyCard({
    required this.title,
    required this.date,
    required this.location,
    required this.status,
    required this.quorum,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(status, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.white)),
                  backgroundColor: status == 'CONVOCADA' ? Colors.blue.shade700 : Colors.teal.shade700,
                ),
                const Icon(Icons.gavel, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey),
                const SizedBox(width: 6),
                Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.place_outlined, size: 14, color: Colors.grey),
                const SizedBox(width: 6),
                Text(location, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const Divider(height: 20),
            Text(quorum, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF007791))),
          ],
        ),
      ),
    );
  }
}
