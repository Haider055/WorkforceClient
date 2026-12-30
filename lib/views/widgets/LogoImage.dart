import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/state_manager.dart';
import 'package:workforceclientapp/Others/Constants.dart';

class LogoImage extends StatelessWidget {
  const LogoImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Center(
        child: SvgPicture.asset(
          Constants.isDarkMode.value
              ? "lib/assets/icons/auftragnowIconWhiteRed.svg"
              : "lib/assets/icons/auftragnowRedBalck.svg",
          fit: BoxFit.contain,
          height: 26.0.h,
          width: 146.0.w,
        ),
      );
    });
  }
}
