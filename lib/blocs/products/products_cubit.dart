import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/category_summary.dart';
import '../../models/product.dart';
import '../../services/api_service.dart';
import '../../utils/search_utils.dart';

part 'products_state.dart';

/// Глобальное состояние каталога товаров.
class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._api) : super(const ProductsLoading());

  final ApiService _api;

  /// [silent] = true для pull-to-refresh: каталог остаётся на экране,
  /// вместо большого спиннера крутится индикатор сверху.
  Future<void> loadProducts({bool silent = false}) async {
    final previous = state;
    if (!silent || previous is! ProductsLoaded) emit(const ProductsLoading());
    try {
      final products = await _api.fetchProducts();
      if (isClosed) return;
      // Выбранную категорию и поиск сохраняем и после обновления.
      emit(previous is ProductsLoaded
          ? ProductsLoaded(
              products: products,
              category: previous.category,
              query: previous.query,
            )
          : ProductsLoaded(products: products));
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

  /// Фильтрация на клиенте. Вызывается через debounce из строки поиска.
  void search(String query) {
    final current = state;
    if (current is ProductsLoaded) emit(current.withQuery(query));
  }
}
