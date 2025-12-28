import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:diamondapp/databaseService.dart';

// Events
abstract class HomeEvent {}

class HomeLoadEvent extends HomeEvent {}

class LoadWorkerSummariesEvent extends HomeEvent {
  final DateTime date;

  LoadWorkerSummariesEvent(this.date);
}

// States
abstract class HomeState {}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadedState extends HomeState {
  final List<Map<String, dynamic>> workerSummaries;
  final DateTime selectedDate;

  HomeLoadedState({required this.workerSummaries, required this.selectedDate});
}

class HomeErrorState extends HomeState {
  final String error;

  HomeErrorState(this.error);
}

// BLoC
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitialState()) {
    on<HomeLoadEvent>(_onHomeLoad);
    on<LoadWorkerSummariesEvent>(_onLoadWorkerSummaries);
  }

  Future<void> _onHomeLoad(HomeLoadEvent event, Emitter<HomeState> emit) async {
    // Initial load with today's date
    final today = DateTime.now();
    add(LoadWorkerSummariesEvent(today));
  }

  Future<void> _onLoadWorkerSummaries(
    LoadWorkerSummariesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());

    try {
      final dateStr =
          '${event.date.year}-${event.date.month.toString().padLeft(2, '0')}-${event.date.day.toString().padLeft(2, '0')}';
      final summaries = await DatabaseService.instance.getWorkerDailySummary(
        dateStr,
      );

      emit(
        HomeLoadedState(workerSummaries: summaries, selectedDate: event.date),
      );
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}
