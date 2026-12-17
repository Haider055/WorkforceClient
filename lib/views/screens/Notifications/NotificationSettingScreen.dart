import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/NotificationsContoller.dart';
import 'package:workforceclientapp/Models/NotificationPreference.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class NotificationSettingScreen extends GetView<NotificationsContoller> {
  const NotificationSettingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                Center(
                    child: HeadingTextW600(
                  text: Strings.notification(context),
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
        if (!controller.isLoading.value && controller.hasError.value) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: Color(MyColors.themeRedColor),
                    size: 40,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    Strings.somethingWentWrong(context),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                            Color(MyColors.themeRedColor)),
                        elevation: WidgetStatePropertyAll(0)),
                    onPressed: controller.getPreferencesOptions,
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
        return controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(
                  color: Color(MyColors.themeRedColor),
                ),
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(14.0.w),
                      child: RichText(
                        text: TextSpan(
                          text:
                              "${Strings.youCanAdjustYourNotificationSettingText(Get.context!)} ",
                          style: TextStyle(
                            color: Get.context!.appColors.blackColor,
                            fontSize: 14.5.sp,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                          ),
                          children: const <TextSpan>[],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                            left: 14.0.w, top: 12.h, bottom: 12.h),
                        child: HeadingTextW600(
                            text: Strings.updatesOnJobsText(Get.context!),
                            centerAlign: false,
                            size: 20,
                            minSize: 17),
                      ),
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.list.length,
                      itemBuilder: (context, index) {
                        return _buildView(controller.list.elementAt(index));
                      },
                    )
                  ],
                ),
              );
      }),
    );
  }

  Widget _buildView(NotificationPreference preference) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.0.w, vertical: 6.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeadingTextW600(
            text: preference.title ?? '',
            centerAlign: false,
            size: 18,
            minSize: 15,
          ),
          SizedBox(height: 6.h),
          Headingdescription(
            text: preference.description ?? '',
            centerAlign: false,
            size: 14,
            minSize: 11,
          ),
          SizedBox(height: 12.h),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            color: Get.context!.appColors.appbackgroundColor,
            child: Padding(
              padding: EdgeInsets.all(9.0.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HeadingTextW500(
                          text: Strings.emailText(Get.context!),
                          centerAlign: false,
                          size: 14,
                          minSize: 11),
                      Transform.scale(
                        scale: 0.8, // Set to 0.6 or 0.7 for even smaller size
                        child: Obx(() {
                          return Switch(
                            value: preference.emailEnabled.value,
                            trackOutlineColor: WidgetStatePropertyAll(
                                Get.context!.appColors.whiteColor),
                            activeTrackColor:
                                const Color(MyColors.themeRedColor),
                            inactiveTrackColor:
                                Get.context!.appColors.lightSilverColor,
                            thumbColor: WidgetStatePropertyAll(
                                Get.context!.appColors.whiteColor),
                            onChanged: (value) async {
                              try {
                                Commons.showProgressDialog(Get.context!);
                                preference.emailEnabled.value = value;
                                bool res = await controller.pleaseUpdatePref(
                                    Get.context!, preference);
                                if (!res) {
                                  preference.emailEnabled.value = !value;
                                }
                              } catch (e) {
                                throw Exception(e);
                              }
                              Commons.hideProgressDialog();
                            },
                          );
                        }),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HeadingTextW500(
                          text: Strings.notification(Get.context!),
                          centerAlign: false,
                          size: 14,
                          minSize: 11),
                      Transform.scale(
                        scale: 0.8, // Set to 0.6 or 0.7 for even smaller size
                        child: Obx(() {
                          return Switch(
                            value: preference.pushEnabled.value,
                            trackOutlineColor: WidgetStatePropertyAll(
                                Get.context!.appColors.whiteColor),
                            activeTrackColor:
                                const Color(MyColors.themeRedColor),
                            inactiveTrackColor:
                                Get.context!.appColors.lightSilverColor,
                            thumbColor: WidgetStatePropertyAll(
                                Get.context!.appColors.whiteColor),
                            onChanged: (value) async {
                              try {
                                Commons.showProgressDialog(Get.context!);
                                preference.pushEnabled.value = value;
                                bool res = await controller.pleaseUpdatePref(
                                    Get.context!, preference);
                                if (!res) {
                                  preference.pushEnabled.value = !value;
                                }
                              } catch (e) {
                                throw Exception(e);
                              }
                              Commons.hideProgressDialog();
                            },
                          );
                        }),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// 1//03RNsu_rLMiBYCgYIARAAGAMSNwF-L9IrHbQjVBVhn-qv6pyKbI0UtNz8E-ieQlMRLOijyMMqhK0ZeiI4x_sA-s1spFWkqM7LFjA
