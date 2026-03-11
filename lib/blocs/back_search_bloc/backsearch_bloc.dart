import 'package:bloc/bloc.dart';
import 'package:e_commerce/models/product_model.dart';
import 'package:e_commerce/services/product_service.dart';
import 'package:meta/meta.dart';

part 'backsearch_event.dart';
part 'backsearch_state.dart';

class BacksearchBloc extends Bloc<BacksearchEvent, BacksearchState> {
  BacksearchBloc() : super(BacksearchInitial()) {
    List<ProductModel> allProducts = [];

    on<BackGetAllData>((event, emit) async {
      emit(BacksearchLoading());
      List<ProductModel>? result = await ProductService().getAllProducts(
        skip: 700,
      );
      if (result != null) {
        allProducts = result;
        emit(BacksearchSuccess(allProducts));
      } else {
        emit(BacksearchError());
      }
    });
    on<Backsearch>((event, emit) async {
      emit(BacksearchLoading());

      List<ProductModel>? result = await ProductService().getBySearch(
        event.query,
      );
      print(
        "**************************************************************************************************************",
      );
      print(result);
      print(
        "**************************************************************************************************************",
      );
      if (result != null) {
        if (result.isEmpty) {
          emit(BackSearchEmpty());
        } else {
          emit(BacksearchSuccess(result));
        }
      } else {
        emit(BacksearchError());
      }
    });
  }
}
