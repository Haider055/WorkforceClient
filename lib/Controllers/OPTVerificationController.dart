import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Controllers/LoginContoller.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';

class OTPVerificationController extends GetxController
    with WidgetsBindingObserver {
  late SharedPreferences _prefs;

  RxString email = "".obs;
  RxString preAuthToken = "".obs;
  RxString password = "".obs;
  RxString pinCode = "".obs;
  RxString fromWhere = "".obs;
  final data = Get.arguments;
  final LoginContoller loginContoller = Get.put(LoginContoller());
  RxString middleText = "".obs;
  RxInt middleTextCode = 0xff000000.obs;
  RxInt outlineBorderColor = 0xFFC8C5C5.obs;
  RxInt completeBorderColor = 0xff00D712.obs;
  RxInt verifyButtonColor = 0xffDDDDDD.obs;
  int tokenRetry = 0;

  RxInt remainingSeconds = 300.obs;
  Timer? _countdownTimer;
  RxBool canResend = false.obs;
  String? resendAvailableAt;
  DateTime? _resendAt;

  // Countdown shown in the "please wait" dialog when resend is rate limited.
  Timer? _waitTimer;
  final RxInt _waitSecondsLeft = 0.obs;

  late final SmsRetriever smsRetriever;
  final TextEditingController pinController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    email.value = data['email'].toString();
    fromWhere.value = data['fromWhere'].toString();
    if (data['pre_auth_token'] != null) {
      preAuthToken.value = data['pre_auth_token'].toString();
    }
    if (data['password'] != null) {
      password.value = data['password'].toString();
    }
    if (data['email'] != null) {
      email.value = data['email'].toString();
    }
    if (_countdownTimer != null) {
      _countdownTimer?.cancel();
    }
    resendAvailableAt = Constants.resendAvailableAt;
    if (resendAvailableAt!.isEmpty) {
      resendAvailableAt = null;
    }
    Constants.resendAvailableAt = "";

    startTimer();

    if (kIsWeb) {
      BrowserContextMenu.disableContextMenu();
    }
    pinController.clear();
  }

  void startTimer() {
    // Store the absolute moment the resend becomes available, so the countdown
    // stays correct even if the timer is paused while the app is in background.
    _resendAt = DateTime.tryParse(resendAvailableAt ?? '')?.toLocal() ??
        DateTime.now().add(const Duration(seconds: 300));
    _countdownTimer?.cancel();
    _tick();
    if (!canResend.value) {
      _countdownTimer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _tick(),
      );
    }
  }

  void _tick() {
    if (_resendAt == null) return;
    final seconds = _resendAt!.difference(DateTime.now()).inSeconds;
    remainingSeconds.value = seconds > 0 ? seconds : 0;
    canResend.value = seconds <= 0;
    if (seconds <= 0) {
      _countdownTimer?.cancel();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Re-sync immediately with the real clock when returning to foreground.
      _tick();
    }
  }

  String get formattedTime {
    final minutes = (remainingSeconds.value ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds.value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _countdownTimer?.cancel();
    _waitTimer?.cancel();
    if (kIsWeb) {
      BrowserContextMenu.enableContextMenu();
    }
    pinController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  Future<String> pleaseRegisterUser(
    String name,
    String email,
    String password,
    String confirmpassword,
    String phone,
    BuildContext context,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/register'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{
              'name': name,
              'email': email,
              'phone': phone,
              'password': password,
              'password_confirmation': confirmpassword,
              'user_type': 'user',
            }),
          )
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return '';
      } else {
        // Fluttertoast.showToast(msg: Strings.somethingWentWrong(context))
        return "failed";
      }
    } on TimeoutException {
      Commons.hideProgressDialog();
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      // Fluttertoast.showToast(msg: Strings.somethingWentWrong(context))
      return "failed";
    } catch (e) {
      Commons.hideProgressDialog();
      throw Exception(e);
    }
    return "failed";
  }

  Future<bool> sendOtpAgain(String email, BuildContext context) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/send-otp'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{"email": email}),
          )
          .timeout(const Duration(seconds: 5));
      print(response.body);

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.
        if (jsonData['success']) {
          final responseData = jsonData['data'];
          resendAvailableAt = responseData is Map
              ? responseData['resend_available_at']?.toString()
              : null;
          Fluttertoast.showToast(msg: Strings.otpSentText(Get.context!));
          print("object");
          return true;
          // return directLoginUser(context);
        } else {
          if (_showResendWaitIfNeeded(jsonData)) return false;
          Fluttertoast.showToast(
            msg: Strings.otpFailedToSentText(Get.context!),
          );
          print("object1");
          return false;
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
          msg: Strings.accountBlockedMessage(Get.context!),
        );
        Commons.logoutUser(true);
        return false;
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return false;
      } else {
        if (_showResendWaitIfNeeded(jsonData)) return false;
        Fluttertoast.showToast(msg: Strings.otpFailedToSentText(Get.context!));
        print("object2");
        return false;
      }
    } on TimeoutException {
      Commons.hideProgressDialog();
      Fluttertoast.showToast(msg: Strings.otpFailedToSentText(Get.context!));
      return false;
    } catch (e) {
      Commons.hideProgressDialog();
      throw Exception(e);
    }
  }

  /// Shows the wait dialog with a countdown when the response carries
  /// errors.resend_available_at. Returns true if the dialog was shown.
  bool _showResendWaitIfNeeded(Map<String, dynamic> jsonData) {
    final errors = jsonData['errors'];
    final target = errors is Map
        ? DateTime.tryParse('${errors['resend_available_at'] ?? ''}')?.toLocal()
        : null;
    if (target == null) return false;
    final msg = jsonData['message']?.toString() ?? '';
    _showResendWaitDialog(msg, target);
    return true;
  }

  String _formatWait(int totalSeconds) {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '${h.toString().padLeft(2, '0')}:$mm:$ss' : '$mm:$ss';
  }

  void _showResendWaitDialog(String msg, DateTime target) {
    int remaining() {
      final diff = target.difference(DateTime.now()).inSeconds;
      return diff > 0 ? diff : 0;
    }

    _waitTimer?.cancel();
    _waitSecondsLeft.value = remaining();
    if (_waitSecondsLeft.value > 0) {
      _waitTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        _waitSecondsLeft.value = remaining();
        if (_waitSecondsLeft.value == 0) timer.cancel();
      });
    }

    Get.dialog(
      Dialog(
        backgroundColor: Get.context!.appColors.whiteColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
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
                  msg,
                  textAlign: TextAlign.center,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Get.context!.appColors.blackColor
                        .withValues(alpha: 0.7),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Poppins',
                    height: 1.5,
                  ),
                ),
                Obx(() => _waitSecondsLeft.value > 0
                    ? Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          _formatWait(_waitSecondsLeft.value),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(MyColors.themeRedColor),
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                      )
                    : const SizedBox.shrink()),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(MyColors.themeRedColor),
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
    ).then((_) {
      _waitTimer?.cancel();
      _waitTimer = null;
      _waitSecondsLeft.value = 0;
    });
  }

  Future<String> pleaseVerifyOTP(
    String otp,
    String email,
    BuildContext context,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/verify-otp'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{
              "email": email,
              "otp": otp,
              "type": "register",
            }),
          )
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.
        if (jsonData['success']) {
          String msg = jsonData['message'];
          Fluttertoast.showToast(msg: msg);
          // return directLoginUser(context);
          return "success";
        } else {
          String msg = jsonData['message'];
          return msg;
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
        return '';
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        String msg = jsonData['message'];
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

  Future<String> verify2FA(
    String token,
    String otp,
    BuildContext context,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/2fa/verify'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{
              'otp': otp,
              'pre_auth_token': preAuthToken.value.toString(),
            }),
          )
          .timeout(const Duration(seconds: 5));
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        _prefs = await SharedPreferences.getInstance();
        String msg = jsonData['message'];
        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];

            if (dataObj.keys.contains('token')) {
              String tokenString = dataObj['token'];
              await _prefs.setString('token', tokenString);
            }
            if (dataObj.keys.contains('user')) {
              if (dataObj['user'] != null) {
                if (dataObj['user']['role'] != null) {
                  if (dataObj['user']['role'] == "tradeperson") {
                    Fluttertoast.showToast(
                      msg: Strings.onlyUsersAllowedToLoginText(Get.context!),
                    );
                    return "otherUser";
                  } else {
                    await saveUserInfo(dataObj['user']);
                    fCMSaveToken();
                    Fluttertoast.showToast(msg: msg);
                    // TextInput.finishAutofillContext(shouldSave: true);
                    return "done";
                  }
                }
              } else {
                // Fluttertoast.showToast(msg: Strings.somethingWentWrongText);
                return Strings.somethingWentWrong(Get.context!);
              }
            } else {
              // Fluttertoast.showToast(msg: Strings.somethingWentWrongText);
              return Strings.somethingWentWrong(Get.context!);
            }
            return Strings.somethingWentWrong(Get.context!);
          } else {
            // Fluttertoast.showToast(msg: Strings.somethingWentWrongText);
            return Strings.somethingWentWrong(Get.context!);
          }
        } else {
          // Fluttertoast.showToast(msg: Strings.somethingWentWrongText);
          return Strings.somethingWentWrong(Get.context!);
        }
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return '';
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        // Fluttertoast.showToast(msg: Strings.somethingWentWrong(context))
        return "failed";
      }
    } on TimeoutException {
      Commons.hideProgressDialog();
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      // Fluttertoast.showToast(msg: Strings.somethingWentWrong(context))
      return "failed";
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
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return '';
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

  Future<void> saveUserInfo(Map<String, dynamic> userObj) async {
    _prefs = await SharedPreferences.getInstance();
    await _prefs.setString('isLogin', "loggedIn");
    await _prefs.setInt('id', userObj['id'] ?? -1);
    await _prefs.setString('name', userObj['name'] ?? "");
    await _prefs.setString('email', userObj['email'] ?? "");
    await _prefs.setString('password', password.value.toString() ?? "");
    await _prefs.setString('phone', userObj['phone'] ?? "");
    await _prefs.setString('profile_img', userObj['profile_img'] ?? "");
    await _prefs.setBool(
      'two_factor_enabled',
      userObj['two_factor_enabled'] ?? false,
    );
  }
}
