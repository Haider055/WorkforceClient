import 'dart:io';
import 'dart:math';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/SignupContoller.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/widgets/CommonTextField.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/RedClickableText.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButton.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class SignupScreen extends GetView<SignUpContoller> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SafeArea(
        bottom: Platform.isAndroid ? true : false,
        top: false,
        child: Scaffold(
          backgroundColor: Get.context!.appColors.whiteColor,
          body: Column(
            children: [
              SizedBox(
                height: 50.h,
              ),
              GestureDetector(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Get.back();
                },
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 12.0.w),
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
              Obx(() {
                return Padding(
                  padding: EdgeInsets.only(top: 32.0.h),
                  child: SvgPicture.asset(
                    Constants.isDarkMode.value
                        ? "lib/assets/icons/auftragnowIconWhiteRed.svg"
                        : "lib/assets/icons/auftragnowRedBalck.svg",
                    fit: BoxFit.contain,
                  ),
                );
              }),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(vertical: 20.0.h),
                    child: Obx(() {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: EdgeInsets.only(left: 20.0.w),
                              child: HeadingTextW600(
                                  text: Strings.registerText(context),
                                  centerAlign: false,
                                  size: 24,
                                  minSize: 20),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 22.0.h),
                            child: CommonTextField(
                                errorText: controller.nameErrorText.value,
                                hint: Strings.fullNameAddressText(context),
                                controller: controller.nameTextField(),
                                inputType: TextInputType.name,
                                prefixIcon: const Icon(Icons.person_2_outlined),
                                needPasswordSuffixIcon: false,
                                onChanged: (value) {
                                  controller.nameErrorText.value = "";
                                },
                                needprefixIcon: true),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 16.0.h),
                            child: CommonTextField(
                                errorText:
                                    controller.emailAddressErrorText.value,
                                hint: Strings.emailAddressText(context),
                                controller: controller.emailTextField(),
                                inputType: TextInputType.emailAddress,
                                prefixIcon: const Icon(Icons.email_outlined),
                                needPasswordSuffixIcon: false,
                                onChanged: (value) {
                                  controller.emailAddressErrorText.value = "";
                                },
                                needprefixIcon: true),
                          ),
                          Padding(
                            padding: EdgeInsetsGeometry.only(
                                top: 16.0.h, left: 19.0.w, right: 19.0.w),
                            child: TextFormField(
                              autofillHints: const [
                                AutofillHints.telephoneNumber
                              ],
                              controller: controller.phoneTextField(),
                              keyboardType: TextInputType.phone,
                              maxLines: 1,
                              maxLength: 10,
                              onChanged: (value) {
                                if (value.isNotEmpty) {
                                  controller.phoneErrorText.value = "";
                                }
                              },
                              decoration: InputDecoration(
                                hintText: Strings.phoneText(context),
                                errorText:
                                    controller.phoneErrorText.value.isEmpty
                                        ? null
                                        : controller.phoneErrorText.value,
                                counterText: "",
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide(
                                      width: 2.w,
                                      color: Colors.red.withOpacity(0.7)),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide(
                                      width: 2.w,
                                      color: Colors.red.withOpacity(0.7)),
                                ),
                                filled: true,
                                fillColor: controller
                                        .phoneErrorText.value.isNotEmpty
                                    ? Colors.red.withValues(alpha: 0.12)
                                    : Get.context!.appColors.lightSilverColor,
                                hintStyle: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14.sp,
                                  color: Get.context!.appColors.blackColor80,
                                  fontWeight: FontWeight.w400,
                                ),

                                // Country code picker on the left
                                prefixIcon: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Hardcoded to Germany (+49) for now.
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 16.w, right: 8.w),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            "🇩🇪",
                                            style: TextStyle(fontSize: 18.sp),
                                          ),
                                          SizedBox(width: 6.w),
                                          Text(
                                            "+49",
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 14.sp,
                                              color: Get.context!.appColors
                                                  .blackColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 24.h,
                                      width: 1,
                                      color:
                                          Get.context!.appColors.blackColor80,
                                    ),
                                    SizedBox(width: 8.w),
                                  ],
                                ),
                                prefixIconConstraints: const BoxConstraints(
                                    minWidth: 0, minHeight: 0),

                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 14.h),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide(
                                      width: 2.w,
                                      color: Get
                                          .context!.appColors.fieldBorderColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide(
                                      width: 2.w,
                                      color: Get
                                          .context!.appColors.fieldBorderColor),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide(
                                      width: 2.w,
                                      color: Get
                                          .context!.appColors.fieldBorderColor),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 16.0.h),
                            child: CommonTextField(
                                errorText: controller.passErrorText.value,
                                hint: Strings.passwordText(context),
                                controller: controller.passwordTextField(),
                                prefixIcon: const Icon(Icons.lock_outline),
                                inputType: TextInputType.visiblePassword,
                                needPasswordSuffixIcon: true,
                                onChanged: (pass) {
                                  if (pass.isEmpty) {
                                    controller.showPasswordRules.value = false;
                                    return;
                                  }
                                  controller.passErrorText.value = "";
                                  controller.showPasswordRules.value = true;
                                  controller.checkPasswordStrength(pass);
                                },
                                needprefixIcon: true),
                          ),
                          Obx(() {
                            return controller.showPasswordRules.value
                                ? Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                              left: 15.0.w,
                                              top: 0.0.h,
                                              right: 15.0.w),
                                          child: TextButton.icon(
                                            onPressed: _applyGeneratedPassword,
                                            icon: const Icon(
                                              Icons.auto_fix_high,
                                              size: 18,
                                              color:
                                                  Color(MyColors.themeRedColor),
                                            ),
                                            label: Text(
                                              Strings
                                                  .generateStrongPasswordText(
                                                      Get.context!),
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w500,
                                                color: const Color(
                                                    MyColors.themeRedColor),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 23.0.w,
                                            right: 23.0.w,
                                            top: 6.0.h),
                                        child: LinearProgressIndicator(
                                          value:
                                              controller.passwordStrength.value,
                                          color: controller
                                                      .passwordStrength.value <
                                                  0.4
                                              ? Colors.red
                                              : controller.passwordStrength
                                                          .value <
                                                      0.8
                                                  ? Colors.orange
                                                  : Colors.green,
                                          minHeight: 4,
                                        ),
                                      ),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                              right: 20.0.w, top: 2.0.h),
                                          child: Text(
                                            controller
                                                .passwordStrengthText.value,
                                            style: TextStyle(
                                              color: controller.passwordStrength
                                                          .value <
                                                      0.4
                                                  ? Colors.red
                                                  : controller.passwordStrength
                                                              .value <
                                                          0.8
                                                      ? Colors.orange
                                                      : Colors.green,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(left: 18.0.w),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            _passwordRule(
                                                Strings.atLeast8CharactersText(
                                                    Get.context!),
                                                controller.passwordTextField
                                                        .value.text.length >=
                                                    10),
                                            _passwordRule(
                                                Strings.lowercaseText(
                                                    Get.context!),
                                                RegExp(r'[a-z]').hasMatch(
                                                    controller.passwordTextField
                                                        .value.text)),
                                            _passwordRule(
                                                Strings.uppercaseText(
                                                    Get.context!),
                                                RegExp(r'[A-Z]').hasMatch(
                                                    controller.passwordTextField
                                                        .value.text)),
                                            _passwordRule(
                                                "${Strings.specialSymbols(Get.context!)} (? # @ ...)",
                                                RegExp(r'[!@#\$&*~]').hasMatch(
                                                    controller.passwordTextField
                                                        .value.text)),
                                            _passwordRule(
                                                Strings.numbers(Get.context!),
                                                RegExp(r'[0-9]').hasMatch(
                                                    controller.passwordTextField
                                                        .value.text)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                : const SizedBox();
                          }),
                          // Password Strength Rules
                          Padding(
                            padding: EdgeInsets.only(top: 16.0.h),
                            child: CommonTextField(
                                errorText:
                                    controller.confirmPassErrorText.value,
                                hint: Strings.confirmPasswordText(context),
                                controller:
                                    controller.confirmPasswordTextField(),
                                prefixIcon: const Icon(Icons.lock_outline),
                                inputType: TextInputType.visiblePassword,
                                onChanged: (value) {
                                  controller.confirmPassErrorText.value = "";
                                },
                                needPasswordSuffixIcon: true,
                                needprefixIcon: true),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 18.0.h, left: 23.w),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Obx(() => SizedBox(
                                      width: 24.w,
                                      height: 24.h,
                                      child: Checkbox(
                                        value: controller.agreeToTerms.value,
                                        activeColor:
                                            const Color(MyColors.themeRedColor),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4.r),
                                        ),
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        onChanged: (val) => controller
                                            .agreeToTerms.value = val ?? false,
                                      ),
                                    )),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Wrap(
                                    alignment: WrapAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(right: 8.0.w),
                                        child: AutoSizeText(
                                          Strings
                                              .bycreatingaccountyouAgreetoourText(
                                                  Get.context!),
                                          maxLines: 2,
                                          minFontSize: 9,
                                          maxFontSize: 13,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontSize: 15),
                                        ),
                                      ),
                                      RedClickableText(
                                        text: Strings.termsAndConditionText(
                                            Get.context!),
                                        size: 13,
                                        callback: () {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                          Get.toNamed(
                                              AppLinks.legal_detail_screen,
                                              arguments: {
                                                'slug': 'terms-services',
                                                'title': Strings
                                                    .termsAndConditionText(
                                                        context),
                                                'url':
                                                    '${Constants.baseUrl}/legal/terms-services',
                                              });
                                        },
                                      ),
                                      AutoSizeText(
                                        ' ${Strings.and(Get.context!)} ',
                                        maxLines: 1,
                                        minFontSize: 9,
                                        maxFontSize: 13,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 15),
                                      ),
                                      RedClickableText(
                                        size: 13,
                                        text:
                                            Strings.privacyPolicy(Get.context!),
                                        callback: () {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                          Get.toNamed(
                                              AppLinks.legal_detail_screen,
                                              arguments: {
                                                'slug': 'privacy-policy',
                                                'title': Strings.privacyPolicy(
                                                    Get.context!),
                                                'url':
                                                    '${Constants.baseUrl}/legal/privacy-policy',
                                              });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 20.0.h),
                            child: FullWidthButton(
                              text: Strings.registerText(context),
                              color: MyColors.themeRedColor,
                              onPressed: () async {
                                pleaseValidateData();
                              },
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.only(top: 10.0.h, bottom: 4.0.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AutoSizeText(
                                  ' ${Strings.alreadyHaveAnAccountText(Get.context!)} ',
                                  maxLines: 1,
                                  minFontSize: 10,
                                  maxFontSize: 14,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 15),
                                ),
                                RedClickableText(
                                  size: 14,
                                  text: Strings.loginText(Get.context!),
                                  callback: () {
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                    Get.back();
                                  },
                                ),
                              ],
                            ),
                          )
                        ],
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _passwordRule(String text, bool isValid) {
    return Padding(
      padding: EdgeInsets.only(left: 8.0.w),
      child: Row(
        children: [
          isValid
              ? Image.asset("lib/assets/icons/greentick.png",
                  height: 10.h, width: 10.w)
              : Image.asset("lib/assets/icons/graytick.png",
                  height: 10.h, width: 10.w),
          SizedBox(width: 5.w),
          Text(text,
              style: TextStyle(color: isValid ? Colors.green : Colors.grey)),
        ],
      ),
    );
  }

  /// 8 characters with at least one uppercase, lowercase, number and
  /// special character (from the set the password rules accept).
  String _generatePassword() {
    const upper = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
    const lower = 'abcdefghijkmnopqrstuvwxyz';
    const digits = '23456789';
    const special = '!@#\$&*~';
    const all = upper + lower + digits + special;
    final random = Random.secure();
    String pick(String chars) => chars[random.nextInt(chars.length)];

    final chars = <String>[
      pick(upper),
      pick(lower),
      pick(digits),
      pick(special),
    ];
    while (chars.length < 8) {
      chars.add(pick(all));
    }
    chars.shuffle(random);
    return chars.join();
  }

  void _applyGeneratedPassword() {
    final password = _generatePassword();
    controller.passwordTextField.value.text = password;
    controller.confirmPasswordTextField.value.text = password;
    controller.passErrorText.value = "";
    controller.confirmPassErrorText.value = "";
    controller.checkPasswordStrength(password);
  }

  Future<void> pleaseValidateData() async {
    bool hasEmptyField = false;
    if (controller.nameTextField.value.text.isEmpty) {
      controller.nameErrorText.value =
          Strings.nameCannotBeEmptyText(Get.context!);
      hasEmptyField = true;
    }
    if (controller.emailTextField.value.text.isEmpty) {
      controller.emailAddressErrorText.value =
          Strings.emailCannotBeEmptyText(Get.context!);
      hasEmptyField = true;
    }
    if (controller.phoneTextField.value.text.isEmpty) {
      controller.phoneErrorText.value =
          Strings.phoneCannotBeEmptyText(Get.context!);
      hasEmptyField = true;
    }
    if (controller.passwordTextField.value.text.isEmpty) {
      controller.passErrorText.value =
          Strings.passwordCannotBeEmptyText(Get.context!);
      hasEmptyField = true;
    }
    if (controller.confirmPasswordTextField.value.text.isEmpty) {
      controller.confirmPassErrorText.value =
          Strings.confirmPasswordCannotBeEmptyText(Get.context!);
      hasEmptyField = true;
    }
    if (hasEmptyField) {
      return;
    }
    if (controller.passwordTextField.value.text.length < 8) {
      controller.passErrorText.value =
          Strings.passwordCannotBeLessthan8charactersText(Get.context!);
      // Fluttertoast.showToast(
      //     msg: Strings.passwordCannotBeLessthan8charactersText(Get.context!));
      return;
    }
    if (controller.nameTextField.value.text.isNotEmpty &&
        controller.emailTextField.value.text.isNotEmpty &&
        controller.phoneTextField.value.text.isNotEmpty &&
        controller.passwordTextField.value.text.isNotEmpty &&
        controller.confirmPasswordTextField.value.text.isNotEmpty) {
      if (controller.nameTextField.value.text.length < 4) {
        controller.nameErrorText.value =
            Strings.nameMustBeAtLeast(Get.context!);
      } else if (!Commons.isValidEmail(
          controller.emailTextField.value.text.toString())) {
        controller.emailAddressErrorText.value =
            Strings.pleaseEnterValidEmail(Get.context!);
      } else if (!controller.phoneTextField.value.text
          .toString()
          .isPhoneNumber) {
        controller.phoneErrorText.value =
            Strings.pleaseEnterValidPhoneText(Get.context!);
      } else if (controller.passwordStrength.value < 0.8) {
        Fluttertoast.showToast(
            msg: Strings.pleaseFollowPasswordRules(Get.context!));
      } else if (controller.confirmPasswordTextField.value.text.toString() !=
          controller.passwordTextField.value.text.toString()) {
        controller.confirmPassErrorText.value =
            Strings.confirmPasswordErrorText(Get.context!);
      } else {
        if (!controller.agreeToTerms.value) {
          Fluttertoast.showToast(
              msg:
                  Strings.pleaseagreeToOurTermsAndConditionsText(Get.context!));
          return;
        }

        FocusManager.instance.primaryFocus?.unfocus();
        Commons.showProgressDialog(Get.context!);
        String res = await controller.pleaseRegisterUser();
        if (res != "") {
          Commons.hideProgressDialog();
          // Plain Dialog, not Get.defaultDialog: AlertDialog's IntrinsicWidth
          // can't measure AutoSizeText (LayoutBuilder), which broke the
          // dialog and made the screen look frozen.
          Get.dialog(
            Dialog(
              backgroundColor: Get.context!.appColors.whiteColor,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              insetPadding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      // Illustration on a soft red halo
                      Image.asset(
                        controller.dialogIconsUrl.value,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        Strings.failedText(Get.context!),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Get.context!.appColors.blackColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        res,
                        textAlign: TextAlign.center,
                        maxLines: 6,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Get.context!.appColors.blackColor
                              .withOpacity(0.7),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins',
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(MyColors.themeRedColor),
                            foregroundColor: Get.context!.appColors.whiteColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () => Get.back(),
                          child: Text(
                            Strings.okText(Get.context!),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            barrierDismissible: true,
            barrierColor: Colors.black.withValues(alpha: 0.45),
          );
        } else {
          Commons.hideProgressDialog();
        }
      }
    }
  }
}
