import '../../domain/repositories/product_repository.dart';
import '../models/product.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl();

  @override
  Future<List<Product>> fetchProducts(int page, int limit) async {
    return [];
  }
}
