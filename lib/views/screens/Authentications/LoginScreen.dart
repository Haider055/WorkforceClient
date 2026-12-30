import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:workforceclientapp/Controllers/LoginContoller.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/widgets/CommonTextField.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButton.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class LoginScreen extends GetView<LoginContoller> {
  LoginScreen({super.key});
  final data = Get.arguments;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {},
      child: GestureDetector(
        onTap: () {
          FocusScope.of(Get.context!).unfocus();
        },
        child: Scaffold(
          backgroundColor: Get.context!.appColors.whiteColor,
          body: Obx(() {
            return Column(
              children: [
                GestureDetector(
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    Get.back();
                  },
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 12.0.w, top: 50.h),
                      child: Container(
                        padding: EdgeInsets.only(
                            left: 5.w, right: 5.w, top: 2.5.w, bottom: 2.5.w),
                        decoration: BoxDecoration(
                          color: Get.context!.appColors.lightSilverColor
                              .withOpacity(0.9),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Obx(() {
                          return SvgPicture.asset(
                            Constants.isDarkMode.value
                                ? "lib/assets/icons/gobackButtonDark.svg"
                                : "lib/assets/icons/goback_button.svg",
                            height: 19.h,
                            width: 30.w,
                            fit: BoxFit.contain,
                          );
                        }),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: AutofillGroup(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Obx(() {
                              return SvgPicture.asset(
                                Constants.isDarkMode.value
                                    ? "lib/assets/icons/auftragnowIconWhiteRed.svg"
                                    : "lib/assets/icons/auftragnowRedBalck.svg",
                                fit: BoxFit.contain,
                              );
                            }),
                            SizedBox(
                              height: 40.h,
                            ),
                            Obx(() {
                              return Center(
                                child: SvgPicture.asset(
                                  !Constants.isDarkMode.value
                                      ? "lib/assets/icons/Frame.svg"
                                      : "lib/assets/icons/loginScreenImageDark.svg",
                                  fit: BoxFit.contain,
                                  height: 140.0.h,
                                  width: 140.0.w,
                                ),
                              );
                            }),
                            Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 25.0),
                                  child: HeadingTextW600(
                                      text: Strings.loginText(Get.context!),
                                      centerAlign: false,
                                      size: 23,
                                      minSize: 19),
                                )),
                            Padding(
                              padding:
                                  EdgeInsets.only(left: 25.0.w, top: 10.0.h),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Headingdescription(
                                    text: Strings.loginDesc(context),
                                    centerAlign: false,
                                    size: 13,
                                    minSize: 9),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 20.0.h),
                              child: CommonTextField(
                                  hint: Strings.emailAddressText(context),
                                  errorText:
                                      controller.emailAddressErrorText.value,
                                  controller: controller.emailTextField(),
                                  inputType: TextInputType.emailAddress,
                                  prefixIcon: const Icon(Icons.email_outlined),
                                  needPasswordSuffixIcon: false,
                                  needprefixIcon: true,
                                  onChanged: (value) {
                                    controller.emailAddressErrorText.value = "";
                                  }),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 16.0.h),
                              child: CommonTextField(
                                hint: Strings.passwordText(context),
                                errorText: controller.passwordErrorText.value,
                                inputType: TextInputType.visiblePassword,
                                controller: controller.passwordTextField(),
                                prefixIcon: const Icon(Icons.lock_outline),
                                needPasswordSuffixIcon: true,
                                needprefixIcon: true,
                                onChanged: (value) {
                                  if (controller
                                      .passwordErrorText.value.isNotEmpty) {
                                    controller.passwordErrorText.value = "";
                                  }
                                },
                              ),
                            ),
                            Padding(
                              padding:
                                  EdgeInsets.only(right: 22.0.w, top: 8.0.h),
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(AppLinks.forgot_password_screen);
                                },
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Text(
                                    style: TextStyle(
                                        fontSize: 14.0.sp,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: 'Poppins'),
                                    "${Strings.forgotPasswordText(context)} ?",
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 40.0.h),
                              child: FullWidthButton(
                                text: Strings.loginText(context),
                                color: MyColors.themeRedColor,
                                onPressed: () async {
                                  controller.pleaseValidateData();
                                },
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.offAllNamed(AppLinks.select_service_screen);
                              },
                              child: Padding(
                                padding: EdgeInsets.only(top: 10.h),
                                child: AutoSizeText(
                                  Strings.notNowText(Get.context!),
                                  maxLines: 1,
                                  minFontSize: 10,
                                  maxFontSize: 12,
                                  style: const TextStyle(
                                      fontSize: 12, fontFamily: 'Poppins'),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 10.0.h),
                              child: Align(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                        "${Strings.newUserText(Get.context!)}? ",
                                        style: TextStyle(
                                            fontSize: 14.0.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Poppins')),
                                    GestureDetector(
                                      onTap: () {
                                        controller.emailTextField.value.text =
                                            "";
                                        controller
                                            .passwordTextField.value.text = "";
                                        Get.toNamed(AppLinks.signup_screen);
                                      },
                                      child: Align(
                                        alignment: Alignment.topRight,
                                        child: Text(
                                          style: TextStyle(
                                              color: const Color(0xFFD60107),
                                              fontSize: 14.0.sp,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: 'Poppins'),
                                          Strings.signupText(Get.context!),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
