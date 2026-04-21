import 'package:e_commerce/features/products/presentation/controllers/product_details_controller.dart';
import 'package:e_commerce/features/products/presentation/widgets/color_picker.dart';
import 'package:e_commerce/features/products/presentation/widgets/product_image_slider.dart';
import 'package:e_commerce/features/shared/data/models/product_detail_model.dart';
import 'package:e_commerce/features/shared/presentation/widget/inc_dec_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/constants.dart';
import '../widgets/size_picker.dart';
import '../widgets/total_price_and_cart_section.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  static const String name = '/product-details';
  final String productId;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final ProductDetailsController _productDetailsController =
      ProductDetailsController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _productDetailsController.getProductDetails(widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: GetBuilder(
        init: _productDetailsController,
        builder: (controller) {
          if (controller.getProductDetailsInProgress) {
            return Center(child: CircularProgressIndicator());
          }
          if (controller.errorMessage != null) {
            return Center(child: Text(controller.errorMessage!));
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ProductImageSlider(
                        imageUrls: controller.productDetailsModel?.photos ?? [],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: 8,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.productDetailsModel?.title ??
                                            '',
                                        style: textTheme.bodyLarge?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Wrap(
                                            children: [
                                              Icon(
                                                Icons.star,
                                                size: 18,
                                                color: Colors.amber,
                                              ),
                                              Text(
                                                controller
                                                        .productDetailsModel
                                                        ?.rating ??
                                                    '',
                                                style: TextStyle(fontSize: 18),
                                              ),
                                            ],
                                          ),
                                          TextButton(
                                            onPressed: () {},
                                            child: Text('Reviews'),
                                          ),
                                          Card(
                                            color: AppColors.themeColor,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                4.0,
                                              ),
                                              child: Icon(
                                                Icons.favorite_outline,
                                                size: 18,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 80,
                                  child: IncDecButton(onChange: (int value) {}),
                                ),
                              ],
                            ),
                            Visibility(
                              visible:
                                  (controller.productDetailsModel?.colors ?? [])
                                      .isNotEmpty,
                              child: Text(
                                'Color',
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                            ColorPicker(
                              colors:
                                  controller.productDetailsModel?.colors ?? [],
                              onSelected: (String color) {},
                            ),

                            Visibility(
                              visible:
                                  (controller.productDetailsModel?.sizes ?? [])
                                      .isNotEmpty,
                              child: Text(
                                'Size',
                                style: TextStyle(fontSize: 18),
                              ),
                            ),

                            SizePicker(
                              sizes:
                                  controller.productDetailsModel?.sizes ?? [],
                              onSelected: (String color) {},
                            ),
                            const SizedBox(height: 8),

                            Text('Description', style: TextStyle(fontSize: 18)),
                            Text(
                              '''Upgrade your everyday style with the SPRINT Light Brown Men's Sports Shoe, designed for comfort, durability and modern appeal. Crafted with a premium PU upper combined with breathable textured panels, this shoe delivers long-lasting performance with a refined look. The sturdy TPR outsole ensures enhanced grip, flexibility, and stability for daily movement. Its secure lace-up design provides a comfortable fit, while the light brown shade adds a versatile touch that pairs effortlessly with casual outfits. Perfect for work, outings or everyday wear, this shoe keeps you confident, comfortable and ready to move.''',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              TotalPriceAndCartSection(),
            ],
          );
        },
      ),
    );
  }
}
