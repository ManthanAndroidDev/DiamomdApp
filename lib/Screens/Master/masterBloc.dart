import 'package:diamondapp/Model/DiamodsModel.dart';
import 'package:diamondapp/Model/SizePriceModel.dart';
import 'package:diamondapp/Model/WorkerWithTypeModel.dart';
import 'package:diamondapp/databaseService.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MasterBloc extends Bloc<MasterEvent, MasterState> {
  MasterBloc() : super(MasterInitialState()) {
    on<MasterLoadEvent>((event, emit) async {
      emit(MasterLoadingState());

      List<DiamondsModel> diamonds = await DatabaseService.instance
          .getDiamonds();

      List<WorkerWithTypesModel> workers = await DatabaseService.instance
          .getWorkersWithWorkTypes();

      emit(MasterLoadedState(diamonds, workers));
    });

    on<MasterSubmitEvent>((event, emit) async {
      emit(MasterLoadingState());

      try {
        final workerId = await DatabaseService.instance.insertWorker(
          event.name,
        );
        await DatabaseService.instance.insertWorkerWorkTypes(
          workerId,
          event.workTypes,
        );

        emit(MasterSubmitSuccessState());
      } catch (e) {
        emit(MasterSubmitErrorState(e.toString()));
      }
    });

    on<MasterLoadSizePricesEvent>((event, emit) async {
      try {
        final sizePrices = await DatabaseService.instance
            .getSizePricesByDiamondId(event.diamondId);
        emit(MasterSizePricesLoadedState(event.diamondId, sizePrices));
      } catch (e) {
        emit(MasterSubmitErrorState(e.toString()));
      }
    });

    on<MasterSaveSizePricesEvent>((event, emit) async {
      emit(MasterLoadingState());

      try {
        await DatabaseService.instance.insertSizePrices(
          event.diamondId,
          event.prices,
        );
        emit(MasterSizePricesSavedState());
      } catch (e) {
        emit(MasterSubmitErrorState(e.toString()));
      }
    });
  }
}

abstract class MasterEvent {}

class MasterLoadEvent extends MasterEvent {}

class MasterSubmitEvent extends MasterEvent {
  final String name;
  final List<String> workTypes;

  MasterSubmitEvent(this.name, this.workTypes);
}

class MasterLoadSizePricesEvent extends MasterEvent {
  final int diamondId;

  MasterLoadSizePricesEvent(this.diamondId);
}

class MasterSaveSizePricesEvent extends MasterEvent {
  final int diamondId;
  final List<SizePriceModel> prices;

  MasterSaveSizePricesEvent(this.diamondId, this.prices);
}

abstract class MasterState {}

class MasterInitialState extends MasterState {}

class MasterLoadingState extends MasterState {}

class MasterLoadedState extends MasterState {
  List<DiamondsModel> diamonds;
  List<WorkerWithTypesModel> workers;
  MasterLoadedState(this.diamonds, this.workers);
}

class MasterSubmitSuccessState extends MasterState {}

class MasterSubmitErrorState extends MasterState {
  final String message;
  MasterSubmitErrorState(this.message);
}

class MasterSizePricesLoadedState extends MasterState {
  final int diamondId;
  final List<SizePriceModel> sizePrices;

  MasterSizePricesLoadedState(this.diamondId, this.sizePrices);
}

class MasterSizePricesSavedState extends MasterState {}
