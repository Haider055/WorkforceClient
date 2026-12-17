import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/route_manager.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class Skipandnexttext extends StatelessWidget {
  final String text;
  const Skipandnexttext({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.all(8.0.r),
        child: Text(text,
            style: TextStyle(
                color: Get.context!.appColors.blackColor,
                fontSize: 16.0.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins')),
      ),
    );
  }
}
