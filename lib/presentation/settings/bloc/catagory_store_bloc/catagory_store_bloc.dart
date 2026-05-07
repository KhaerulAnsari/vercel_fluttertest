import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/core/constants/logger.dart';
import 'package:supabase_test/data/datasources/store_remote_datasource.dart';
import 'package:supabase_test/data/models/response/category_shop.dart';

part 'catagory_store_event.dart';
part 'catagory_store_state.dart';
part 'catagory_store_bloc.freezed.dart';

class CatagoryStoreBloc extends Bloc<CatagoryStoreEvent, CatagoryStoreState> {
  final StoreRemoteDatasource shopRemoteDataSource;

  CatagoryStoreBloc(this.shopRemoteDataSource) : super(_Initial()) {
    on<_FetchCategoryStore>((event, emit) async {
      emit(_Loading());

      final response = await shopRemoteDataSource.getCategoryStore();

      response.fold((error) => emit(_Failure(error.message)), (categorys) {

          AppLogger().loggerInfo(categorys[0].name);

        emit(_Success(categorys));
      });
    });
  }
}
