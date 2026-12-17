import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/catalog_usecases.dart';

sealed class CatalogEvent {
  const CatalogEvent();
}

class CatalogRequested extends CatalogEvent {
  const CatalogRequested();
}

class CatalogQueryChanged extends CatalogEvent {
  const CatalogQueryChanged(this.query);
  final String query;
}

class CatalogCategoryChanged extends CatalogEvent {
  const CatalogCategoryChanged(this.category);
  final ProductCategory? category;
}

class CatalogSortChanged extends CatalogEvent {
  const CatalogSortChanged(this.sort);
  final ProductSort sort;
}

class CatalogState extends Equatable {
  const CatalogState({
    this.loading = true,
    this.all = const [],
    this.visible = const [],
    this.query = '',
    this.category,
    this.sort = ProductSort.popular,
  });

  final bool loading;
  final List<Product> all;
  final List<Product> visible;
  final String query;
  final ProductCategory? category;
  final ProductSort sort;

  Product? byId(String id) {
    for (final p in all) {
      if (p.id == id) return p;
    }
    return null;
  }

  @override
  List<Object?> get props => [loading, all, visible, query, category, sort];
}

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc(this._getProducts) : super(const CatalogState()) {
    on<CatalogRequested>((_, emit) async {
      final products = await _getProducts();
      _apply(emit, all: products, query: state.query, category: state.category, sort: state.sort);
    });
    on<CatalogQueryChanged>(
      (e, emit) => _apply(emit, all: state.all, query: e.query, category: state.category, sort: state.sort),
    );
    on<CatalogCategoryChanged>(
      (e, emit) => _apply(emit, all: state.all, query: state.query, category: e.category, sort: state.sort),
    );
    on<CatalogSortChanged>(
      (e, emit) => _apply(emit, all: state.all, query: state.query, category: state.category, sort: e.sort),
    );
  }

  final GetProducts _getProducts;
  static const _filter = FilterProducts();

  void _apply(
    Emitter<CatalogState> emit, {
    required List<Product> all,
    required String query,
    required ProductCategory? category,
    required ProductSort sort,
  }) {
    emit(
      CatalogState(
        loading: all.isEmpty,
        all: all,
        visible: _filter(all, query: query, category: category, sort: sort),
        query: query,
        category: category,
        sort: sort,
      ),
    );
  }
}
