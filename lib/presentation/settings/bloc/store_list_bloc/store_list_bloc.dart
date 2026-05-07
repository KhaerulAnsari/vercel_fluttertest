import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/store_remote_datasource.dart';
import 'package:supabase_test/data/models/response/store_model.dart';

part 'store_list_event.dart';
part 'store_list_state.dart';
part 'store_list_bloc.freezed.dart';

class StoreListBloc extends Bloc<StoreListEvent, StoreListState> {
  final StoreRemoteDatasource storeRemoteDatasource;

  StoreListBloc(this.storeRemoteDatasource) : super(_Initial()) {
    on<StoreListEvent>((event, emit) async {
      await event.when(
        fetchListStore: (id) async {
          emit(_Loading());

          final response = await storeRemoteDatasource.fetchStores(id);


          response.fold(
            (error) => emit(_Failure(error.message)),
            (stores) => emit(_Success(stores)),
          );
        },
      );
    });
  }
}
