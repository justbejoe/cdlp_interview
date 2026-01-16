import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/item_model.dart';
import '../services/api_service.dart';

abstract class ItemEvent {}

class CreateItem extends ItemEvent {
  final Item item;
  CreateItem(this.item);
}

class UpdateItem extends ItemEvent {
  final Item item;
  UpdateItem(this.item);
}

abstract class ItemState {}

class ItemInitial extends ItemState {}

class ItemLoading extends ItemState {}

class ItemSuccess extends ItemState {}

class ItemFailure extends ItemState {
  final String error;
  ItemFailure(this.error);
}

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  final ApiService apiService;

  ItemBloc(this.apiService) : super(ItemInitial()) {
    on<CreateItem>((event, emit) async {
      emit(ItemLoading());
      try {
        await apiService.createItem(event.item);
        emit(ItemSuccess());
      } catch (e) {
        emit(ItemFailure(e.toString()));
      }
    });

    on<UpdateItem>((event, emit) async {
      emit(ItemLoading());
      try {
        await apiService.updateItem(event.item);
        emit(ItemSuccess());
      } catch (e) {
        emit(ItemFailure(e.toString()));
      }
    });
  }
}
