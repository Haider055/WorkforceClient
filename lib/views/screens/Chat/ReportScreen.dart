import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/ReportController.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class ReportScreen extends GetView<ReportController> {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        backgroundColor: Get.context!.appColors.whiteColor,
        appBar: AppBar(
          leadingWidth: MediaQuery.of(context).size.width.w,
          leading: Container(
            decoration: BoxDecoration(
              color: Get.context!.appColors.whiteColor,
              border: Border(
                bottom: BorderSide(
                    color: Get.context!.appColors.blackColor.withOpacity(0.5),
                    width: 0.2),
              ),
            ),
            child: Center(
              child: Stack(
                children: [
                  Center(
                      child: HeadingTextW600(
                    text: Strings.reportText(context),
                    centerAlign: false,
                    size: 18,
                    minSize: 15,
                  )),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 12.0.w),
                      child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Icon(Icons.arrow_back_ios)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(MyColors.themeRedColor),
              ),
            );
          }

          if (controller.options.value == null) {
            return Center(
              child: Text(
                Strings.failedText(context),
                style: TextStyle(fontSize: 14.sp),
              ),
            );
          }

          final reasons = controller.options.value!.reasons;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                      horizontal: 16.0.w, vertical: 20.0.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeadingTextW600(
                        text: Strings.whyareyoureportinghim(context),
                        centerAlign: false,
                        size: 16,
                        minSize: 13,
                      ),
                      SizedBox(height: 12.h),
                      ...reasons.asMap().entries.map((entry) {
                        final reason = entry.value;
                        final value = reason.value ?? "";
                        final isSelected =
                            controller.selectedReason.value.isNotEmpty &&
                                controller.selectedReason.value == value;
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12.r),
                              onTap: () => controller.selectReason(value),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 14.w, vertical: 12.h),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Get.context!.appColors.infoYellowColor
                                          .withOpacity(0.5)
                                      : Get.context!.appColors.whiteColor,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(MyColors.themeRedColor)
                                        : Get.context!.appColors
                                            .fieldBorderColor,
                                    width: isSelected ? 1.4 : 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        reason.label ?? "",
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontFamily: 'Poppins',
                                          fontWeight: isSelected
                                              ? FontWeight.w500
                                              : FontWeight.w400,
                                          color: isSelected
                                              ? Get
                                                  .context!.appColors.blackColor
                                              : Get.context!.appColors
                                                  .blackColor80,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10.w),
                                    AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      width: 20.r,
                                      height: 20.r,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? const Color(
                                                MyColors.themeRedColor)
                                            : Get.context!.appColors.whiteColor,
                                        border: Border.all(
                                          color: isSelected
                                              ? const Color(
                                                  MyColors.themeRedColor)
                                              : const Color(
                                                  MyColors.lightGrayColor),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: isSelected
                                          ? Icon(Icons.check,
                                              size: 13.r,
                                              color: Get.context!.appColors
                                                  .whiteColor)
                                          : null,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        child: controller.showDetailsField
                            ? Padding(
                                padding: EdgeInsets.only(top: 6.h),
                                child: TextField(
                                  controller: controller.otherDetailsController,
                                  maxLines: 4,
                                  maxLength: controller
                                      .options.value!.detailsMaxLength,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontFamily: 'Poppins',
                                  ),
                                  cursorColor:
                                      const Color(MyColors.themeRedColor),
                                  decoration: InputDecoration(
                                    hintText: Strings.tellUsMore(context),
                                    hintStyle: TextStyle(
                                      fontSize: 13.sp,
                                      color:
                                          Get.context!.appColors.midGrayColor,
                                      fontFamily: 'Poppins',
                                    ),
                                    contentPadding: EdgeInsets.all(14.r),
                                    fillColor:
                                        Get.context!.appColors.colorNeutral100,
                                    filled: true,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12.r),
                                      borderSide: BorderSide(
                                          color: Get.context!.appColors
                                              .fieldBorderColor),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12.r),
                                      borderSide: BorderSide(
                                          color: Get.context!.appColors
                                              .fieldBorderColor),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12.r),
                                      borderSide: const BorderSide(
                                          color: Color(MyColors.themeRedColor)),
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(
                  left: 16.0.w,
                  right: 16.0.w,
                  bottom: 16.0.h,
                  top: 12.0.h,
                ),
                decoration: BoxDecoration(
                  color: Get.context!.appColors.whiteColor,
                  border: Border(
                    top: BorderSide(
                        color:
                            Get.context!.appColors.blackColor.withOpacity(0.08),
                        width: 1),
                  ),
                ),
                child: controller.isSubmitting.value
                    ? SizedBox(
                        height: 48.h,
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Color(MyColors.themeRedColor),
                          ),
                        ),
                      )
                    : FullWidthButtonPrimary(
                        text: Strings.submitReportText(context),
                        fontsize: 15.0,
                        color: MyColors.themeRedColor,
                        onPressed: () {
                          controller.submitReport();
                        },
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
