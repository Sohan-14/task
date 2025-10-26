import '../../data/models/product.dart';
import '../repositories/product_repository.dart';

class GetProducts {
  final ProductRepository repository;

  GetProducts(this.repository);

  Future<List<Product>> call(int page, int limit) {
    return repository.fetchProducts(page, limit);
  }
}
