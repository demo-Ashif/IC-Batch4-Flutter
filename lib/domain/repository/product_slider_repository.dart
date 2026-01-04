import 'package:batch4_flutter_classes/domain/models/product_slider.dart';

abstract class ProductSliderRepository {
  Future<List<ProductSlider>> getProductSliders();
}
