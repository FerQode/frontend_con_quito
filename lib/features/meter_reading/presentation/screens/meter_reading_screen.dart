import 'package:flutter/material.dart';

class MeterReadingScreen extends StatefulWidget {
  const MeterReadingScreen({super.key});

  @override
  State<MeterReadingScreen> createState() => _MeterReadingScreenState();
}

class _MeterReadingScreenState extends State<MeterReadingScreen> {
  final TextEditingController _currentReadingController = TextEditingController();
  final double _previousReading = 1450.0;
  double? _calculatedConsumption;

  void _onReadingChanged(String val) {
    final current = double.tryParse(val);
    if (current != null && current >= _previousReading) {
      setState(() {
        _calculatedConsumption = current - _previousReading;
      });
    } else {
      setState(() {
        _calculatedConsumption = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toma de Lectura de Campo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Regante Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Cuenta: #REG-2026-042', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.amber.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                          child: const Text('Pendiente Mes Agosto', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.amber)),
                        ),
                      ],
                    ),
                    const Divider(height: 20),
                    const Text('Regante: Sr. Segundo Chimborazo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    const Text('Sector: Tumbaco - Hualauro, DMQ', style: TextStyle(fontSize: 13, color: Colors.grey)),
                    const Text('Medidor Nº: W-99823-Q', style: TextStyle(fontSize: 13, color: Colors.grey)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Reading Form
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Ingreso de Lectura de Agua (m³)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Lectura Anterior', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                const SizedBox(height: 4),
                                Text('$_previousReading m³', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const Text('15/Julio/2026', style: TextStyle(fontSize: 10, color: Colors.grey)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _currentReadingController,
                            keyboardType: TextInputType.number,
                            onChanged: _onReadingChanged,
                            decoration: const InputDecoration(
                              labelText: 'Lectura Actual (m³)',
                              border: OutlineInputBorder(),
                              suffixText: 'm³',
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (_calculatedConsumption != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.teal.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.teal.withOpacity(0.3)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Consumo Calculado:', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text('${_calculatedConsumption!.toStringAsFixed(1)} m³', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.teal)),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 20),

                    // Camera Photo Attach Button
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Captura fotográfica de medidor activada')),
                        );
                      },
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('Adjuntar Foto del Medidor'),
                    ),

                    const SizedBox(height: 20),

                    // Save Offline Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save_outlined),
                        label: const Text('Guardar Lectura (Offline)'),
                        onPressed: _calculatedConsumption != null
                            ? () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('¡Lectura guardada localmente en dispositivo! Se sincronizará al haber señal.'),
                                    backgroundColor: Colors.teal,
                                  ),
                                );
                                Navigator.pop(context);
                              }
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
