class DailyWorkModel {
  final int? id;
  final int workerId;
  final String workerName;
  final String date; // Format: yyyy-MM-dd
  final int diamondId;
  final String diamondName;
  final String worktype;
  final double size;
  final int price;

  DailyWorkModel({
    this.id,
    required this.workerId,
    required this.workerName,
    required this.date,
    required this.diamondId,
    required this.diamondName,
    required this.worktype,
    required this.size,
    required this.price,
  });

  // Convert to Map for database insertion
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'worker_id': workerId,
      'date': date,
      'diamond_id': diamondId,
      'worktype': worktype,
      'size': size,
      'price': price,
    };
  }

  // Create from database Map
  factory DailyWorkModel.fromMap(Map<String, dynamic> map) {
    return DailyWorkModel(
      id: map['id'] as int?,
      workerId: map['worker_id'] as int,
      workerName: map['worker_name'] as String,
      date: map['date'] as String,
      diamondId: map['diamond_id'] as int,
      diamondName: map['diamond_name'] as String,
      worktype: map['worktype'] as String,
      size: (map['size'] is int)
          ? (map['size'] as int).toDouble()
          : map['size'] as double,
      price: map['price'] as int,
    );
  }
}
