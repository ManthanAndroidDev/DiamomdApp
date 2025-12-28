class WorkersModel {
  final int id;
  final String name;

  WorkersModel({required this.id, required this.name});

  /// Convert DB row → Model
  factory WorkersModel.fromMap(Map<String, dynamic> map) {
    return WorkersModel(id: map['id'] as int, name: map['name'] as String);
  }

  /// Convert Model → DB row
  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name};
  }
}
