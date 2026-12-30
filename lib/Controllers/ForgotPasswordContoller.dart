import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';

class ForgotPasswordContoller extends GetxController {
  final emailTextField = TextEditingController().obs;
  RxString emailAddressErrorText = "".obs;

  // Set when send-otp is rate limited; drives the countdown in the dialog.
  DateTime? _resendAvailableAt;
  Timer? _resendTimer;
  final RxInt _resendSecondsLeft = 0.obs;

  String _formatCountdown(int totalSeconds) {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '${h.toString().padLeft(2, '0')}:$mm:$ss' : '$mm:$ss';
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    final target = _resendAvailableAt;
    if (target == null) {
      _resendSecondsLeft.value = 0;
      return;
    }
    int remaining() {
      final diff = target.difference(DateTime.now()).inSeconds;
      return diff > 0 ? diff : 0;
    }

    _resendSecondsLeft.value = remaining();
    if (_resendSecondsLeft.value == 0) return;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _resendSecondsLeft.value = remaining();
      if (_resendSecondsLeft.value == 0) timer.cancel();
    });
  }

  void _stopResendCountdown() {
    _resendTimer?.cancel();
    _resendTimer = null;
    _resendAvailableAt = null;
    _resendSecondsLeft.value = 0;
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    emailTextField.value.text = "";
  }

  Future<String> pleaseSendOTP(String email) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/send-otp'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{
              'email': email,
            }),
          )
          .timeout(const Duration(seconds: 5));

      print(response.body);
      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        String msg = jsonData['message'];
        Map<String, dynamic> responseData = jsonData['data'];
        if (responseData.containsKey('resend_available_at')) {
          Constants.resendAvailableAt = responseData['resend_available_at'];
        } else {
          Constants.resendAvailableAt = '';
        }
        Fluttertoast.showToast(msg: msg);
        return "success";
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return '';
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return '';
      } else {
        String msg = jsonData['message'];
        final errors = jsonData['errors'];
        _resendAvailableAt = errors is Map
            ? DateTime.tryParse('${errors['resend_available_at'] ?? ''}')
                ?.toLocal()
            : null;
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

  void pleaseShowDialog(String msg) {
    _startResendCountdown();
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
                  msg,
                  textAlign: TextAlign.center,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Get.context!.appColors.blackColor.withOpacity(0.7),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Poppins',
                    height: 1.5,
                  ),
                ),
                Obx(() => _resendSecondsLeft.value > 0
                    ? Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          _formatCountdown(_resendSecondsLeft.value),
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
    ).then((_) => _stopResendCountdown());
  }
}
