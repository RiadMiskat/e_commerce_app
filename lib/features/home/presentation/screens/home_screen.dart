import 'package:e_commerce/app/asset_paths.dart';
import 'package:e_commerce/features/home/presentation/controllers/home_slider_controller.dart';
import 'package:e_commerce/features/home/presentation/screens/widgets/app_bar_icon_button.dart';
import 'package:e_commerce/features/home/presentation/screens/widgets/home_banner_slider.dart';
import 'package:e_commerce/features/shared/presentation/controllers/category_controller.dart';
import 'package:e_commerce/features/shared/presentation/controllers/main_nav_controller.dart';
import 'package:e_commerce/features/shared/presentation/widget/centered_circular_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../shared/presentation/widget/product_card.dart';
import '../../../shared/presentation/widget/product_category_item.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: SvgPicture.asset(AssetPaths.logoNavSvg),

        actions: [
          AppBarIconButton(onTap: () {}, iconData: Icons.person),
          AppBarIconButton(onTap: () {}, iconData: Icons.call),
          AppBarIconButton(
            onTap: () {},
            iconData: Icons.notifications_on_outlined,
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 13),
              _buildSearchBar(),
              const SizedBox(height: 13),
              GetBuilder<HomeSliderController>(
                builder: (controller) {
                  if (controller.getSlidersInProgress) {
                    return SizedBox(
                      height: 180,
                      child: CenteredCircularProgress(),
                    );
                  }
                  return HomeBannerSlider(sliders: controller.sliders);
                },
              ),
              _buildSectionHeader(
                title: 'Categories',
                onTapSeeAll: () {
                  Get.find<MainNavController>().moveToCategory();
                },
              ),
              _buildCategoryList(),
              _buildSectionHeader(title: 'New', onTapSeeAll: () {}),
              _buildNewPrroductList(),
              _buildSectionHeader(title: 'Popular', onTapSeeAll: () {}),
              _buildPopularPrroductList(),
              _buildSectionHeader(title: 'Special', onTapSeeAll: () {}),
              _builSpecialPrroductList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 120,
      child: GetBuilder<CategoryController>(
        builder: (controller) {
          if (controller.isInitialLoading) {
            return CenteredCircularProgress();
          }
          return ListView.separated(
            itemCount:
                controller.categoryList.length > 10
                    ? 10
                    : controller.categoryList.length,
            primary: false,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return ProductCategoryItem(
                categoryModel: controller.categoryList[index],
              );
            },

            separatorBuilder: (context, index) {
              return SizedBox(width: 10);
            },
          );
        },
      ),
    );
  }

  Widget _buildNewPrroductList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
      //  children: [1, 2, 3, 4, 5, 6].map((e) => ProductCard()).toList(),
      ),
    );
  }

  Widget _buildPopularPrroductList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
       // children: [1, 2, 3, 4, 5, 6].map((e) => ProductCard()).toList(),
      ),
    );
  }

  Widget _builSpecialPrroductList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
      //  children: [1, 2, 3, 4, 5, 6].map((e) => ProductCard()).toList(),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onTapSeeAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        TextButton(onPressed: onTapSeeAll, child: Text('See All')),
      ],
    );
  }

  TextField _buildSearchBar() {
    return TextField(
      onSubmitted: (String? text) {},
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search',
        fillColor: Colors.grey.shade200,
        filled: true,
        enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
        prefixIcon: Icon(Icons.search),
      ),
    );
  }
}
