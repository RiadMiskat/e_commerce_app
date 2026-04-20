import 'package:e_commerce/features/shared/data/models/product_detail_model.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController{
  bool _getProductDetailsInProgress = false;

  ProductDetailsModel ? _productDetailsModel;
  String ? _errorMessage;
  bool get getProductDetailsInProgress => _getProductDetailsInProgress;

}