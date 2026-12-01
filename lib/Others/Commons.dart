import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Controllers/NetworkController.dart';
import 'package:workforceclientapp/Controllers/ProfileController.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/CupertinoProgressDialog.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/StepsProgressDialog.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/screens/ClientJobPosting/JobDraft.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthOutlineButton.dart';

class Commons {
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  static Future<String> getPrefLanguageValue() async {
    late SharedPreferences prefs;
    String value = "";
    prefs = await SharedPreferences.getInstance();
    value = prefs.getString("language")!;

    return value;
  }

  static Future<String> getUserToken() async {
    late SharedPreferences prefs;
    String value = "";
    prefs = await SharedPreferences.getInstance();
    value = prefs.getString("token") ?? "";

    return value;
  }

  static Future<Map<String, String>> manageRequestHeader() async {
    String lang = await getPrefLanguageValue();
    String token = await getUserToken();
    Map<String, String> request = <String, String>{
      'Authorization': 'Bearer $token',
      'Accept-Language': lang,
      'Content-Type': 'application/json',
    };

    return request;
  }

  static void showProgressDialog(BuildContext context) {
    if (Get.find<NetworkController>().isOnline.value) {
      Get.dialog(
        WillPopScope(
          onWillPop: () async => false,
          child: const CupertinoProgressDialog(msg: 'Please Wait'),
        ),
        barrierDismissible: false,
      );
    }
  }

  static OverlayEntry? _stepsLoader;

  /// Full-screen loader that stays above every route, so screens can be
  /// pushed underneath it. Unlike the dialog loaders, hideProgressDialog
  /// does not close it: call hideLoadingStepsProgress.
  static void showLoadingStepsProgress() {
    if (_stepsLoader != null) return;
    final overlay = Get.key.currentState?.overlay;
    if (overlay == null) return;
    _stepsLoader = OverlayEntry(builder: (_) => const StepsProgressDialog());
    overlay.insert(_stepsLoader!);
  }

  static void hideLoadingStepsProgress() {
    _stepsLoader?.remove();
    _stepsLoader = null;
  }

  static void hideProgressDialog() {
    if (Get.isDialogOpen!) {
      Get.back();
    }
  }

  static void showExitJobPostingDialog(BuildContext context) {
    showDialog(
      context: context,
      // Plain Dialog, not AlertDialog: AlertDialog's IntrinsicWidth can't
      // measure the buttons' AutoSizeText (LayoutBuilder), which broke the
      // dialog and made the screen look frozen.
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        backgroundColor: const Color(MyColors.colorRed200),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Strings.discardChangesText(context),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Text(
                Strings.areYouSureToEndJobPostingProcess(context),
                style: TextStyle(fontSize: 15.5.sp, color: Colors.black),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0.w, right: 8.0.w),
                      child: FullWidthOutlineButton(
                        text: Strings.noText(context),
                        fontsize: 15.0,
                        color: MyColors.themeRedColor,
                        onPressed: () => Get.back(), // close dialog only
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0.w, right: 8.0.w),
                      child: FullWidthButtonPrimary(
                        text: Strings.yesText(context),
                        fontsize: 15.0,
                        color: MyColors.themeRedColor,
                        onPressed: () {
                          Get.back();
                          Constants.selectedImages.clear();
                          JobDraftService.clear();
                          Get.offAllNamed(AppLinks.select_service_screen);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void logoutUser(bool suspended) async {
    if (suspended) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isSuspended', true);
      await JobDraftService.clear();
      Get.offAllNamed(AppLinks.account_suspended_screen);
      return;
    }
    Commons.showProgressDialog(Get.context!);
    bool res =
        await Get.find<ProfileController>().pleaseLogoutAccount(Get.context!);
    if (res) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('isLogin', "loggedOut");
      await prefs.remove('token');
      await JobDraftService.clear();
      Constants.unReadcount.value = 0;
      Constants.unreadNotificationsCount.value = 0;
      Get.closeAllSnackbars();
      Get.offAllNamed(AppLinks.select_service_screen);
    }
  }

  static String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';
    try {
      final d = DateTime.parse(dateStr);
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ];
      return '${d.day} ${months[d.month - 1]}, ${d.year}';
    } catch (_) {
      return dateStr;
    }
  }
}
