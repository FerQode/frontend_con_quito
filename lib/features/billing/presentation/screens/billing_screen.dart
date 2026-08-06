import 'package:flutter/material.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Facturación Electrónica SRI'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(selected: true, label: const Text('Todas'), onSelected: (_) {}),
                const SizedBox(width: 8),
                FilterChip(selected: false, label: const Text('Autorizadas SRI'), onSelected: (_) {}),
                const SizedBox(width: 8),
                FilterChip(selected: false, label: const Text('Pendientes Pago'), onSelected: (_) {}),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Bill Items
          const _InvoiceCard(
            invoiceNum: '001-002-000045892',
            clientName: 'Comunidad de Regantes El Quinche',
            date: '02/Ago/2026',
            total: 125.50,
            sriStatus: 'AUTORIZADO',
            accessKey: '0208202601179238491000120010020000458921234567819',
          ),
          const SizedBox(height: 12),
          const _InvoiceCard(
            invoiceNum: '001-002-000045891',
            clientName: 'Sr. Carlos Montaluisa',
            date: '01/Ago/2026',
            total: 18.20,
            sriStatus: 'AUTORIZADO',
            accessKey: '0108202601179238491000120010020000458911234567812',
          ),
          const SizedBox(height: 12),
          const _InvoiceCard(
            invoiceNum: '001-002-000045890',
            clientName: 'Asociación Agrícola Yaruquí',
            date: '28/Jul/2026',
            total: 340.00,
            sriStatus: 'PENDIENTE',
            accessKey: '2807202601179238491000120010020000458901234567810',
          ),
        ],
      ),
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  final String invoiceNum;
  final String clientName;
  final String date;
  final double total;
  final String sriStatus;
  final String accessKey;

  const _InvoiceCard({
    required this.invoiceNum,
    required this.clientName,
    required this.date,
    required this.total,
    required this.sriStatus,
    required this.accessKey,
  });

  @override
  Widget build(BuildContext context) {
    final isAutorizado = sriStatus == 'AUTORIZADO';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(invoiceNum, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isAutorizado ? Colors.teal.withOpacity(0.15) : Colors.orange.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    sriStatus,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isAutorizado ? Colors.teal : Colors.orange.shade800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(clientName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Fecha: $date', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text('\$${total.toStringAsFixed(2)} USD', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF007791))),
              ],
            ),
            const SizedBox(height: 6),
            Text('Clave Acceso: $accessKey', style: const TextStyle(fontSize: 10, color: Colors.grey, fontFamily: 'monospace')),
            const Divider(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                  label: const Text('Ver RIDE'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Generando comprobante RIDE PDF para factura $invoiceNum')),
                    );
                  },
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  icon: const Icon(Icons.code_outlined, size: 18),
                  label: const Text('XML'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Descargando comprobante XML firmado electrónicamente')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
