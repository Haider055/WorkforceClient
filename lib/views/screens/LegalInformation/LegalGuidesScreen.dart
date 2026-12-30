import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/LegalGuidesController.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class LegalGuidesScreen extends GetView<LegalGuidesController> {
  const LegalGuidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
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
                    text: Strings.legalText(context),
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

          if (controller.hasError.value || controller.guides.isEmpty) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: 120.h),
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0.r),
                    child: Column(
                      children: [
                        if (controller.hasError.value) ...[
                          const Icon(
                            Icons.error_outline,
                            color: Color(MyColors.themeRedColor),
                            size: 40,
                          ),
                          SizedBox(height: 12.h),
                        ],
                        Headingdescription(
                          text: controller.hasError.value
                              ? Strings.somethingWentWrong(Get.context!)
                              : Strings.noDataFound(Get.context!),
                          centerAlign: true,
                          size: 14,
                          minSize: 11,
                        ),
                        if (controller.hasError.value) ...[
                          SizedBox(height: 16.h),
                          ElevatedButton(
                            style: const ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                    Color(MyColors.themeRedColor)),
                                elevation: WidgetStatePropertyAll(0)),
                            onPressed: controller.loadGuides,
                            child: Text(
                              Strings.retryText(context),
                              style: TextStyle(
                                  color: Get.context!.appColors.whiteColor,
                                  fontFamily: 'Poppins'),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.0.r),
            itemCount: controller.guides.length,
            separatorBuilder: (context, index) => SizedBox(height: 10.h),
            itemBuilder: (context, index) {
              final guide = controller.guides[index];
              return GestureDetector(
                onTap: () {
                  // TODO: open the document. Needs the detail response format.
                  Get.toNamed(AppLinks.legal_detail_screen, arguments: {
                    'slug': guide.slug,
                    'title': guide.title,
                    'url': guide.url,
                  });
                },
                child: Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  color: Get.context!.appColors.colorNeutral200,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Get.context!.appColors.whiteColor),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 14.0.w, vertical: 16.0.h),
                    child: Row(
                      children: [
                        SizedBox(width: 12.w),
                        Expanded(
                          child: AutoSizeText(
                            minFontSize: 10,
                            maxLines: 1,
                            maxFontSize: 16,
                            guide.title ?? "",
                            style: TextStyle(
                              fontSize: 16,
                              color: Get.context!.appColors.blackColor,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                        Icon(Icons.chevron_right,
                            color: Get.context!.appColors.blackColor),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
