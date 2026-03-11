import 'package:bloc/bloc.dart';
import 'package:e_commerce/core/constants/api_constants.dart';
import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/services/product_service.dart';
import 'package:equatable/equatable.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductService productService;
  ProductBloc(this.productService) : super(ProductState()) {
    on<GetAllProducts>((event, emit) async {
      if (!state.hasReachedMax) {
        emit(
          state.copyWith(
            productStatus: ProductStatus.loading,
            errorMessage: null,
          ),
        );
        List<ProductModel>? result = await productService.getAllProducts(
          skip: state.products.length,
        );
        if (result != null) {
          emit(
            state.copyWith(
              // ! we use spread oprator to merge two list one list
              // ! example [...[10,20,30], ...[50,60]] = [10,20,30,50,60]
              products: [...state.products, ...result],
              productStatus: ProductStatus.success,
              hasReachedMax: result.length < ApiConstants.limit,
              errorMessage: null,
            ),
          );
        } else {
          emit(
            state.copyWith(
              productStatus: ProductStatus.failure,
              errorMessage: "failed to load data",
            ),
          );
        }
      }
    });
  }
}
