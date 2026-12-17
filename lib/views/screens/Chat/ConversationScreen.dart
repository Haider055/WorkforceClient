import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workforceclientapp/Controllers/AllChatsContoller.dart';
import 'package:workforceclientapp/Controllers/ConversationContoller.dart';
import 'package:workforceclientapp/Controllers/PostedOrderDetailsController.dart';
import 'package:workforceclientapp/Models/Chat.dart';
import 'package:workforceclientapp/Models/ChatObj.dart';
import 'package:workforceclientapp/Models/JobContact.dart';
import 'package:workforceclientapp/Models/Message.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/NewMessageController.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/screens/Chat/ChatLoadingSkeleton.dart';
import 'package:workforceclientapp/views/widgets/DialogButton.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthElevatedButton.dart';
import 'package:workforceclientapp/views/widgets/FullWidthOutlineButton.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class ConversationScreen extends StatefulWidget {
  const ConversationScreen({super.key});

  @override
  State<ConversationScreen> createState() => _TradesmenChatScreenState();
}

class _TradesmenChatScreenState extends State<ConversationScreen>
    with WidgetsBindingObserver {
  late int jobId, requestId;
  RxString status = ''.obs;
  RxString jobStatus = ''.obs;
  String option = Strings.startContractNowText(Get.context!);
  final data = Get.arguments;
  RxBool isLoading = true.obs;
  String backResults = "update";
  String fromWhere = "";
  int index = 0;
  bool hiredTradesman = false;
  static const _channel = MethodChannel('app/lifecycle');
  // Plain instance (not Get.put) so the OrdersDetailsScreen binding creates
  // its own controller with fresh arguments when navigating with toNamed.
  final PostedOrderDetailsController postedOrderDetailsController =
      PostedOrderDetailsController();
  ConversationContoller conversationContoller = Get.put(
    ConversationContoller(),
  );
  RxList<Message> messagesList = <Message>[].obs;
  ChatObj? chatObj;
  RxBool isLoadMoreEnable = false.obs;
  late int clientId, chatId;
  late SharedPreferences _prefs;
  final ScrollController _scrollController = ScrollController();
  Chat? chat;
  JobContact? jobContact;
  bool shouldShowDateSeparator(int index) {
    if (index >= messagesList.length) return false;

    final current = messagesList[index].createdAt;
    if (current == null) return false;

    final currentDay = _dateOnly(current);

    if (index == messagesList.length - 1) return true;

    final next = messagesList[index + 1].createdAt;
    if (next == null) return false;

    return _dateOnly(next) != currentDay;
  }

  String dateLabelFor(int index) {
    final dt = messagesList[index].createdAt;
    if (dt == null) return '';

    final day = _dateOnly(dt);
    final today = _dateOnly(DateTime.now());
    final yesterday = today.subtract(const Duration(days: 1));

    if (day == today) return Strings.today(Get.context!);
    if (day == yesterday) return Strings.yesterday(Get.context!);

    return DateFormat('d MMMM yyyy', Get.locale?.toString()).format(dt);
  }

  DateTime _dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Constants.inConversationScreen.value = true;
    if (data == null) {
      return;
    }
    fromWhere = data['fromWhere'];
    if (data['index'] != null) {
      index = data['index'];
    }
    if (data['hiredTradesman'] != null) {
      hiredTradesman = data['hiredTradesman'];
    }

    if (data['chat'] != null) {
      chat = data['chat'];
      chatId = chat!.id ?? 0;
      doInitWork();
    } else {
      if (data['chatId'] != null) {
        chatId = data['chatId'];
        doInitWork();
      }
    }
    _listenToiOSTerminate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    conversationContoller.pleaseMarkAllasRead(context, chatId);
    conversationContoller.dispose();
    Constants.inConversationScreen.value = false;
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.detached ||
        state == AppLifecycleState.paused) {
      await conversationContoller.pleaseMarkAllasRead(context, chatId);
    }
  }

  void _listenToiOSTerminate() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onAppTerminate') {
        Constants.inConversationScreen.value = false;
        await conversationContoller.pleaseMarkAllasRead(context, chatId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) async {
        if (didPop) {
          try {
            Constants.inConversationScreen.value = false;
            if (chat != null) {
              print("object1");
              if (Constants.unReadcount.value >= chat!.unreadCount.value) {
                Constants.unReadcount.value -= chat!.unreadCount.value;
              }
              Get.find<AllChatsContoller>()
                  .list
                  .elementAt(index)
                  .unreadCount
                  .value = 0;
            } else {
              print("object2");
              Get.back(result: backResults);
            }
            await conversationContoller.pleaseMarkAllasRead(context, chatId);
          } catch (e) {
            throw Exception(e);
          }
        }
      },
      child: chat == null
          ? Container(
              color: Get.context!.appColors.whiteColor,
              height: MediaQuery.of(context).size.height.h,
              width: MediaQuery.of(context).size.width.w,
              child: const Center(
                child: CircularProgressIndicator(
                  color: Color(MyColors.themeRedColor),
                ),
              ),
            )
          : GestureDetector(
              onTap: () {
                FocusScope.of(Get.context!).unfocus();
              },
              child: Scaffold(
                backgroundColor: Get.context!.appColors.whiteColor,
                resizeToAvoidBottomInset: true,
                appBar: appBarWidget(),
                body: isLoading.value || chat == null
                    ? const ChatLoadingSkeleton() // was CircularProgressIndicator
                    : SafeArea(
                        child: Column(
                          children: [
                            Expanded(
                              flex: 8,
                              child: Obx(() {
                                return ListView.builder(
                                  controller: _scrollController,
                                  reverse: true,
                                  padding: EdgeInsets.only(
                                      left: 10.w, right: 10.w, bottom: 10.h),
                                  itemCount: chatObj!.pagination!.hasMore!
                                      ? messagesList.length + 1
                                      : messagesList.length,
                                  itemBuilder: (context, index) {
                                    if (index == messagesList.length) {
                                      return Obx(() {
                                        return Center(
                                          child: isLoadMoreEnable.value
                                              ? CircularProgressIndicator(
                                                  color: Get.context!.appColors
                                                      .grayColor300,
                                                )
                                              : DialogButton(
                                                  text: Strings.loadMoreText(
                                                      Get.context!),
                                                  color: MyColors.midGrayColor,
                                                  onPressed: () {
                                                    isLoadMoreEnable.value =
                                                        true;
                                                    getLastMessages(chatObj!
                                                        .pagination!
                                                        .nextCursor!);
                                                  },
                                                ),
                                        );
                                      });
                                    }

                                    final message = messagesList[index];
                                    final showSeparator =
                                        shouldShowDateSeparator(
                                            index); // ✅ store result

                                    final messageBubble = Align(
                                      alignment: message.senderId == clientId
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Container(
                                        margin:
                                            EdgeInsets.symmetric(vertical: 4.r),
                                        padding: EdgeInsets.symmetric(
                                            vertical: 10.r, horizontal: 14.r),
                                        constraints: BoxConstraints(
                                          maxWidth: MediaQuery.of(context)
                                                  .size
                                                  .width
                                                  .w *
                                              0.75,
                                        ),
                                        decoration: BoxDecoration(
                                          color: message.senderId == clientId
                                              ? Colors.red[700]
                                              : context
                                                  .appColors.cardGrayColor200,
                                          borderRadius: message.senderId ==
                                                  clientId
                                              ? BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(8.r),
                                                  topRight:
                                                      Radius.circular(8.r),
                                                  topLeft: Radius.circular(8.r),
                                                  bottomRight:
                                                      Radius.circular(0.r))
                                              : BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(0.r),
                                                  topRight:
                                                      Radius.circular(8.r),
                                                  topLeft: Radius.circular(8.r),
                                                  bottomRight:
                                                      Radius.circular(8.r)),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              message.senderId == clientId
                                                  ? CrossAxisAlignment.end
                                                  : CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              message.message ?? "",
                                              style: TextStyle(
                                                  fontSize: 13.8,
                                                  color: message.senderId ==
                                                          clientId
                                                      ? Colors.white
                                                      : Get.context!.appColors
                                                          .blackColor),
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Align(
                                                  alignment:
                                                      Alignment.bottomRight,
                                                  child: Text(
                                                    Commons.formatTime(
                                                        message.createdAtTime ??
                                                            ''),
                                                    style: TextStyle(
                                                        fontSize: 11,
                                                        color: message
                                                                    .senderId ==
                                                                clientId
                                                            ? Colors.white70
                                                            : Get
                                                                .context!
                                                                .appColors
                                                                .blackColor
                                                                .withOpacity(
                                                                    0.55)),
                                                  ),
                                                ),
                                                const SizedBox(width: 2),
                                                message.sent
                                                    ? Icon(
                                                        Icons.done,
                                                        size: 14,
                                                        color: message
                                                                    .senderId ==
                                                                clientId
                                                            ? Colors.white70
                                                            : Get
                                                                .context!
                                                                .appColors
                                                                .blackColor
                                                                .withOpacity(
                                                                    0.55),
                                                      )
                                                    : const SizedBox(width: 7)
                                              ],
                                            ),
                                            message.failed
                                                ? Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      const Icon(
                                                        Icons.error,
                                                        size: 14,
                                                        color: Colors.white70,
                                                      ),
                                                      SizedBox(
                                                        width: 3.w,
                                                      ),
                                                      Text(
                                                        Strings.failedText(
                                                            Get.context!),
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                          color: Colors.white70,
                                                          fontSize: 11.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontFamily: 'Poppins',
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                : const SizedBox(),
                                          ],
                                        ),
                                      ),
                                    );

                                    if (showSeparator) {
                                      return Column(
                                        children: [
                                          _DateSeparator(
                                              label: dateLabelFor(index)),
                                          messageBubble,
                                        ],
                                      );
                                    }

                                    return messageBubble;
                                  },
                                );
                              }),
                            ),
                            chat!.blockedByMe
                                ? Center(
                                    child: Column(
                                      children: [
                                        Text(
                                            Strings.youhaveBlockedTheUser(
                                                context),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Poppins')),
                                        GestureDetector(
                                          onTap: () {
                                            _showUnblockDialog(context, chat!);
                                          },
                                          child: Text(
                                              Strings.tapToUnblock(context),
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'Poppins')),
                                        ),
                                      ],
                                    ),
                                  )
                                : chat!.isBlocked
                                    ? Center(
                                        child: Text(
                                            Strings.youhavebeenblockedby(
                                                context),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                                color: Colors.red,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Poppins')),
                                      )
                                    : (!hiredTradesman &&
                                                jobStatus.value ==
                                                    "in_progress") ||
                                            jobStatus.value == "cancelled" ||
                                            (hiredTradesman &&
                                                jobStatus.value ==
                                                    "completed") ||
                                            (!hiredTradesman &&
                                                jobStatus.value == "completed")
                                        ? const SizedBox()
                                        : Row(
                                            children: [
                                              Expanded(
                                                  flex: 10,
                                                  child: textfieldWidget()),
                                              chat!.canSendMessage
                                                  ? Expanded(
                                                      flex: 2,
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          try {
                                                            if (conversationContoller
                                                                .messageTextField
                                                                .value
                                                                .text
                                                                .trim()
                                                                .isNotEmpty) {
                                                              sendMessage(
                                                                conversationContoller
                                                                    .messageTextField
                                                                    .value
                                                                    .text,
                                                              );
                                                            }
                                                          } catch (e) {
                                                            throw Exception(e);
                                                          }
                                                        },
                                                        child: Center(
                                                          child:
                                                              SvgPicture.asset(
                                                            "lib/assets/icons/sendButton.svg",
                                                            fit: BoxFit.cover,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height /
                                                                10,
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width /
                                                                8,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  : const SizedBox(),
                                            ],
                                          )
                          ],
                        ),
                      ),
              ),
            ),
    );
  }

  void updateJobStatus(String status) async {
    try {
      Commons.showProgressDialog(context);
      int chatId =
          await postedOrderDetailsController.pleaseUpdateRequestsStatus(
        jobId,
        requestId,
        status,
        context,
      );
      print(chatId);
      print("chatid");
      backResults = "reload";
      if (chatId != -1) {
        // initState/getChatObject read both fields, so keep them in sync
        // or reopening this chat shows the old status.
        jobStatus.value = status;
        this.status.value = status;
        chat!.jobStatus = status;
        chat!.applicationStatus = status;
        for (final listChat in Get.find<AllChatsContoller>().list) {
          if (listChat.id == chat!.id) {
            listChat.jobStatus = status;
            listChat.applicationStatus = status;
          }
        }
      }
      // Get.find<AllChatsContoller>().updateChatObject(chatId, index);
      Commons.hideProgressDialog();
      setState(() {});

      if (chatId != -1) {
        setState(() {
          if (option == Strings.startContractNowText(Get.context!)) {
            hiredTradesman = true;
            option = Strings.markAsCompleteText(Get.context!);
            Fluttertoast.showToast(
                msg: Strings.yourJobstartedActiveNowActiveText(context));
          } else {
            option = Strings.jobHasBeenDoneText(Get.context!);
            Fluttertoast.showToast(
                msg: Strings.jobhasbeenCompletedText(Get.context!));
            Get.toNamed(AppLinks.review_screen, arguments: {
              'jobPostingId': chat!.jobPostingId,
              'tradesmenId': chat!.tradesmenId
            });
          }
        });
      }
      if (fromWhere == 'OrderDetail') {
        if (Get.isRegistered<PostedOrderDetailsController>()) {
          Get.find<PostedOrderDetailsController>().getJobDetails(jobId);
        }
        if (Get.isRegistered<PostedOrderDetailsController>()) {
          Get.find<PostedOrderDetailsController>().applicationStatus.value =
              'chat';
          Get.find<PostedOrderDetailsController>().selectAllApplications();
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void sendMessage(String msg) async {
    try {
      Message message = Message(
          id: null,
          chatId: chatId,
          senderId: clientId,
          receiverId: null,
          humanReadableCreatedAt: Strings.nowText(Get.context!),
          message: msg,
          createdAtTime: Commons.getCurrentDateTime());
      message.sent = false;
      messagesList.insert(0, message);
      Message? messageObj = await conversationContoller.sendMessage(
        context,
        msg,
        chatId,
      );
      if (messageObj != null) {
        _scrollToBottom();
        setState(() {
          messagesList.elementAt(0).sent = true;
        });
      } else {
        setState(() {
          messagesList.elementAt(0).failed = true;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Widget textfieldWidget() {
    return Padding(
      padding: EdgeInsets.only(
          bottom: 14.0.h, right: 6.0.w, left: 14.0.w, top: 8.0.h),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: 150.0.h,
        ),
        child: TextFormField(
          controller: conversationContoller.messageTextField(),
          keyboardType: TextInputType.multiline,
          minLines: 1,
          maxLines: null, // Keeps the inner text multi-line scrollable
          scrollPhysics:
              const BouncingScrollPhysics(), // 🛠️ FIX 2: Ensures text scrolls inside the constrained area
          enabled: chat!.canSendMessage,
          onChanged: (value) {},
          obscuringCharacter: "*",
          validator: (value) {
            return null;
          },
          decoration: InputDecoration(
            hintText: Strings.typeaMessageText(Get.context!),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0.r),
              borderSide: BorderSide(
                width: 2.0.w,
                color: Colors.red.withValues(alpha: 0.7),
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0.r),
              borderSide: BorderSide(
                width: 2.0.w,
                color: Colors.red.withValues(alpha: 0.7),
              ),
            ),
            filled: true,
            fillColor:
                context.appColors.lightSilverColor.withValues(alpha: 0.8),
            hintStyle: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14.0.sp,
              color: Get.context!.appColors.blackColor80,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: null,
            prefixIconColor: Get.context!.appColors.blackColor80,
            suffixIcon: null,
            suffixIconColor: Get.context!.appColors.blackColor80,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.0.w,
              vertical: 14.0.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(26.0.r),
              borderSide: BorderSide(
                width: 1.5.w,
                color: context.appColors.fieldBorderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(26.0.r),
              borderSide: BorderSide(
                width: 1.5.w,
                color: const Color(MyColors.themeRedColor),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(26.0.r),
              borderSide: BorderSide(
                width: 1.5.w,
                color: context.appColors.fieldBorderColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showUnblockDialog(BuildContext context, Chat? chat) {
    Get.dialog(
      Dialog(
        backgroundColor: Get.context!.appColors.whiteColor,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
        insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Padding(
          padding: EdgeInsets.all(18.0.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${Strings.unblockText(context)} ${chat!.tradesmenName ?? {
                      Strings.userText(context)
                    }}?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                Strings.unBlockMsg(context),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.grey[600],
                  fontFamily: 'Poppins',
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () => Get.back(),
                      child: Text(
                        Strings.cancelText(context),
                        style: TextStyle(fontSize: 14.sp),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(MyColors.themeRedColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      onPressed: () async {
                        Get.back();
                        var res = await conversationContoller.pleaseUnblockUser(
                            context, chat.tradesmenId ?? 0);
                        if (res) {
                          redoInitWork();
                        }
                      },
                      child: Text(
                        Strings.unblockText(context),
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: Get.context!.appColors.whiteColor),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  void _scrollToBottom() {
    _scrollController.animateTo(
      0.0, // Since list is reversed, scroll to top (which is actually bottom)
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void getLastMessages(String cursor) async {
    try {
      chatObj =
          await conversationContoller.pleaseGetChat(context, chatId, cursor);
      if (chatObj != null) {
        messagesList.addAll(chatObj!.list!);
        isLoading.value = false;
        isLoadMoreEnable.value = false;
        setState(() {});
      } else {
        // Fluttertoast.showToast(msg: Strings.somethingWentWrong(context))
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> _initializePusher() async {
    try {
      NewMessageController controller = Get.put(NewMessageController());
      controller.messages.clear();
      ever<List<Message>>(controller.messages, (messages) {
        if (mounted) {
          if (messages.isNotEmpty) {
            print("New message added: ${messages.last.message}");
            if (messages.last.chatId == chatId) {
              if (messages.last.senderId == clientId) {
                messagesList.insert(0, messages.last);
                messagesList.removeAt(1);
              } else {
                messagesList.insert(0, messages.last);
              }
              _scrollToBottom();
            }
          }
        }
      });
    } catch (e) {
      print('Failed to initialize Pusher: $e');
    }
  }

  // void disconnectPusher() {
  //   try {
  //     // reverb.close();
  //     // reverb = null;
  //     print("🔌 Disconnected from Pusher.");
  //   } catch (e) {
  //     print("🔌 Disconnected from Pusher.");
  //     // debugPrint("Error while disconnecting from Pusher: $e");
  //   }
  // }

  PreferredSizeWidget appBarWidget() {
    return AppBar(
      leadingWidth: MediaQuery.of(context).size.width.w,
      toolbarHeight: 170.h,
      leading: Container(
        decoration: BoxDecoration(
          color: Get.context!.appColors.whiteColor,
          border: Border(
            bottom: BorderSide(
                color: Get.context!.appColors.blackColor.withOpacity(0.5),
                width: 0.2),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: GestureDetector(
                      onTap: () async {
                        try {
                          // Commons.showProgressDialog(context);
                          Constants.inConversationScreen.value = false;
                          conversationContoller.pleaseMarkAllasRead(
                              context, chatId);
                          if (fromWhere == "OrderDetail") {
                            try {
                              if (chat != null) {
                                if (Constants.unReadcount.value >=
                                    chat!.unreadCount.value) {
                                  Constants.unReadcount.value -=
                                      chat!.unreadCount.value;
                                }
                                Get.find<AllChatsContoller>()
                                    .list
                                    .elementAt(index)
                                    .unreadCount
                                    .value = 0;
                              }
                            } catch (e) {
                              throw Exception(e);
                            }
                            Get.back(result: backResults);
                          } else {
                            Get.back(result: backResults);
                          }
                        } catch (e) {
                          throw Exception(e);
                        }
                      },
                      child: Padding(
                        padding: EdgeInsets.only(left: 12.0.w),
                        child: const Icon(Icons.arrow_back_ios),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: GestureDetector(
                    onTap: () {
                      if (chat!.blockedByMe || chat!.isBlocked) {
                        return;
                      }
                      Get.toNamed(
                        AppLinks.tradesmen_detail_screen,
                        arguments: {'tradesmenId': chat!.tradesmenId ?? -1},
                      );
                    },
                    child: Row(
                      children: [
                        chat!.profileImg != null
                            ? Padding(
                                padding: EdgeInsets.all(4.0.r),
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    chat!.profileImg.toString(),
                                  ),
                                ),
                              )
                            : SvgPicture.asset(
                                "lib/assets/images/tradesmenplaceholdericon.svg",
                                width: 32.r,
                                height: 40.r,
                              ),
                        Padding(
                          padding: EdgeInsets.only(
                            top: 8.0.h,
                            left: 8.0.w,
                            right: 8.0.w,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                chat!.tradesmenName!,
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Get.context!.appColors.blackColor,
                                  fontSize: 16.0.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              Text(
                                chat!.serviceName!,
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Get.context!.appColors.blackColor,
                                  fontSize: 12.0.sp,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Right-side menu (replaces the empty spacer)
                        Expanded(
                          flex: 1,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: PopupMenuButton<String>(
                              color: Get.context!.appColors.whiteColor,
                              icon: Icon(Icons.more_vert,
                                  color: Get.context!.appColors.blackColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              onSelected: (value) async {
                                if (value == "block") {
                                  Get.toNamed(AppLinks.block_screen,
                                      arguments: {
                                        'user_id': chat!.tradesmenId ?? 0,
                                        'conversationContoller':
                                            conversationContoller,
                                      });
                                } else if (value == 'report') {
                                  Get.toNamed(AppLinks.report_screen,
                                      arguments: {
                                        'reportableType': "user",
                                        'reportableId': chat!.tradesmenId ?? 0,
                                        'conversationContoller':
                                            conversationContoller,
                                      });
                                } else if (value == 'unblock') {
                                  _showUnblockDialog(context, chat);
                                } else if (value == 'job') {
                                  print(chat!.jobPostingId);
                                  // Opened from the order details screen: just go
                                  // back to it instead of stacking a duplicate.
                                  if (Get.previousRoute ==
                                      AppLinks.orders_details_screen) {
                                    Get.back();
                                    return;
                                  }
                                  Get.toNamed(AppLinks.orders_details_screen,
                                      arguments: {
                                        'jobId': jobId,
                                        'index': index
                                      });
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: "job",
                                  child: Row(
                                    children: [
                                      Icon(Icons.remove_red_eye_outlined,
                                          size: 18,
                                          color: Get
                                              .context!.appColors.blackColor80),
                                      const SizedBox(width: 8),
                                      Text(
                                        Strings.jobText(Get.context!),
                                        style: TextStyle(
                                          color:
                                              Get.context!.appColors.blackColor,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: "report",
                                  child: Row(
                                    children: [
                                      Icon(Icons.flag_outlined,
                                          size: 18,
                                          color: Get
                                              .context!.appColors.blackColor80),
                                      const SizedBox(width: 8),
                                      Text(
                                        Strings.reportText(Get.context!),
                                        style: TextStyle(
                                          color:
                                              Get.context!.appColors.blackColor,
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                !chat!.blockedByMe
                                    ? PopupMenuItem(
                                        value: "block",
                                        child: Row(
                                          children: [
                                            Icon(Icons.block,
                                                size: 18,
                                                color: Get.context!.appColors
                                                    .blackColor80),
                                            const SizedBox(width: 8),
                                            Text(
                                              Strings.blockText(Get.context!),
                                              style: TextStyle(
                                                color: Get.context!.appColors
                                                    .blackColor,
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Poppins',
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : PopupMenuItem(
                                        value: "unblock",
                                        child: Row(
                                          children: [
                                            Icon(Icons.block,
                                                size: 18,
                                                color: Get.context!.appColors
                                                    .blackColor80),
                                            const SizedBox(width: 8),
                                            Text(
                                              Strings.unblockText(Get.context!),
                                              style: TextStyle(
                                                color: Get.context!.appColors
                                                    .blackColor,
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w400,
                                                fontFamily: 'Poppins',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            isLoading.value || chat == null
                ? const SizedBox()
                : Container(
                    color: context.appColors.cardGrayColor100,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 6.0.w, right: 6.0.w, top: 6.0.h),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: EdgeInsets.only(left: 8.0.w),
                              child: HeadingTextW500(
                                  text:
                                      "${Strings.jobText(Get.context!)}: ${chat!.jobTitle ?? "N/A"}",
                                  centerAlign: false,
                                  size: 13,
                                  minSize: 10),
                            ),
                          ),
                          Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: EdgeInsets.all(2.0.r),
                                child: Card(
                                  elevation: 0,
                                  color: option ==
                                          Strings.markAsCompleteText(
                                              Get.context!)
                                      ? context.appColors.cardColorGreenLight
                                      : option ==
                                              Strings.chatIsClosedText(
                                                  Get.context!)
                                          ? context.appColors.cardcolorOrange200
                                          : option ==
                                                  Strings.startContractNowText(
                                                      Get.context!)
                                              ? context
                                                  .appColors.cardColorSky200
                                              : option ==
                                                      Strings
                                                          .jobHasBeenDoneText(
                                                              Get.context!)
                                                  ? context.appColors
                                                      .cardColorGreen200
                                                  : (!hiredTradesman &&
                                                          jobStatus.value ==
                                                              "in_progress")
                                                      ? context.appColors
                                                          .cardColorGreenLight
                                                      : context.appColors
                                                          .cardcolorOrange200,
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6.0.r)),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 3.0.w, right: 3.0.w, top: 3.0.h),
                                    child: option ==
                                            Strings.markAsCompleteText(
                                                Get.context!)
                                        ? Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Lottie.asset(
                                                'lib/assets/icons/ActiveStatusRipple.json',
                                                width: 14.0.w,
                                                height: 14.0.h,
                                                fit: BoxFit.contain,
                                                repeat: true,
                                                animate: true,
                                              ),
                                              SizedBox(
                                                width: 2.0.w,
                                              ),
                                              Headingdescription(
                                                  text: Strings.inprogressText(
                                                      context),
                                                  centerAlign: false,
                                                  size: 12,
                                                  minSize: 9)
                                            ],
                                          )
                                        : option ==
                                                Strings.startContractNowText(
                                                    Get.context!)
                                            ? Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  SvgPicture.asset(
                                                      "lib/assets/icons/inprocessIcon.svg",
                                                      height: 14.0.h,
                                                      width: 14.0.w),
                                                  SizedBox(
                                                    width: 2.0.w,
                                                  ),
                                                  Headingdescription(
                                                      text: Strings.openText(
                                                          context),
                                                      centerAlign: false,
                                                      size: 12,
                                                      minSize: 10)
                                                ],
                                              )
                                            : option ==
                                                    Strings.jobHasBeenDoneText(
                                                        Get.context!)
                                                ? Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      SvgPicture.asset(
                                                          "lib/assets/icons/completedTickIcon.svg",
                                                          height: 14.0.h,
                                                          width: 14.0.w),
                                                      SizedBox(
                                                        width: 2.0.w,
                                                      ),
                                                      Headingdescription(
                                                          text:
                                                              Strings.completed(
                                                                  context),
                                                          centerAlign: false,
                                                          size: 12,
                                                          minSize: 10)
                                                    ],
                                                  )
                                                : (!hiredTradesman &&
                                                        jobStatus.value ==
                                                            "in_progress")
                                                    ? Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Lottie.asset(
                                                            'lib/assets/icons/ActiveStatusRipple.json',
                                                            width: 14.0.w,
                                                            height: 14.0.h,
                                                            fit: BoxFit.contain,
                                                            repeat: true,
                                                            animate: true,
                                                          ),
                                                          SizedBox(
                                                            width: 2.0.w,
                                                          ),
                                                          Headingdescription(
                                                              text: Strings
                                                                  .inprogressText(
                                                                      context),
                                                              centerAlign:
                                                                  false,
                                                              size: 12,
                                                              minSize: 9)
                                                        ],
                                                      )
                                                    : Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          SvgPicture.asset(
                                                              "lib/assets/icons/jobCancelledIcon.svg",
                                                              height: 14.0.h,
                                                              width: 14.0.w),
                                                          SizedBox(
                                                            width: 2.0.w,
                                                          ),
                                                          Headingdescription(
                                                              text: Strings
                                                                  .cancelledText(
                                                                      context),
                                                              centerAlign:
                                                                  false,
                                                              size: 12,
                                                              minSize: 10)
                                                        ],
                                                      ),
                                  ),
                                ),
                              )),
                          (chat!.isBlocked || chat!.blockedByMe) &&
                                  (option ==
                                          Strings.startContractNowText(
                                              Get.context!) ||
                                      option ==
                                          Strings.markAsCompleteText(
                                              Get.context!))
                              ? const SizedBox()
                              : jobStatus.value == "cancelled"
                                  ? Padding(
                                      padding: EdgeInsets.only(
                                          left: 8.0.w, right: 8.0.w),
                                      child: FullWidthElevatedButton(
                                        text: Strings.jobHasRemovedAndNoActive(
                                            Get.context!),
                                        color: MyColors.lightGrayColor,
                                        onPressed: () {},
                                        textColor: MyColors.whiteColor,
                                      ),
                                    )
                                  : (!hiredTradesman &&
                                              jobStatus.value ==
                                                  "in_progress") ||
                                          (status.value == "rejected") ||
                                          (!hiredTradesman &&
                                              jobStatus.value == "completed")
                                      ? Padding(
                                          padding: EdgeInsets.only(
                                              left: 8.0.w, right: 8.0.w),
                                          child: FullWidthElevatedButton(
                                            text: Strings.requestRejected(
                                                Get.context!),
                                            color: MyColors.lightGrayColor,
                                            onPressed: () {},
                                            textColor: MyColors.whiteColor,
                                          ),
                                        )
                                      : Padding(
                                          padding: EdgeInsets.only(
                                              left: 8.0.w, right: 8.0.w),
                                          child: FullWidthElevatedButton(
                                            text: option,
                                            color: option ==
                                                    Strings.markAsCompleteText(
                                                        Get.context!)
                                                ? MyColors.themeRedColor
                                                : option ==
                                                        Strings
                                                            .jobHasBeenDoneText(
                                                                Get.context!)
                                                    ? MyColors.lightGrayColor
                                                    : option ==
                                                            Strings
                                                                .chatIsClosedText(
                                                                    Get
                                                                        .context!)
                                                        ? MyColors
                                                            .lightGrayColor
                                                        : MyColors
                                                            .themeRedColor,
                                            onPressed: () {
                                              if (option ==
                                                  Strings.startContractNowText(
                                                      Get.context!)) {
                                                _confirmAndStartContract();
                                              } else if (option ==
                                                  Strings.markAsCompleteText(
                                                      Get.context!)) {
                                                _confirmAndComplete();
                                              } else {}
                                            },
                                            textColor: MyColors.whiteColor,
                                          ),
                                        ),
                        ],
                      ),
                    ),
                  )
          ],
        ),
      ),
    );
  }

  Future<void> _confirmAndStartContract() async {
    final bool? confirmed = await showDialog<bool>(
      context: Get.context!,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Get.context!.appColors.whiteColor,
        insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: Get.context!.appColors.cardColorGreen200,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  "lib/assets/icons/completedTickIcon.svg",
                  height: 26.h,
                  width: 26.w,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                "${Strings.startContractNowText(dialogContext)}?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  color: Get.context!.appColors.blackColor,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                Strings.areYouSureToStartThisContractText(dialogContext),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontFamily: 'Poppins',
                  color: Get.context!.appColors.darkGrayColor,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: FullWidthOutlineButton(
                      text: Strings.noText(dialogContext),
                      fontsize: 16,
                      color: MyColors.colorNeutral700,
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: FullWidthButtonPrimary(
                      text: Strings.yesText(dialogContext),
                      fontsize: 16,
                      color: MyColors.themeRedColor,
                      onPressed: () {
                        Get.back();
                        updateJobStatus("in_progress");
                      },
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

  Future<void> _confirmAndComplete() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Get.context!.appColors.whiteColor,
        insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: Get.context!.appColors.cardColorGreen200,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  "lib/assets/icons/completedTickIcon.svg",
                  height: 26.h,
                  width: 26.w,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                "${Strings.markAsCompleteText(dialogContext)}?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  color: Get.context!.appColors.blackColor,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                Strings.areYouSureToCompleteThisContractText(dialogContext),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontFamily: 'Poppins',
                  color: Get.context!.appColors.darkGrayColor,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: FullWidthOutlineButton(
                      text: Strings.noText(dialogContext),
                      fontsize: 16,
                      color: MyColors.colorNeutral700,
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: FullWidthButtonPrimary(
                      text: Strings.yesText(dialogContext),
                      fontsize: 16,
                      color: MyColors.themeRedColor,
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    // The dialog is fully closed here, so the next step can't collide with it.
    if (confirmed == true && mounted) {
      updateJobStatus("completed");
    }
  }

  Future<void> doInitWork() async {
    _prefs = await SharedPreferences.getInstance();
    clientId = _prefs.getInt('id')!;
    // get chat object from api
    chat =
        await conversationContoller.pleaseGetChatObject(chatId, Get.context!);
    if (chat == null) {
      Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return;
    }
    jobId = chat!.jobPostingId!;
    jobStatus.value = chat!.jobStatus!;
    requestId = chat!.jobApplicationId!;
    chatId = chat!.id!;
    status.value = chat!.applicationStatus!;
    if (jobStatus.value == "completed") {
      option = Strings.jobHasBeenDoneText(Get.context!);
    } else if (jobStatus.value == "in_progress" &&
        status.value == "in_progress") {
      option = Strings.markAsCompleteText(Get.context!);
    } else if (jobStatus.value == "cancelled") {
      option = Strings.cancelledText(Get.context!);
    } else if (status.value == "rejected") {
      option = Strings.completed(Get.context!);
    } else {
      option = Strings.startContractNowText(Get.context!);
    }
    if (status.value == "in_progress" || status.value == "completed") {
      jobContact =
          await conversationContoller.pleaseGetJobContact(jobId, status.value);
      try {
        if (jobContact != null) {
          print(jobContact!.tradesman!.id!);
          print(chat!.tradesmenId);
          if (jobContact!.tradesman!.id! == chat!.tradesmenId) {
            hiredTradesman = true;
            print("hiredTradesman");
            print(hiredTradesman);
          }
        } else {
          print("object");
        }
      } catch (e) {
        hiredTradesman = false;
        Exception(e);
      }
    }

    // pusherService.initPusher();
    // initPusher();
    // connectToPusher();
    getLastMessages("");
    _initializePusher();
  }

  Future<void> redoInitWork() async {
    _prefs = await SharedPreferences.getInstance();
    clientId = _prefs.getInt('id')!;
    // get chat object from api
    chat =
        await conversationContoller.pleaseGetChatObject(chatId, Get.context!);
    if (chat == null) {
      Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
      return;
    }
    jobId = chat!.jobPostingId!;
    jobStatus.value = chat!.jobStatus!;
    requestId = chat!.jobApplicationId!;
    chatId = chat!.id!;
    status.value = chat!.applicationStatus!;
    if (jobStatus.value == "completed") {
      option = Strings.jobHasBeenDoneText(Get.context!);
    } else if (jobStatus.value == "in_progress" &&
        status.value == "in_progress") {
      option = Strings.markAsCompleteText(Get.context!);
    } else if (jobStatus.value == "cancelled") {
      option = Strings.cancelledText(Get.context!);
    } else if (status.value == "rejected") {
      option = Strings.completed(Get.context!);
    } else {
      option = Strings.startContractNowText(Get.context!);
    }
    if (status.value == "in_progress" || status.value == "completed") {
      jobContact =
          await conversationContoller.pleaseGetJobContact(jobId, status.value);
      try {
        if (jobContact != null) {
          print(jobContact!.tradesman!.id!);
          print(chat!.tradesmenId);
          if (jobContact!.tradesman!.id! == chat!.tradesmenId) {
            hiredTradesman = true;
            print("hiredTradesman");
            print(hiredTradesman);
          }
        } else {
          print("object");
        }
      } catch (e) {
        hiredTradesman = false;
        Exception(e);
      }
    }

    // pusherService.initPusher();
    // initPusher();
    // connectToPusher();
    messagesList.clear();
    getLastMessages("");
  }
}

class _DateSeparator extends StatelessWidget {
  final String label;

  const _DateSeparator({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
              child: Divider(
                  color: Get.context!.appColors.appbackgroundColor,
                  thickness: 1)),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Get.context!.appColors.colorNeutral100,
              borderRadius: BorderRadius.circular(20),
              border:
                  Border.all(color: Get.context!.appColors.appbackgroundColor),
            ),
            child: Text(
              label,
              style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Get.context!.appColors.grey600),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
              child: Divider(
                  color: Get.context!.appColors.appbackgroundColor,
                  thickness: 1)),
        ],
      ),
    );
  }
}
