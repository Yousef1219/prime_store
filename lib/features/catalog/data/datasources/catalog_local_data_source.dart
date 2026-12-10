import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/brand_model.dart';
import '../models/product_category_model.dart';
import '../models/product_model.dart';

/// Everything the catalog needs, parsed once from the bundled catalog file.
class CatalogSnapshot {
  const CatalogSnapshot({
    required this.products,
    required this.categories,
    required this.brands,
  });

  final List<ProductModel> products;
  final List<ProductCategoryModel> categories;
  final List<BrandModel> brands;
}

abstract class CatalogLocalDataSource {
  Future<CatalogSnapshot> load();
}

/// Reads `assets/data/catalog.json`, which stands in for the store backend.
/// Swapping in a remote data source later does not touch the domain layer.
class CatalogAssetDataSource implements CatalogLocalDataSource {
  CatalogAssetDataSource({this.latency = const Duration(milliseconds: 320)});

  final Duration latency;
  CatalogSnapshot? _cache;

  @override
  Future<CatalogSnapshot> load() async {
    final cached = _cache;
    if (cached != null) return cached;

    await Future<void>.delayed(latency);
    final raw = await rootBundle.loadString('assets/data/catalog.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;

    final snapshot = CatalogSnapshot(
      products: (map['products'] as List)
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      categories: (map['categories'] as List)
          .map((item) =>
              ProductCategoryModel.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      brands: (map['brands'] as List)
          .map((item) => BrandModel.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
    _cache = snapshot;
    return snapshot;
  }
}
