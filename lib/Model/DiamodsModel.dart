class DiamondsModel {
  final int id;
  final String name;

  DiamondsModel(this.id, this.name);

  factory DiamondsModel.fromMap(Map<String, dynamic> json) {
    return DiamondsModel(json['id'], json['name']);
  }
}
