import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Controllers/NetworkController.dart';
import 'package:workforceclientapp/Controllers/ProfileController.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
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
        backgroundColor: Get.context!.appColors.colorRed200,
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
                style: TextStyle(
                    fontSize: 15.5.sp,
                    color: Get.context!.appColors.blackColor),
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
                        onPressed: () => Get.back(),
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

  /// Seconds to wait after a 429 response. Uses the `retry-after` header,
  /// falling back to `x-ratelimit-reset` (a unix timestamp in seconds).
  static int retryAfterSeconds(Map<String, String> headers) {
    final retryAfter = int.tryParse(headers['retry-after'] ?? '');
    if (retryAfter != null && retryAfter > 0) return retryAfter;

    final reset = int.tryParse(headers['x-ratelimit-reset'] ?? '');
    if (reset != null) {
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final diff = reset - now;
      if (diff > 0) return diff;
    }
    return 60;
  }

  /// Shown when the API answers 429 (too many requests), with a countdown
  /// of [seconds] until the user can try again.
  static void showTooManyAttemptsDialog(int seconds) {
    Get.dialog(
      _TooManyAttemptsDialog(seconds: seconds),
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.45),
    );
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

  static String formatTime(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';
    try {
      final d = DateTime.parse(dateStr);
      final hour = d.hour > 12 ? d.hour - 12 : (d.hour == 0 ? 12 : d.hour);
      final period = d.hour >= 12 ? 'PM' : 'AM';
      return '${hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')} $period';
    } catch (_) {
      return dateStr;
    }
  }

  static String getCurrentDateTime() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} '
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
  }
}

class _TooManyAttemptsDialog extends StatefulWidget {
  final int seconds;

  const _TooManyAttemptsDialog({required this.seconds});

  @override
  State<_TooManyAttemptsDialog> createState() => _TooManyAttemptsDialogState();
}

class _TooManyAttemptsDialogState extends State<_TooManyAttemptsDialog> {
  late final DateTime _endsAt;
  late int _remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _endsAt = DateTime.now().add(Duration(seconds: widget.seconds));
    _remaining = widget.seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  // Counts against a fixed end time, so the countdown stays right even if
  // timer ticks are delayed (e.g. app in background).
  void _tick() {
    final left = _endsAt.difference(DateTime.now()).inSeconds;
    setState(() => _remaining = left > 0 ? left : 0);
    if (_remaining == 0) _timer?.cancel();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formatted {
    final m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final done = _remaining == 0;
    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Get.context!.appColors.whiteColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(MyColors.themeRedColor)
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    done ? Icons.lock_open_rounded : Icons.timer_outlined,
                    color: const Color(MyColors.themeRedColor),
                    size: 36,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  Strings.tooManyAttemptsText(context),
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
                  done
                      ? Strings.youCanTryAgainNowText(context)
                      : Strings.tooManyAttemptsDescriptionText(context),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Get.context!.appColors.blackColor
                        .withValues(alpha: 0.7),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Poppins',
                    height: 1.5,
                  ),
                ),
                if (!done) ...[
                  const SizedBox(height: 16),
                  Text(
                    _formatted,
                    style: const TextStyle(
                      color: Color(MyColors.themeRedColor),
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                if (done) ...[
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
                        Strings.okText(context),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
