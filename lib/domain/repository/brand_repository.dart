import 'package:batch4_flutter_classes/domain/models/brand.dart';

abstract class BrandRepository {
  Future<List<Brand>> getBrands();
}
