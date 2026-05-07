import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/product_remote_datasource.dart';
import 'package:supabase_test/data/models/response/product_model.dart';

part 'product_list_event.dart';
part 'product_list_state.dart';
part 'product_list_bloc.freezed.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRemoteDatasource productRemoteDatasource;

  ProductListBloc(this.productRemoteDatasource) : super(_Initial()) {
    on<ProductListEvent>((event, emit) async {
      emit(_Loading());

      final response = await productRemoteDatasource.fetchProducts(
        event.storeId,
      );

      response.fold(
        (error) => emit(_Failure(error.message)),
        (products) => emit(_Success(products)),
      );
    });
  }
}
