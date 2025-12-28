class WorkerWithTypesModel {
  final int workerId;
  final String name;
  final List<String> workTypes;

  WorkerWithTypesModel({
    required this.workerId,
    required this.name,
    required this.workTypes,
  });

  factory WorkerWithTypesModel.fromMap(Map<String, dynamic> map) {
    return WorkerWithTypesModel(
      workerId: map['worker_id'],
      name: map['worker_name'],
      workTypes: List<String>.from(map['worktypes'] ?? []),
    );
  }

  factory WorkerWithTypesModel.object() {
    return WorkerWithTypesModel(
      workerId: 0,
      name: '',
      workTypes: [],
    );
  }
}
