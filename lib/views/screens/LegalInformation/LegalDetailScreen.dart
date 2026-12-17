import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workforceclientapp/Controllers/LegalDetailController.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class LegalDetailScreen extends GetView<LegalDetailController> {
  const LegalDetailScreen({super.key});

  Future<void> _openLink(String? href) async {
    if (href == null || href.isEmpty) return;
    Uri uri = Uri.parse(href);
    // Plain emails get auto-linked without a scheme.
    if (href.contains('@')) {
      uri = Uri(scheme: 'mailto', path: href);
    } else {
      uri = Uri.parse("${Constants.baseUrl}$href");
    }
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  MarkdownStyleSheet _styleSheet(BuildContext context) {
    final base = TextStyle(
      fontFamily: 'Poppins',
      fontSize: 14.sp,
      height: 1.5,
      color: Get.context!.appColors.blackColor.withOpacity(0.87),
    );
    TextStyle heading(double size) => base.copyWith(
          fontSize: size.sp,
          fontWeight: FontWeight.w600,
          color: const Color(MyColors.themeRedColor),
        );
    return MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
      p: base,
      listBullet: base,
      strong: base.copyWith(fontWeight: FontWeight.w600),
      a: base.copyWith(
        color: const Color(MyColors.themeRedColor),
        decoration: TextDecoration.underline,
      ),
      h1: heading(16),
      h2: heading(16),
      h3: heading(16),
      h4: heading(16),
      h5: heading(16),
      h6: heading(16),
      h1Padding: EdgeInsets.only(bottom: 8.h),
      h2Padding: EdgeInsets.only(top: 16.h, bottom: 4.h),
      h3Padding: EdgeInsets.only(top: 12.h, bottom: 4.h),
      pPadding: EdgeInsets.only(bottom: 8.h),
      blockSpacing: 10.h,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        backgroundColor: Get.context!.appColors.cardGrayColor100,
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
                  Obx(() => Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 48.w),
                          child: HeadingTextW600(
                            text: controller.title.value,
                            centerAlign: false,
                            size: 17,
                            minSize: 14,
                          ),
                        ),
                      )),
                  GestureDetector(
                    onTap: () => Get.back(),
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

          if (controller.hasError.value) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(20.0.r),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Color(MyColors.themeRedColor),
                      size: 40,
                    ),
                    SizedBox(height: 12.h),
                    Headingdescription(
                      text: Strings.somethingWentWrong(Get.context!),
                      centerAlign: true,
                      size: 14,
                      minSize: 11,
                    ),
                    SizedBox(height: 16.h),
                    ElevatedButton(
                      style: const ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                              Color(MyColors.themeRedColor)),
                          elevation: WidgetStatePropertyAll(0)),
                      onPressed: controller.loadDocument,
                      child: Text(
                        Strings.retryText(context),
                        style: TextStyle(
                            color: Get.context!.appColors.whiteColor,
                            fontFamily: 'Poppins'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            color: const Color(MyColors.themeRedColor),
            onRefresh: controller.loadDocument,
            child: Markdown(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.0.r),
              data: controller.content.value,
              styleSheet: _styleSheet(context),
              // GitHub-flavored: autolinks emails/URLs, supports tables.
              extensionSet: md.ExtensionSet.gitHubFlavored,
              onTapLink: (text, href, title) => _openLink(href),
            ),
          );
        }),
      ),
    );
  }
}
