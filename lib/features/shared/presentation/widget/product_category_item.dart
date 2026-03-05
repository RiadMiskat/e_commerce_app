import 'package:e_commerce/features/products/presentation/screens/product_list_screen.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
class ProductCategoryItem extends StatelessWidget {
  const ProductCategoryItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, ProductListScreen.name, arguments: 'Electronics');
      },
      child: Column(
        spacing: 4,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.themeColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.computer,size: 35,color: AppColors.themeColor,),
          ),
          Text('Electronic', style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.themeColor
          )),
        ],
      ),
    );
  }
}
