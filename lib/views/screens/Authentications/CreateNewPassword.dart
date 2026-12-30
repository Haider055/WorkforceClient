import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:workforceclientapp/Controllers/CreateNewPasswordController.dart';
import 'package:workforceclientapp/Controllers/OPTVerificationController.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/widgets/CommonTextField.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButton.dart';
import 'package:get/get.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class CreateNewPassword extends GetView<CreateNewPasswordController> {
  const CreateNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: true,
        onPopInvokedWithResult: (didPop, result) {
          // if (didPop) {
          //   Get.back();
          // }
        },
        child: Scaffold(
          backgroundColor: Get.context!.appColors.whiteColor,
          // Same layout as OTPVerificationScreen: back button and logo fixed
          // at the top, the form centred and scrollable below them.
          body: Column(
            children: [
              SizedBox(
                height: 50.h,
              ),
              GestureDetector(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Get.back();
                  Get.back();
                  if (Get.isRegistered<OTPVerificationController>()) {
                    Get.find<OTPVerificationController>().pinController.clear();
                  }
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
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Image.asset(
                            "lib/assets/images/createnewpasswordimage.png",
                            fit: BoxFit.contain,
                            height: 170.h,
                            width: 200.w,
                          ),
                        ),
                        SizedBox(
                          height: 24.h,
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20.0.w, right: 20.0.w),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: HeadingTextW600(
                                text: Strings.createNewPasswordText(context),
                                centerAlign: false,
                                size: 22,
                                minSize: 18),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 40.0.h),
                          child: Obx(() {
                            return CommonTextField(
                              errorText: controller.passErrorText.value,
                              hint: Strings.passwordText(context),
                              controller: controller.passwordTextField(),
                              inputType: TextInputType.visiblePassword,
                              prefixIcon: const Icon(Icons.lock_outline),
                              needPasswordSuffixIcon: true,
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.showPasswordRules.value = false;
                                  return;
                                }
                                controller.passErrorText.value = "";
                                controller.showPasswordRules.value = true;

                                controller.passwordInput.value = value;

                                controller.checkPasswordStrength(value);
                              },
                              needprefixIcon: true,
                            );
                          }),
                        ),
                        Obx(() {
                          final pass = controller.passwordInput.value;

                          return controller.showPasswordRules.value
                              ? Padding(
                                  padding: EdgeInsets.only(left: 18.0.w),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(top: 0.0.h),
                                        child: TextButton.icon(
                                          onPressed: _applyGeneratedPassword,
                                          icon: const Icon(
                                            Icons.auto_fix_high,
                                            size: 18,
                                            color:
                                                Color(MyColors.themeRedColor),
                                          ),
                                          label: Text(
                                            Strings.generateStrongPasswordText(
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
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 8.0.w,
                                            right: 20.0.w,
                                            top: 6.0.h,
                                            bottom: 8.0.h),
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
                                      controller.passwordRule(
                                          Strings.atLeast8CharactersText(
                                              Get.context!),
                                          pass.length >= 8),
                                      controller.passwordRule(
                                          Strings.lowercaseText(Get.context!),
                                          RegExp(r'[a-z]').hasMatch(pass)),
                                      controller.passwordRule(
                                          Strings.uppercaseText(Get.context!),
                                          RegExp(r'[A-Z]').hasMatch(pass)),
                                      controller.passwordRule(
                                          "${Strings.specialSymbols(Get.context!)} (? # @ ...)",
                                          RegExp(r'[!@#\$&*~]').hasMatch(pass)),
                                      // Was labelled Strings.dataNotFound — this
                                      // row checks for digits.
                                      controller.passwordRule(
                                          Strings.numbers(Get.context!),
                                          RegExp(r'[0-9]').hasMatch(pass)),
                                    ],
                                  ),
                                )
                              : const SizedBox();
                        }),
                        Padding(
                          padding: EdgeInsets.only(top: 16.0.h),
                          child: Obx(() {
                            return CommonTextField(
                              errorText: controller.confirmPassErrorText.value,
                              hint: Strings.confirmPasswordText(context),
                              controller: controller.confirmPasswordTextField(),
                              inputType: TextInputType.visiblePassword,
                              prefixIcon: const Icon(Icons.lock_outline),
                              needPasswordSuffixIcon: true,
                              needprefixIcon: true,
                              onChanged: (value) {
                                controller.confirmPassErrorText.value = "";
                              },
                            );
                          }),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 40.0.h),
                          child: FullWidthButton(
                            text: Strings.updateText(context),
                            color: MyColors.themeRedColor,
                            onPressed: () => _onUpdate(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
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
    controller.passwordInput.value = password;
    controller.passErrorText.value = "";
    controller.confirmPassErrorText.value = "";
    controller.checkPasswordStrength(password);
  }

  Future<void> _onUpdate(BuildContext context) async {
    final password = controller.passwordTextField.value.text;
    final confirm = controller.confirmPasswordTextField.value.text;

    // Show the error under each empty field instead of a toast.
    controller.passErrorText.value =
        password.isEmpty ? Strings.passwordCannotBeEmptyText(context) : "";
    controller.confirmPassErrorText.value = confirm.isEmpty
        ? Strings.confirmPasswordCannotBeEmptyText(context)
        : "";
    if (password.isEmpty || confirm.isEmpty) {
      return;
    }

    if (controller.showPasswordRules.value) {
      Fluttertoast.showToast(msg: Strings.pleaseFollowPasswordRules(context));
      return;
    }

    if (password != confirm) {
      Fluttertoast.showToast(msg: Strings.confirmPasswordErrorText(context));
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    try {
      Commons.showProgressDialog(context);
      var res = await controller.pleaseResetPassword(controller.email.value);
      if (res) {
        Get.back();
        Future.delayed(
          const Duration(milliseconds: 60),
          () {
            Get.back();
          },
        );
        Future.delayed(
          const Duration(milliseconds: 120),
          () {
            Get.back();
          },
        );
      }
    } catch (e) {
      debugPrint('pleaseResetPassword error: $e');
    } finally {
      Commons.hideProgressDialog();
    }
  }
}
