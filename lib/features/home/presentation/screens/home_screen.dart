import 'package:e_commerce/app/asset_paths.dart';
import 'package:e_commerce/features/shared/presentation/widget/app_bar_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
          AppBarIconButton(onTap: () {  }, iconData: Icons.person,),
          AppBarIconButton(onTap: () {  }, iconData: Icons.call,),
          AppBarIconButton(onTap: () {  }, iconData: Icons.notifications_on_outlined,),


        ],


      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 13),
            _buildSearchBar()
          ],
        ),
      ),
    );
  }

  TextField _buildSearchBar() {
    return TextField(
            onSubmitted : (String? text) {

            },
          textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search',
              fillColor: Colors.grey.shade200,
              filled: true,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide.none
              ),
              prefixIcon: Icon(Icons.search),

            ),
          );
  }
}






