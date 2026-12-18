import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/category_summary.dart';
import '../../models/product.dart';
import '../../services/api_service.dart';

part 'products_state.dart';

/// Глобальное состояние каталога товаров.
class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._api) : super(const ProductsLoading());

  final ApiService _api;

  Future<void> loadProducts() async {
    final previous = state;
    emit(const ProductsLoading());
    try {
      final products = await _api.fetchProducts();
      if (isClosed) return;
      // Выбранную категорию сохраняем и после повторной загрузки.
      emit(ProductsLoaded(
        products: products,
        category: previous is ProductsLoaded ? previous.category : null,
      ));
    } on ApiException catch (e) {
      if (isClosed) return;
      emit(ProductsError(e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const ProductsError('Не удалось загрузить каталог.'));
    }
  }

  /// Фильтр по категории: null — все товары.
  void selectCategory(String? category) {
    final current = state;
    if (current is ProductsLoaded) emit(current.withCategory(category));
  }
}
