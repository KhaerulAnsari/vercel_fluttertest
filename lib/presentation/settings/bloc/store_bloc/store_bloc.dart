import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/store_remote_datasource.dart';
import 'package:supabase_test/data/models/response/store_model.dart';

part 'store_event.dart';
part 'store_state.dart';
part 'store_bloc.freezed.dart';

class StoreBloc extends Bloc<StoreEvent, StoreState> {
  final StoreRemoteDatasource shopRemoteDatasource;

  StoreBloc(this.shopRemoteDatasource) : super(const StoreState()) {
    on<StoreEvent>((event, emit) async {
      await event.when(
        create: (store, imageFile) async {
          emit(state.copyWith(createStatus: StoreStatus.loading));

          final response = await shopRemoteDatasource.createStore(
            store,
            imageFile,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                createStatus: StoreStatus.failure,
                message: error.message,
              ),
            ),
            (message) => emit(
              state.copyWith(
                createStatus: StoreStatus.success,
                message: message,
              ),
            ),
          );
        },
        update: (store, imageFile) async {
          emit(state.copyWith(updateStatus: StoreStatus.loading));

          final response = await shopRemoteDatasource.updateStore(
            store,
            imageFile,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                updateStatus: StoreStatus.failure,
                message: error.message,
              ),
            ),
            (message) => emit(
              state.copyWith(
                updateStatus: StoreStatus.success,
                message: message,
              ),
            ),
          );
        },
        delete: (store) async {
          emit(state.copyWith(deleteStatus: StoreStatus.loading));

          final response = await shopRemoteDatasource.deleteStore(store);

          response.fold(
            (error) => emit(
              state.copyWith(
                deleteStatus: StoreStatus.failure,
                message: error.message,
              ),
            ),
            (message) => emit(
              state.copyWith(
                deleteStatus: StoreStatus.success,
                message: message,
              ),
            ),
          );
        },
        reset: () async {
          emit(const StoreState());
        },
      );
    });
  }
}
