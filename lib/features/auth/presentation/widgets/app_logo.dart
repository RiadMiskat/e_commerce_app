
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/app/asset_paths.dart';


class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.width,
    this.height
  });

  final double? width;
  final double ? height ;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(AssetPaths.logoSvg, width : width ?? 200, height: height ?? 300,);
  }
}
