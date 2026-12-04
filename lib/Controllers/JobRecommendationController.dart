import 'dart:async';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Models/Pagination.dart';
import 'package:workforceclientapp/Models/RecommendedTradesman.dart';
import 'package:workforceclientapp/Models/Tradesmen.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/Strings.dart';

class JobRecommendationController extends GetxController {
  RxString bubbleInfoText = "".obs;
  RxList<Tradesmen> tradesmenList = <Tradesmen>[].obs;
  Pagination? pagination;
  RxInt currentIndex = 0.obs;
  RxInt jobId = 0.obs;
  final data = Get.arguments;
  RxBool isLoading = true.obs;
  RxString fromWhere = "".obs;
  RxInt remainingRequests = 0.obs;
  RxBool isLoadingMore = false.obs;
  int jobIndex = 0;
  late SharedPreferences _prefs;

  @override
  void onInit() async {
    super.onInit();
    jobId.value = data['jobId'];
    fromWhere.value = data['fromWhere'];
    if (data.containsKey('index')) {
      jobIndex = data['index'];
    }
    getRemainingRequests();
    await loadTradesmen(jobId.value, 1);
  }

  Future<void> loadTradesmen(int id, int page) async {
    try {
      if (page == 1) {
        isLoading.value = true;
      }
      isLoadingMore.value = true;
      final result = await pleaseGetRecommendedTradesmen(id, page);
      if (result == null) {
        return;
      }
      print(result.tradesmenList.length);
      if (page == 1) {
        tradesmenList.value = result.tradesmenList;
      } else {
        tradesmenList.addAll(result.tradesmenList);
      }
      pagination = result.pagination;
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  Future<RecommendedTradesman?> pleaseGetRecommendedTradesmen(
      int id, int page) async {
    try {
      final response = await http
          .get(
            Uri.parse(
                '${Constants.baseUrl}/tradeperson/recommended?job_posting_id=$id&page=$page'),
            headers: await Commons.manageRequestHeader(),
          )
          .timeout(const Duration(seconds: 5));
      //print(response.body);

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200 && jsonData['success'] == true) {
        List<Tradesmen> list = [];
        if (jsonData.containsKey('data')) {
          list = List<Tradesmen>.from(
            (jsonData['data'] as List)
                .map((model) => Tradesmen.fromJson(model)),
          );
        }

        Pagination? pagination;
        if (jsonData.containsKey('pagination')) {
          pagination = Pagination.fromJson(jsonData['pagination']);
        }

        return RecommendedTradesman(
            tradesmenList: list, pagination: pagination);
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return RecommendedTradesman(tradesmenList: [], pagination: null);
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
        return null;
      } else {
        //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return RecommendedTradesman(tradesmenList: [], pagination: null);
      }
    } on TimeoutException {
      Commons.hideProgressDialog();
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return RecommendedTradesman(tradesmenList: [], pagination: null);
    } catch (e) {
      Commons.hideProgressDialog();
      throw Exception(e);
    }
  }

  Future<void> loadMore() async {
    if (pagination == null) return;
    if (!pagination!.hasMore!) return;
    if (isLoadingMore.value) return;
    await loadTradesmen(jobId.value, pagination!.currentPage! + 1);
  }

  Future<bool> pleaseSendRequestToTradesmen(
      int tradespersonId, int jobId) async {
    try {
      final response = await http
          .post(
            Uri.parse('${Constants.baseUrl}/tradesperson-requests'),
            headers: await Commons.manageRequestHeader(),
            body: jsonEncode(<String, String>{
              'tradeperson_id': tradespersonId.toString(),
              'job_posting_id': jobId.toString(),
              'message': Strings.customRequestMessageText(Get.context!),
            }),
          )
          .timeout(const Duration(seconds: 5));
      Map<String, dynamic> jsonData = json.decode(response.body);
      //print(response.body);
      String msg = "";
      if (response.statusCode == 200) {
        if (jsonData['success']) {
          if (jsonData.keys.contains('message')) {
            msg = jsonData['message'];
            Fluttertoast.showToast(msg: msg);
          }
          return true;
        } else {
          //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
          return false;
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
        msg = jsonData['message'];
        Fluttertoast.showToast(msg: msg);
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

  void getRemainingRequests() async {
    _prefs = await SharedPreferences.getInstance();
    remainingRequests.value = _prefs.getInt("remaining_requests") ?? 0;
  }

  void setRemainingRequests() async {
    _prefs = await SharedPreferences.getInstance();
    _prefs.setInt("remaining_requests", remainingRequests.value);
  }
}
