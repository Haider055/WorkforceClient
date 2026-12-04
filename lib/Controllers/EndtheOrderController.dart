import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/Strings.dart';

class EndtheOrderController extends GetxController {
  final searchController = TextEditingController().obs;
  RxString selectedReason = "".obs;
  final RxList<String> reasons = <String>[].obs;
  RxInt jobId = 0.obs;
  final data = Get.arguments;

  static const int otherReasonMaxLength = 500;
  final otherReasonController = TextEditingController();
  RxString otherReasonError = "".obs;

  /// "Other" is always the last option in [reasons].
  bool get isOtherSelected =>
      reasons.isNotEmpty && selectedReason.value == reasons.last;

  /// The reason to send: the typed text for "Other", the option otherwise.
  /// Returns null (and shows an error) when "Other" is picked but empty.
  String? reasonToSubmit(BuildContext context) {
    if (selectedReason.value.isEmpty) return null;
    if (!isOtherSelected) return selectedReason.value;
    final text = otherReasonController.text.trim();
    if (text.isEmpty) {
      otherReasonError.value = Strings.otherReasonRequired(context);
      return null;
    }
    return text;
  }

  @override
  void onInit() {
    super.onInit();
    jobId.value = data['jobId'];
    reasons.add(Strings.endOrderReason1(Get.context!));
    reasons.add(Strings.endOrderReason2(Get.context!));
    reasons.add(Strings.endOrderReason3(Get.context!));
    reasons.add(Strings.endOrderReason4(Get.context!));
    reasons.add(Strings.endOrderReason5(Get.context!));
    reasons.add(Strings.endOrderReason6(Get.context!));
  }

  @override
  void onClose() {
    otherReasonController.dispose();
    super.onClose();
  }

  Future<bool> pleaseCancelTheOrder(
      int jobId, String reason, BuildContext context) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/jobs/cancel'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode({'job_posting_id': jobId, 'reason': reason}),
          )
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['success']) {
          Fluttertoast.showToast(msg: Strings.jobHasRemoved(context));
          return true;
        } else {
          if (jsonData['message'] != null) {
            Fluttertoast.showToast(msg: jsonData['message']);
            return false;
          } else {
            Fluttertoast.showToast(
                msg: Strings.somethingWentWrongRemovingJob(context));
            return false;
          }
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return false;
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return false;
      } else {
        Fluttertoast.showToast(
            msg: Strings.somethingWentWrongRemovingJob(context));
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
}
