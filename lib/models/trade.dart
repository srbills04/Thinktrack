import 'dart:io';

/// Modelo que representa un registro de operación.
class Trade {
  Trade({
    required this.id,
    required this.instrument,
    required this.entryPrice,
    required this.exitPrice,
    required this.positionSize,
    this.rr,
    this.emotionBefore,
    this.emotionDuring,
    this.emotionAfter,
    this.notes,
    this.imagePath,
  });

  final String id;
  final String instrument;
  final double entryPrice;
  final double exitPrice;
  final double positionSize;
  final double? rr;
  final String? emotionBefore;
  final String? emotionDuring;
  final String? emotionAfter;
  final String? notes;
  final String? imagePath; // Ruta local del archivo

  /// Ganancia o pérdida calculada a partir de la entrada/salida y el tamaño.
  double get profit => (exitPrice - entryPrice) * positionSize;

  /// Getter de conveniencia para leer un archivo de imagen si existe.
  File? get imageFile => imagePath == null ? null : File(imagePath!);
}
