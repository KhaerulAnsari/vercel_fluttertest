import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/product_remote_datasource.dart';
import 'package:supabase_test/data/models/response/category_product_model.dart';

part 'product_category_list_event.dart';
part 'product_category_list_state.dart';
part 'product_category_list_bloc.freezed.dart';

class ProductCategoryListBloc extends Bloc<ProductCategoryListEvent, ProductCategoryListState> {
  final ProductRemoteDatasource productRemoteDatasource;

  ProductCategoryListBloc(this.productRemoteDatasource) : super(_Initial()) {
    on<ProductCategoryListEvent>((event, emit) async {
      emit(_Loading());

      final response = await productRemoteDatasource.fetchCategoryproduct(
        event.storeId,
      );

      response.fold(
        (error) => emit(_Failure(error.message)),
        (categorys) => emit(_Success(categorys)),
      );
    });
  }
}
