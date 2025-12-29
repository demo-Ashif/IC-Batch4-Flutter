import 'package:batch4_flutter_classes/domain/models/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getCategories();
}
