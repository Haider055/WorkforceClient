import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';

class LoginContoller extends GetxController {
  final emailTextField = TextEditingController().obs;
  final passwordTextField = TextEditingController().obs;
  late SharedPreferences _prefs;
  RxString emailAddressErrorText = "".obs;
  RxString passwordErrorText = "".obs;
  String preAuthToken = "";

  Future<String> pleaseLoginUser() async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/login'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{
              'email': emailTextField.value.text.toString(),
              'password': passwordTextField.value.text.toString(),
            }),
          )
          .timeout(const Duration(seconds: 5));

      Commons.hideProgressDialog();
      Map<String, dynamic> jsonData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        _prefs = await SharedPreferences.getInstance();
        String msg = jsonData['message'];
        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];
            if (dataObj.keys.contains('resend_available_at')) {
              Constants.resendAvailableAt =
                  dataObj['resend_available_at'].toString();
            }
            if (dataObj.keys.contains('requires_2fa')) {
              if (dataObj['requires_2fa'] == true) {
                if (dataObj['pre_auth_token'] != null) {
                  preAuthToken = dataObj['pre_auth_token'];
                  Commons.hideProgressDialog();
                  return "pre_auth";
                }
              }
            }

            //save the token
            if (dataObj.keys.contains('token')) {
              String tokenString = dataObj['token'];
              await _prefs.setString('token', tokenString);
            }
            if (dataObj.keys.contains('user')) {
              if (dataObj['user'] != null) {
                //save the remaining_requests
                try {
                  if (dataObj['user'].containsKey('invitation_request_quota')) {
                    if (dataObj['user']['invitation_request_quota'] != null) {
                      if (dataObj['user']['invitation_request_quota']
                              ['remaining_requests'] !=
                          null) {
                        await _prefs.setInt(
                          'remaining_requests',
                          dataObj['user']['invitation_request_quota']
                              ['remaining_requests'],
                        );
                      }
                    }
                  }
                } catch (e) {
                  throw Exception(e);
                }

                //check the user role
                if (dataObj['user']['role'] != null) {
                  if (dataObj['user']['role'] == "tradeperson") {
                    Fluttertoast.showToast(
                      msg: Strings.onlyUsersAllowedToLoginText(Get.context!),
                    );
                    return "otherUser";
                  } else {
                    await saveUserInfo(dataObj['user']);
                    fCMSaveToken();
                    pleaseChangeLanguage();
                    Fluttertoast.showToast(msg: msg);
                    return "done";
                  }
                }
              } else {
                return Strings.somethingWentWrong(Get.context!);
              }
            } else {
              return Strings.somethingWentWrong(Get.context!);
            }
            return Strings.somethingWentWrong(Get.context!);
          } else {
            return Strings.somethingWentWrong(Get.context!);
          }
        } else {
          return Strings.somethingWentWrong(Get.context!);
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
          msg: Strings.accountBlockedMessage(Get.context!),
        );
        Commons.logoutUser(true);
        return '';
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        String msg = jsonData['message'];
        return '';
      } else {
        if (jsonData.keys.contains('errors')) {
          Map<String, dynamic> errorObj = jsonData['errors'];
          if (errorObj.keys.contains('email_verified')) {
            if (!errorObj['email_verified']) {
              Fluttertoast.showToast(
                msg: Strings.pleaseVerifyYourEmail(Get.context!),
              );
              Constants.emailToVerify = emailTextField.value.text.toString();
              return "emailNotVerified";
            }
          }
        }
        String msg = jsonData['message'];
        // Fluttertoast.showToast(msg: msg);
        return msg;
      }
    } on TimeoutException {
      Commons.hideProgressDialog();
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      throw Exception('Request timed out');
    } catch (e) {
      Commons.hideProgressDialog();
      throw Exception(e);
    }
  }

  Future<void> fCMSaveToken() async {
    try {
      if (Platform.isAndroid) {
        final androidInfo = await DeviceInfoPlugin().androidInfo;
        if (androidInfo.version.sdkInt >= 33) {
          await FirebaseMessaging.instance.requestPermission(
            alert: true,
            announcement: false,
            badge: true,
            carPlay: false,
            criticalAlert: false,
            sound: true,
          );
        }
      } else {
        await FirebaseMessaging.instance.requestPermission(
          provisional: false,
          sound: true,
          alert: true,
          badge: true,
        );
      }

      getTokenAndUpdate();
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> getTokenAndUpdate() async {
    try {
      String? token = "";
      String? deviceId = "";

      try {
        token = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        print(e.toString());
        return "";
      }
      try {
        deviceId = await getDeviceId();
      } catch (e) {
        print(e.toString());
        return "";
      }
      print("token: $token");
      print("deviceId: $deviceId");

      final response = await http.post(
        Uri.parse('${Constants.baseUrl}/fcm-token'),
        headers: await Commons.manageRequestHeader(),
        body: jsonEncode(<String, String>{
          "token": token.toString(),
          "device_type": Platform.isAndroid ? "ANDROID" : "IOS",
          "device_id": deviceId.toString(),
        }),
      );
      print("object");
      //print(response.body);

      Map<String, dynamic> jsonData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        print("Token updated on server successfully");
        _prefs = await SharedPreferences.getInstance();
        await _prefs.setString('fcm_token', token!);
        await _prefs.setString('device_id', deviceId.toString());

        return "";
      } else {
        Fluttertoast.showToast(
          msg: Strings.notificationSetupError(Get.context!),
        );
        return "";
      }
    } catch (e) {
      Commons.hideProgressDialog();
      print(e.toString());
    }
    return "";
  }

  Future<String?> getDeviceId() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // Android ID (may not be stable)
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor; // iOS unique device ID
    }
    return null;
  }

  Future<void> pleaseValidateData() async {
    if (emailTextField.value.text.isEmpty) {
      // Fluttertoast.showToast(
      //     msg: Strings.emailCannotBeEmptyText(
      //   Get.context!,
      // ));
      emailAddressErrorText.value = Strings.emailCannotBeEmptyText(
        Get.context!,
      );
    }
    if (passwordTextField.value.text.isEmpty) {
      // Fluttertoast.showToast(
      //     msg: Strings.passwordCannotBeEmptyText(
      //   Get.context!,
      // ));
      passwordErrorText.value = Strings.passwordCannotBeEmptyText(Get.context!);
    }
    if (emailTextField.value.text.isEmpty ||
        passwordTextField.value.text.isEmpty) {
      return;
    }
    if (Commons.isValidEmail(emailTextField.value.text)) {
      if (passwordTextField.value.length < 8) {
        // Fluttertoast.showToast(
        //     msg: Strings.passwordCannotBeLessthan8charactersText(Get.context!));
        passwordErrorText.value =
            Strings.passwordCannotBeLessthan8charactersText(Get.context!);
        return;
      }
      Commons.showProgressDialog(Get.context!);
      String res = await pleaseLoginUser();
      if (res.isEmpty) {
        return;
      }
      Commons.hideProgressDialog();
      if (res == "emailNotVerified") {
        try {
          Get.toNamed(
            AppLinks.otp_verification_screen,
            arguments: {
              "email": Constants.emailToVerify,
              "fromWhere": "login",
              'resend_available_at': Constants.resendAvailableAt.isEmpty
                  ? null
                  : Constants.resendAvailableAt
            },
          );
        } catch (e) {
          e.printError();
        }
      } else if (res == "done") {
        try {
          if (Constants.fromWhere == "JobPostCompletedScreen") {
            Get.offAllNamed(AppLinks.job_post_completed_screen);
          } else {
            Get.offAllNamed(AppLinks.select_service_screen);
          }
        } catch (e) {
          e.printError();
        }
      } else if (res == "otherUser") {
      } else if (res == "pre_auth") {
        try {
          Get.toNamed(
            AppLinks.otp_verification_screen,
            arguments: {
              "password": passwordTextField.value.text.toString(),
              "fromWhere": "login",
              "email": emailTextField.value.text.toString(),
              "pre_auth_token": preAuthToken,
              "resend_available_at": Constants.resendAvailableAt,
            },
          );
        } catch (e) {
          e.printError();
        }
      } else {
        try {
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
                        "lib/assets/images/signuperrorimage.png",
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
                          color: Get.context!.appColors.darkGrayColor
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
                            foregroundColor: Colors.white,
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
        } catch (e) {
          e.printError();
        }
      }
    } else {
      Commons.hideProgressDialog();
      // Fluttertoast.showToast(msg: Strings.pleaseEnterValidEmail(Get.context!));
      emailAddressErrorText.value = Strings.pleaseEnterValidEmail(Get.context!);
    }
  }

  Future<bool> pleaseChangeLanguage() async {
    try {
      print("language updated");
      String lang = await Commons.getPrefLanguageValue();
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/locale'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, dynamic>{'language': lang}),
          )
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = jsonDecode(response.body);
      //print(response.body);

      if (response.statusCode == 200) {
        if (jsonData['success']) {
          return true;
        } else {
          //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
          return false;
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
          msg: Strings.accountBlockedMessage(Get.context!),
        );
        Commons.logoutUser(true);
        return false;
      } else {
        //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return false;
      }
    } on TimeoutException {
      Commons.hideProgressDialog();
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return false;
    } catch (e) {
      Commons.hideProgressDialog();
      throw Exception(e);
    }
  }

  Future<void> saveUserInfo(Map<String, dynamic> userObj) async {
    _prefs = await SharedPreferences.getInstance();
    await _prefs.setString('isLogin', "loggedIn");
    await _prefs.setBool('isSuspended', false);
    await _prefs.setInt('id', userObj['id'] ?? -1);
    await _prefs.setString('name', userObj['name'] ?? "");
    await _prefs.setString('email', userObj['email'] ?? "");
    await _prefs.setString(
      'password',
      passwordTextField.value.text.toString() ?? "",
    );
    await _prefs.setString('phone', userObj['phone'] ?? "");
    await _prefs.setString('profile_img', userObj['profile_img'] ?? "");
    await _prefs.setBool(
      'two_factor_enabled',
      userObj['two_factor_enabled'] ?? false,
    );
  }
}
