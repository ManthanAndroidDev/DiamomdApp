class SizePriceModel {
  final int? id;
  final int diamondId;
  final double fromSize;
  final double toSize;
  final int taliya;
  final int pel;
  final int mathala;
  final int full;

  SizePriceModel({
    this.id,
    required this.diamondId,
    required this.fromSize,
    required this.toSize,
    required this.taliya,
    required this.pel,
    required this.mathala,
    required this.full,
  });

  /// Convert DB row → Model
  factory SizePriceModel.fromMap(Map<String, dynamic> map) {
    return SizePriceModel(
      id: map['id'] as int?,
      diamondId: map['diamond_id'] as int,
      fromSize: map['from_size'] as double,
      toSize: map['to_size'] as double,
      taliya: map['taliya'] as int,
      pel: map['pel'] as int,
      mathala: map['mathala'] as int,
      full: map['full'] as int,
    );
  }

  /// Convert Model → DB row
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'diamond_id': diamondId,
      'from_size': fromSize,
      'to_size': toSize,
      'taliya': taliya,
      'pel': pel,
      'mathala': mathala,
      'full': full,
    };
  }

  /// Get size range as string (e.g., "0.30-0.49")
  String getSizeRange() {
    return '${fromSize.toStringAsFixed(2)}-${toSize.toStringAsFixed(2)}';
  }
}
