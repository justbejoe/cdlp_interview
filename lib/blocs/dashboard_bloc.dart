import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/item_model.dart';
import '../services/api_service.dart';

abstract class DashboardEvent {}

class FetchItems extends DashboardEvent {}

class RefreshItems extends DashboardEvent {}

abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<Item> items;
  DashboardLoaded(this.items);
}

class DashboardError extends DashboardState {
  final String message;
  DashboardError(this.message);
}

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final ApiService apiService;

  DashboardBloc(this.apiService) : super(DashboardInitial()) {
    on<FetchItems>((event, emit) async {
      emit(DashboardLoading());
      try {
        final items = await apiService.fetchItems();
        emit(DashboardLoaded(items));
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });

    on<RefreshItems>((event, emit) async {
      try {
        final items = await apiService.fetchItems();
        emit(DashboardLoaded(items));
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });
  }
}
