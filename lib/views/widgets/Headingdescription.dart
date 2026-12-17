import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/route_manager.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class Headingdescription extends StatelessWidget {
  final String text;
  final double size;
  final bool centerAlign;
  final double minSize;

  const Headingdescription({
    required this.text,
    required this.centerAlign,
    required this.size,
    required this.minSize,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(text,
        textAlign: centerAlign ? TextAlign.center : TextAlign.start,
        style: TextStyle(
          color: Get.context!.appColors.blackColor,
          fontSize: size.sp, // responsive font size
          fontWeight: FontWeight.w400,
          fontFamily: 'Poppins',
        ));
  }
}
