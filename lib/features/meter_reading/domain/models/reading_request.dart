class RegistrarLecturaRequest {
  final int medidorId;
  final double lecturaActual;
  final String fechaLectura;
  final String? observacion;

  RegistrarLecturaRequest({
    required this.medidorId,
    required this.lecturaActual,
    required this.fechaLectura,
    this.observacion,
  });

  factory RegistrarLecturaRequest.fromJson(Map<String, dynamic> json) {
    return RegistrarLecturaRequest(
      medidorId: json['medidor_id'] as int,
      lecturaActual: double.parse(json['lectura_actual'].toString()),
      fechaLectura: json['fecha_lectura'] as String,
      observacion: json['observacion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'medidor_id': medidorId,
      'lectura_actual': lecturaActual.toString(),
      'fecha_lectura': fechaLectura,
      'observacion': observacion,
    };
  }
}
