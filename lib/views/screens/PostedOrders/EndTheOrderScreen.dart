import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/EndtheOrderController.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class EndTheOrderScreen extends GetView<EndtheOrderController> {
  const EndTheOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        backgroundColor: Get.context!.appColors.whiteColor,
        appBar: AppBar(
          leadingWidth: MediaQuery.of(context).size.width..w,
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
                    text: Strings.assignment(context),
                    centerAlign: false,
                    size: 19,
                    minSize: 16,
                  )),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 10.0.w),
                      child: Align(
                          alignment: Alignment.centerLeft,
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 20.sp,
                          )),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding:
                    EdgeInsets.only(top: 12.0.h, left: 25.0.w, right: 25.0.w),
                child: HeadingTextW600(
                    text: Strings.endingOrderPageHead(context),
                    centerAlign: false,
                    size: 18,
                    minSize: 15),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding:
                    EdgeInsets.only(left: 25.0.w, top: 6.0.h, right: 25.0.w),
                child: HeadingTextW500(
                    text: Strings.endingOrderPageDesc(context),
                    centerAlign: false,
                    size: 12,
                    minSize: 10),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(8.0.r),
                child: ListView.builder(
                  // One extra slot after the options for the "Other" text
                  // field, shown only while "Other" is selected.
                  itemCount: controller.reasons.length + 1,
                  itemBuilder: (context, index) {
                    if (index == controller.reasons.length) {
                      return _otherReasonField(context);
                    }
                    return Padding(
                      padding: EdgeInsets.only(
                          left: 12.0.w, right: 12.0.w, top: 5.0.h),
                      child: Obx(() {
                        return Card(
                          elevation: 0,
                          color: controller.selectedReason.value ==
                                  controller.reasons[index]
                              ? Colors.red.shade50
                              : Get.context!.appColors.whiteColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0.r),
                            side: BorderSide(
                              color: controller.selectedReason.value ==
                                      controller.reasons[index]
                                  ? const Color(MyColors.themeRedColor)
                                  : Get.context!.appColors.darkGrayColor,
                            ),
                          ),
                          child: RadioListTile(
                            title: Headingdescription(
                                text: controller.reasons[index],
                                centerAlign: false,
                                size: 13,
                                minSize: 11),
                            value: controller.reasons[index],
                            groupValue: controller.selectedReason.value,
                            activeColor: const Color(MyColors.themeRedColor),
                            onChanged: (value) {
                              if (value != null) {
                                controller.selectedReason.value = value;
                                controller.otherReasonError.value = '';
                              }
                            },
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding:
                  EdgeInsets.only(left: 25.0.w, right: 25.0.w, bottom: 12.0.h),
              child: FullWidthButtonPrimary(
                  text: Strings.continueText(context),
                  fontsize: 15.0,
                  color: MyColors.themeRedColor,
                  onPressed: () async {
                    final reason = controller.reasonToSubmit(context);
                    if (reason != null) {
                      var res = await controller.pleaseCancelTheOrder(
                          controller.jobId.value, reason, context);
                      if (res) {
                        Get.back();
                        Get.back();
                      }
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otherReasonField(BuildContext context) {
    OutlineInputBorder border(int color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(9.0.r),
        borderSide: BorderSide(color: Color(color)));

    return Obx(() {
      if (!controller.isOtherSelected) return const SizedBox.shrink();
      return Padding(
        padding: EdgeInsets.only(left: 15.0.w, right: 15.0.w, top: 12.0.h),
        child: TextField(
          controller: controller.otherReasonController,
          maxLength: EndtheOrderController.otherReasonMaxLength,
          minLines: 4,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          textCapitalization: TextCapitalization.sentences,
          cursorColor: const Color(MyColors.themeRedColor),
          onChanged: (_) => controller.otherReasonError.value = '',
          decoration: InputDecoration(
            hintText: Strings.otherReasonHint(context),
            hintStyle: TextStyle(
                fontSize: 14.sp,
                color: Get.context!.appColors.darkGrayColor,
                fontWeight: FontWeight.w400),
            filled: true,
            fillColor: Get.context!.appColors.whiteColor,
            // Null rather than '' so Flutter doesn't show an error state.
            errorText: controller.otherReasonError.value.isEmpty
                ? null
                : controller.otherReasonError.value,
            enabledBorder: border(MyColors.lightGrayColor),
            focusedBorder: border(MyColors.themeRedColor),
            border: border(MyColors.lightGrayColor),
          ),
        ),
      );
    });
  }
}
