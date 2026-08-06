import 'package:flutter_test/flutter_test.dart';
import 'package:con_quito_app/features/meter_reading/domain/models/reading_request.dart';

void main() {
  group('RegistrarLecturaRequest SDD/TDD Model Tests', () {
    test('Serializes to JSON matching OpenAPI spec', () {
      final request = RegistrarLecturaRequest(
        medidorId: 42,
        lecturaActual: 1540.50,
        fechaLectura: '2026-08-05',
        observacion: 'Medidor en perfecto estado',
      );

      final json = request.toJson();

      expect(json['medidor_id'], 42);
      expect(json['lectura_actual'], '1540.5');
      expect(json['fecha_lectura'], '2026-08-05');
      expect(json['observacion'], 'Medidor en perfecto estado');
    });

    test('Deserializes from OpenAPI JSON response', () {
      final json = {
        'medidor_id': 99,
        'lectura_actual': '2050.75',
        'fecha_lectura': '2026-08-01',
        'observacion': null,
      };

      final request = RegistrarLecturaRequest.fromJson(json);

      expect(request.medidorId, 99);
      expect(request.lecturaActual, 2050.75);
      expect(request.fechaLectura, '2026-08-01');
      expect(request.observacion, null);
    });
  });
}
