import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/domain/usecases/get_product_details.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._getProductDetails) : super(const ProductDetailsState());

  final GetProductDetails _getProductDetails;

  Future<void> load(String productId) async {
    emit(const ProductDetailsState(status: ProductDetailsStatus.loading));
    try {
      final product = await _getProductDetails(productId);
      final related = await _getProductDetails.related(product);
      emit(ProductDetailsState(
        status: ProductDetailsStatus.success,
        product: product,
        related: related,
        selectedSize: product.sizes.length == 1 ? product.sizes.first : null,
      ));
    } catch (error) {
      emit(ProductDetailsState(
        status: ProductDetailsStatus.failure,
        error: '$error',
      ));
    }
  }

  void selectSize(String size) => emit(state.copyWith(selectedSize: size));

  void increment() => emit(state.copyWith(quantity: state.quantity + 1));

  void decrement() {
    if (state.quantity > 1) emit(state.copyWith(quantity: state.quantity - 1));
  }

  void selectImage(int index) => emit(state.copyWith(imageIndex: index));
}
