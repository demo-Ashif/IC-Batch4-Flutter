import 'package:batch4_flutter_classes/domain/models/product.dart';

abstract class ProductRepository {
  // Future<List<Product>> getProducts();
  Future<List<Product>> getProductsByBrand(int brandId);
}
