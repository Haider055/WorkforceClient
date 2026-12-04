import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_flutter_reverb/simple_flutter_reverb.dart';
import 'package:simple_flutter_reverb/simple_flutter_reverb_options.dart';
import 'package:workforceclientapp/Controllers/AllChatsContoller.dart';
import 'package:workforceclientapp/Controllers/LoginContoller.dart';
import 'package:workforceclientapp/Controllers/NotificationScreenContoller.dart';
import 'package:workforceclientapp/Models/CheckBoxQuestion.dart';
import 'package:workforceclientapp/Models/Message.dart';
import 'package:workforceclientapp/Models/QuestionOption.dart';
import 'package:workforceclientapp/Models/RadioQuestion.dart';
import 'package:workforceclientapp/Models/Services.dart';
import 'package:workforceclientapp/Models/TextQuestion.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/NewMessageController.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/screens/Chat/ConversationScreen.dart';

class SelectServiceController extends GetxController
    with WidgetsBindingObserver {
  final searchController = TextEditingController().obs;
  RxList<Services> filteredOptions = <Services>[].obs;
  RxInt textFieldBorderColor = MyColors.lightGrayColor.obs;
  RxList<Services> allOptions = <Services>[].obs;
  RxList<Services> allListOptions = <Services>[].obs;
  RxBool isLoading = true.obs;
  late SharedPreferences _prefs;
  RxString isLoggedIn = "".obs;
  RxInt unreadMessagesCount = 0.obs;
  SimpleFlutterReverb? reverb;
  final data = Get.arguments;
  String toWhere = "";
  late int searchMillis;
  RxString searchInput = "".obs;
  int selectedServiceId = -1;
  String selectedServiceName = "";
  final RxInt currentIndex = 0.obs;
  int chatLinstenerRetryCount = 0;
  RxBool isEnabled = true.obs;
  int _currentClientId = -1;
  RxBool searching = false.obs;
  Timer? searchDebounce;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    init();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      _prefs = await SharedPreferences.getInstance();
      isLoggedIn.value = _prefs.getString("isLogin") ?? "loggedOut";
      print(isLoggedIn.value);
      isEnabled.value = true;
      if (isLoggedIn.value != "loggedOut") {
        // The raw WebSocket has no reliable "still alive?" check, and
        // mobile networks/OSes routinely kill it while backgrounded, so
        // always tear down and reconnect fresh instead of trusting it.
        // Reverb doesn't replay events sent while disconnected, so also
        // re-sync unread count / chat list via REST to catch anything
        // missed while backgrounded.
        _reconnectAndResync();
      }
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // _reverbWatchdogTimer?.cancel();

      // try {
      //   reverb?.close();
      // } catch (e) {
      //   throw Exception(e);
      // }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _reverbWatchdogTimer?.cancel();
    try {
      reverb?.close();
    } catch (e) {
      throw Exception(e);
    }
    super.dispose();
  }

  void refreshData() async {
    try {
      // print("called refresh");
      _prefs = await SharedPreferences.getInstance();
      isLoading.value = true;
      isEnabled.value = true;
      Constants.selectedImages.clear();
      await getAllOptionsOfServices();
      isLoggedIn.value = _prefs.getString("isLogin") ?? "loggedOut";
      print(isLoggedIn.value);
      if (isLoggedIn.value != "loggedOut") {
        if (_reverbWatchdogTimer != null) {
          _reverbWatchdogTimer?.cancel();
        }
        startChatListener();
      }

      isLoading.value = false;
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      throw Exception(e);
    }
  }

  void init() async {
    isEnabled.value = true;
    Constants.fromWhere = '';
    if (Constants.checkProfile) {
      Constants.checkProfile = false;
      await getProfileInfo();
    }
    await getAllOptionsOfServices();
    await getNotificationsCount();
    manageIfFcmTokenNotSaved();
    await checkIsLoggedIn();

    if (data != null) {
      toWhere = data['toWhere'] ?? "";
      if (toWhere == "PostedJobs") {
        Get.find<SelectServiceController>().currentIndex.value = 1;
      }
    }
    ever<int>(Constants.unReadcount, (value) {
      print("New unread added: $value");
      if (isLoggedIn != "loggedOut") {
        unreadMessagesCount.value = value;
        // playSound();
      }
      updateUnredMessagesCount(value);
    });
  }

  // final player = AudioPlayer();
  // Future<void> playSound() async {
  //   await player.play(AssetSource('mp3/comingmessagetune.mp3'));
  // }

  Future<String?> getDeviceId() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // Android ID (may not be stable)
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor;
    }
    return null;
  }

  Future<void> getUnredMessagesCount() async {
    try {
      unreadMessagesCount.value = await pleaseGetUnreadMessageCount();
      Constants.unReadcount = unreadMessagesCount;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> checkIsLoggedIn() async {
    _prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = _prefs.getString("isLogin") ?? "loggedOut";
    print(isLoggedIn.value);
    if (isLoggedIn.value != "loggedOut") {
      AllChatsContoller controller = Get.put(AllChatsContoller());
      controller.dispose();
      startChatListener();
      await getUnredMessagesCount();
      manageIfComesFromNotificationClick();
    }
    isLoading.value = false;

    // manageIfComesFromNotificationClick();
  }

  Future<void> manageIfComesFromNotificationClick() async {
    try {
      if (isLoggedIn.value != "loggedOut") {
        RemoteMessage? initialMessage =
            await FirebaseMessaging.instance.getInitialMessage();
        if (initialMessage != null) {
          _handleNotificationTap(initialMessage.data);
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  void _handleNotificationTap(Map<String, dynamic> data) {
    final String? type = data['type'];
    print(type);
    print(data.toString());
    if (type == "View Job Details" ||
        type == "View Job Posting" ||
        type == "View Request Details" ||
        type == "Jobdetails anzeigen" ||
        type == "Anfragedetails anzeigen" ||
        type == "job_posted" ||
        type == 'job_completed' ||
        type == 'job_posting_in_progress') {
      int jobPostingId = data['job_posting_id'] == null
          ? -1
          : int.parse(data['job_posting_id']);
      Get.toNamed(AppLinks.orders_details_screen,
          arguments: {'jobId': jobPostingId});
    } else if (type == "View Job Application" ||
        type == "Bewerbung anzeigen" ||
        type == "anfrage_genehmigt" ||
        type == "job_application_received" ||
        type == "request_declined" ||
        type == "request_approved") {
      int jobPostingId = data['job_posting_id'] == null
          ? -1
          : int.parse(data['job_posting_id']);
      Get.toNamed(AppLinks.orders_details_screen,
          arguments: {'jobId': jobPostingId, 'section': "tradesmen"});
    } else if (type == "message_received") {
      Constants.fromNotifications.value = true;
      int chatId = data['chat_id'] == null ? -1 : int.parse(data['chat_id']);
      Get.to(
        const ConversationScreen(),
        arguments: {
          'chat': null,
          'chatId': chatId,
          'fromWhere': 'notification'
        },
        transition: Transition.rightToLeft, // Left-to-right animation
        duration:
            const Duration(milliseconds: 500), // Optional: animation duration
      );
    }
    print(type);
  }

  Future<void> manageIfFcmTokenNotSaved() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      String token = _prefs.getString('fcm_token') ?? "";
      String isLogin = _prefs.getString('isLogin') ?? "";
      if (isLogin == "loggedIn" && token.isEmpty) {
        LoginContoller loginContoller = Get.put(LoginContoller());
        loginContoller.fCMSaveToken();
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> getAllOptionsOfServices() async {
    if (Constants.servicesList.isEmpty) {
      print("services fetched");
      allListOptions.value = await pleaseGetAllServices();
      Constants.servicesList.assignAll(allListOptions);
    } else {
      print("services not fetched");
      allListOptions.clear();
      allListOptions.assignAll(Constants.servicesList);
    }
  }

  Future<void> getNotificationsCount() async {
    Get.put(NotificationScreenContoller());
    // _reverbWatchdogTimer?.cancel();

    // try {
    //   reverb?.close();
    // } catch (e) {
    //   throw Exception(e);
    // }
  }

  Future<List<Services>> pleaseGetServices(String query) async {
    List<Services> list = [];

    try {
      final response = await http
          .get(Uri.parse('${Constants.baseUrl}/services?search=$query'),
              headers: await Commons.manageRequestHeader())
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];
            if (dataObj.keys.contains('services')) {
              // List<dynamic> servicesList = jsonData['services'];
              Iterable l = dataObj['services'];
              list = List<Services>.from(
                  l.map((model) => Services.fromJson(model)));
            }
          }

          return list;
        } else {
          // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
          return list;
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return list;
      } else {
        // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return list;
      }
    } on TimeoutException {
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return list;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Services>> pleaseGetAllServices() async {
    List<Services> list = [];

    try {
      final response = await http
          .get(Uri.parse('${Constants.baseUrl}/services'),
              headers: await Commons.manageRequestHeader())
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);
      //print(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];
            if (dataObj.keys.contains('services')) {
              Iterable l = dataObj['services'];
              list = List<Services>.from(
                  l.map((model) => Services.fromJson(model)));
            }
          }

          return list;
        } else {
          // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));

          return list;
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return list;
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return list;
      }
    } on TimeoutException {
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return list;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Services>> searchServices() async {
    if (searchInput.value.isEmpty) {
      return [];
    }
    List<Services> list = [];

    try {
      final response = await http
          .get(
              Uri.parse(
                  '${Constants.baseUrl}/services?search=${searchInput.value}'),
              headers: await Commons.manageRequestHeader())
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);
      print(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];
            if (dataObj.keys.contains('services')) {
              Iterable l = dataObj['services'];
              list = List<Services>.from(
                  l.map((model) => Services.fromJson(model)));
            }
          }

          return list;
        } else {
          // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));

          return list;
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return list;
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return list;
      }
    } on TimeoutException {
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return list;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> pleaseGetAllServiceQuestions(int id, String name) async {
    List<RadioQuestion> radioQuestionsList = [];
    List<TextQuestion> textQuestionsList = [];
    List<CheckBoxQuestion> checkboxQuestionsList = [];
    List<QuestionOption> questionOptions = [];
    List<Map<String, dynamic>> qList = [];
    try {
      isEnabled.value = false;
      final response = await http
          .get(Uri.parse('${Constants.baseUrl}/services/$id/questions'),
              headers: await Commons.manageRequestHeader())
          .timeout(const Duration(seconds: 7));

      print(response.body.toString());

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        Constants.selectedServiceId = id;
        Constants.selectedServiceName = name;

        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];
            if (dataObj.keys.contains('questions')) {
              Map<String, dynamic> questionsObj = dataObj['questions'];
              if (questionsObj.keys.contains('questions')) {
                List<dynamic> questionsArray = questionsObj['questions'];
                if (questionsArray.isNotEmpty) {
                  for (var question in questionsArray) {
                    if (question['type'] == "radio") {
                      List<QuestionOption> questionOptions = [];
                      List<dynamic> options = question['options'];
                      if (options.isNotEmpty) {
                        for (var option in options) {
                          questionOptions.add(QuestionOption.fromJson(option));
                        }
                      }
                      radioQuestionsList.add(
                          RadioQuestion.fromJson(question, questionOptions));
                      qList.add({
                        "radio":
                            RadioQuestion.fromJson(question, questionOptions)
                      });
                    } else if (question['type'] == "checkbox") {
                      List<QuestionOption> questionOptions = [];
                      List<dynamic> options = question['options'];
                      if (options.isNotEmpty) {
                        for (var option in options) {
                          questionOptions.add(QuestionOption.fromJson(option));
                        }
                      }
                      checkboxQuestionsList.add(
                          CheckBoxQuestion.fromJson(question, questionOptions));
                      qList.add({
                        "checkbox":
                            CheckBoxQuestion.fromJson(question, questionOptions)
                      });
                    } else if (question['type'] == "text") {
                      textQuestionsList.add(TextQuestion.fromJson(question));
                      qList.add({"text": TextQuestion.fromJson(question)});
                    }
                  }
                }
              }
            }
          }
          Constants.questionsList = qList;
          Constants.radioAddedSubQues = {};
          Constants.checkBoxAddedSubQues = {};

          if (qList.isNotEmpty) {
            isEnabled.value = false;
            Constants.jobPostingSteps = qList.length + 4;
            Constants.currentJobPostingStep.value = 1;
            Constants.jobTitle = "";
            Constants.jobDescription = "";
            Constants.jobPostingCity = "";
            Constants.jobPostingCountry = "";
            Constants.jobPostingPostcode = "";
            Constants.jobPostingState = "";
            Constants.jobPostingLat = "";
            Constants.jobPostingLng = "";
            Constants.jobPostingAddress = "";
            searchController.value.text = "";
            Constants.selectedImages.clear();
            Commons.hideProgressDialog();
            Get.toNamed(AppLinks.job_title_screen);
            isEnabled.value = true;
            return "";
          } else {
            isEnabled.value = false;
            Constants.jobPostingSteps = 4;
            Constants.currentJobPostingStep.value = 1;
            Constants.selectedImages.clear();
            Commons.hideProgressDialog();
            Get.toNamed(AppLinks.job_title_screen);
            isEnabled.value = true;
            return "error";
          }
        } else {
          isEnabled.value = true;
          String msg = jsonData['message'];
          Fluttertoast.showToast(msg: msg);
          return "error";
        }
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
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        isEnabled.value = true;
        String msg = jsonData['message'];
        Fluttertoast.showToast(msg: msg);
        return "error";
      }
    } on TimeoutException {
      isEnabled.value = true;
      Commons.hideProgressDialog();
      Commons.hideProgressDialog();
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return "error";
    } catch (e) {
      Commons.hideProgressDialog();
      isEnabled.value = true;
      throw Exception(e);
    }
  }

  Future<void> updateUnredMessagesCount(int count) async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _prefs.setString("unreadCount", count.toString());
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<int> pleaseGetUnreadMessageCount() async {
    int count = 0;

    try {
      final response = await http
          .get(Uri.parse('${Constants.baseUrl}/chats/unread-count'),
              headers: await Commons.manageRequestHeader())
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);
      //print(response.body);

      if (response.statusCode == 200) {
        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> dataObj = jsonData['data'];
            if (dataObj.keys.contains('unread_count')) {
              count = dataObj['unread_count'];
            }
          }

          return count;
        } else {
          // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
          return count;
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
        return 0;
      } else {
        // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return count;
      }
    } on TimeoutException {
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return count;
    } catch (e) {
      throw Exception(e);
    }
  }

  void filterSearchResults(String query) {
    if (query.isNotEmpty) {
      textFieldBorderColor.value = MyColors.lightGrayColor;
      filteredOptions.value = allListOptions
          .where(
              (item) => item.name!.toLowerCase().contains(query.toLowerCase()))
          .toList();
      allOptions = filteredOptions;
    } else {
      searchController.value.text = "";
      filteredOptions.value = allListOptions.toList();
      // filteredOptions.clear();
      allOptions = filteredOptions;
    }
  }

  Future<List<Services>> getListAsFutureList(List<Services> list) async {
    Iterable l = list;
    return list;
  }

  Timer? _reverbWatchdogTimer;
  DateTime? _lastMessageReceivedAt;
  static const int _watchdogIntervalSeconds = 30;
  static const int _staleConnectionThresholdSeconds = 240;

  // SimpleFlutterReverb.close() only closes the socket sink — it never
  // cancels the stream subscription set up inside the previous listen()
  // call, so a stale connection can keep delivering events after we've
  // already moved on to a new one. Tag every connection with a generation
  // id and drop events from any listener that isn't the current one, so a
  // single broadcast message can't be processed twice.
  int _reverbGeneration = 0;

  void startChatListener() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      int clientId = _prefs.getInt('id')!;
      _currentClientId = clientId;
      print("started Listening");

      // Always start from a clean socket — the old one may be stale
      // (backgrounded app, dead NAT mapping, etc.) with no way to probe it.
      _reverbWatchdogTimer?.cancel();
      try {
        reverb?.close();
      } catch (e) {
        throw Exception(e);
      }

      final int myGeneration = ++_reverbGeneration;

      final token = await Commons.getUserToken();
      final options = SimpleFlutterReverbOptions(
        scheme: "wss",
        host: "staging.auftragnow.de", //auftragnow.com
        port: "443",
        appKey: "4ff6d12d375da4d98e3b", //Constants.pusherAPIkey,
        authUrl:
            "https://staging.auftragnow.de/api/broadcasting/auth", //"${Constants.baseUrl}/broadcasting/auth",
        authToken: token,
        privatePrefix: "private-",
        usePrefix: true,
      );

      reverb = SimpleFlutterReverb(options: options);
      _lastMessageReceivedAt = DateTime.now();

      reverb!.listen(
        (message) {
          if (myGeneration != _reverbGeneration) {
            // A newer connection has since been started; this listener
            // belongs to a stale socket that hasn't fully closed yet.
            return;
          }
          _lastMessageReceivedAt = DateTime.now();
          try {
            if (message != null && message.event == "message.sent") {
              final newMessage = Message.fromJson(message.data['message']);
              if (isLoggedIn.value != "loggedOut") {
                Get.put(NewMessageController()).addMessage(newMessage);
              }
              if (newMessage.senderId != _currentClientId &&
                  !Constants.inConversationScreen.value) {
                // Always re-fetch the authoritative count from the server
                // instead of incrementing locally. A local `++` can race
                // with the REST resync that also runs on reconnect
                // (_reconnectAndResync), double-counting a message that
                // arrives right as the app comes back to foreground.
                getUnredMessagesCount();
              }
            }
          } catch (e) {
            print("Error handling reverb event: $e");
          }
          print("Received: ${message?.event}, Data: ${message?.data}");
        },
        'chat.$clientId',
        isPrivate: true,
      );

      print("Reverb connected & subscribed successfully");
      chatLinstenerRetryCount = 0;
      _startWatchdog();
    } catch (e) {
      print('Failed to initialize Reverb: $e');
      _retryConnection();
    }
  }

  void _startWatchdog() {
    _reverbWatchdogTimer?.cancel();
    _reverbWatchdogTimer =
        Timer.periodic(const Duration(seconds: _watchdogIntervalSeconds), (_) {
      if (_lastMessageReceivedAt == null) return;
      final secondsSinceLastMessage =
          DateTime.now().difference(_lastMessageReceivedAt!).inSeconds;

      if (secondsSinceLastMessage > _staleConnectionThresholdSeconds) {
        print("No activity for ${secondsSinceLastMessage}s — reconnecting.");
        _reverbWatchdogTimer?.cancel();
        _reconnectAndResync();
      }
    });
  }

  void _retryConnection() {
    chatLinstenerRetryCount++;
    final delaySeconds = (chatLinstenerRetryCount * 2).clamp(2, 30);
    Future.delayed(Duration(seconds: delaySeconds), () {
      startChatListener();
    });
  }

  Future<void> _reconnectAndResync() async {
    startChatListener();

    if (Get.isRegistered<AllChatsContoller>()) {
      Get.find<AllChatsContoller>().refreshData();
    }
    getUnredMessagesCount();
  }

  void stopChatListener() {
    _reverbWatchdogTimer?.cancel();
    try {
      reverb?.close();
    } catch (_) {}
  }

  Future<void> getProfileInfo() async {
    _prefs = await SharedPreferences.getInstance();
    if (isLoggedIn.value == "loggedOut") {
      return;
    }
    try {
      final response = await http
          .get(Uri.parse('${Constants.baseUrl}/me'),
              headers: await Commons.manageRequestHeader())
          .timeout(const Duration(seconds: 5));

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['success']) {
          if (jsonData.keys.contains('data')) {
            Map<String, dynamic> userObj = jsonData['data'];
            await _prefs.setInt('id', userObj['id'] ?? -1);
            await _prefs.setString('name', userObj['name'] ?? "");
            await _prefs.setString('email', userObj['email'] ?? "");
            await _prefs.setString('phone', userObj['phone'] ?? "");
            await _prefs.setString('profile_img', userObj['profile_img'] ?? "");
            await _prefs.setBool(
              'two_factor_enabled',
              userObj['two_factor_enabled'] ?? false,
            );
            try {
              if (userObj.containsKey('invitation_request_quota')) {
                if (userObj['invitation_request_quota'] != null) {
                  if (userObj['invitation_request_quota']
                          ['remaining_requests'] !=
                      null) {
                    await _prefs.setInt(
                      'remaining_requests',
                      userObj['invitation_request_quota']['remaining_requests'],
                    );
                  }
                }
              }
            } catch (e) {
              throw Exception(e);
            }
            String serverLanguage = userObj['language'];
            String lang = await Commons.getPrefLanguageValue();
            if (serverLanguage != lang) {
              await pleaseUpdateLanguage();
              await _prefs.setString("language", serverLanguage);
              Get.updateLocale(Locale(serverLanguage));
              Constants.selectedLang = serverLanguage;
            }
          }
        } else {
          // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        }
      } else if (response.statusCode == 403) {
        Fluttertoast.showToast(
            msg: Strings.accountBlockedMessage(Get.context!));
        Commons.logoutUser(true);
      } else {
        // //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      }
    } on TimeoutException {
      //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<bool> pleaseUpdateLanguage() async {
    try {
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
      } else if (response.statusCode == 429) {
        Commons.hideProgressDialog();
        int seconds = Commons.retryAfterSeconds(response.headers);
        Commons.showTooManyAttemptsDialog(seconds);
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
}
