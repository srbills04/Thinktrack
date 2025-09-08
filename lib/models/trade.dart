import 'dart:io';

/// Model representing a single trade entry.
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
  final String? imagePath; // Local file path

  /// Profit or loss calculated from entry/exit and size.
  double get profit => (exitPrice - entryPrice) * positionSize;

  /// Convenience getter to read an image file if present.
  File? get imageFile =>
      imagePath == null ? null : File(imagePath!);
}
