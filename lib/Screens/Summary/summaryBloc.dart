import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:diamondapp/databaseService.dart';

// Events
abstract class SummaryEvent {}

class LoadWorkerSummariesEvent extends SummaryEvent {
  final int month;
  final int year;
  final int? workerId; // null means all workers
  final int? diamondId; // null means all diamond types

  LoadWorkerSummariesEvent({
    required this.month,
    required this.year,
    this.workerId,
    this.diamondId,
  });
}

// States
abstract class SummaryState {}

class SummaryInitialState extends SummaryState {}

class SummaryLoadingState extends SummaryState {}

class SummaryLoadedState extends SummaryState {
  final List<Map<String, dynamic>> workerSummaries;

  SummaryLoadedState(this.workerSummaries);
}

class SummaryErrorState extends SummaryState {
  final String error;

  SummaryErrorState(this.error);
}

// BLoC
class SummaryBloc extends Bloc<SummaryEvent, SummaryState> {
  SummaryBloc() : super(SummaryInitialState()) {
    on<LoadWorkerSummariesEvent>(_onLoadWorkerSummaries);
  }

  Future<void> _onLoadWorkerSummaries(
    LoadWorkerSummariesEvent event,
    Emitter<SummaryState> emit,
  ) async {
    emit(SummaryLoadingState());

    try {
      // Get all workers
      final workers = await DatabaseService.instance.getWorkersWithWorkTypes();

      // Filter by workerId if specified
      final filteredWorkers = event.workerId != null
          ? workers.where((w) => w.workerId == event.workerId).toList()
          : workers;

      List<Map<String, dynamic>> summaries = [];

      // Get number of days in the month
      int daysInMonth = DateTime(event.year, event.month + 1, 0).day;

      for (var worker in filteredWorkers) {
        int totalNang = 0;
        double totalCarat = 0.0;
        double totalAmount = 0.0;

        // Loop through all days in the month
        for (int day = 1; day <= daysInMonth; day++) {
          final date = DateTime(event.year, event.month, day);
          final dateStr =
              '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

          // Get work entries for this worker on this date
          var entries = await DatabaseService.instance
              .getDailyWorksByWorkerAndDate(worker.workerId, dateStr);

          // Filter by diamond type if specified
          if (event.diamondId != null) {
            entries = entries
                .where((e) => e.diamondId == event.diamondId)
                .toList();
          }

          // Calculate totals
          for (var entry in entries) {
            totalNang++;
            totalCarat += entry.size;
            totalAmount += entry.price;
          }
        }

        // Only add if there's work for this worker in this month
        if (totalNang > 0) {
          summaries.add({
            'worker_id': worker.workerId,
            'worker_name': worker.name,
            'total_nang': totalNang,
            'total_carat': totalCarat,
            'total_amount': totalAmount,
          });
        }
      }

      emit(SummaryLoadedState(summaries));
    } catch (e) {
      emit(SummaryErrorState(e.toString()));
    }
  }
}
