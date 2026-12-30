import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';
import 'dart:io';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';
import 'package:workforceclientapp/Controllers/AllChatsContoller.dart';
import 'package:workforceclientapp/Controllers/NotificationScreenContoller.dart';
import 'package:workforceclientapp/Controllers/PostedOrdersController.dart';
import 'package:workforceclientapp/Controllers/ProfileController.dart';
import 'package:workforceclientapp/Controllers/SelectServiceController.dart';
import 'package:workforceclientapp/Controllers/ThemeController.dart';
import 'package:workforceclientapp/Models/PostedJobDetail.dart';
import 'package:workforceclientapp/Models/Services.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/screens/Chat/AllChats.dart';
import 'package:workforceclientapp/views/screens/Notifications/NotificationsScreen.dart';
import 'package:workforceclientapp/views/screens/Profile/CheckUpdateScreen.dart';
import 'package:workforceclientapp/views/screens/Profile/ContactInformationScreen.dart';
import 'package:workforceclientapp/views/widgets/CachedSvgImage.dart';
import 'package:workforceclientapp/views/widgets/ContinueLastJobCard.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthElevatedButton.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW700.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/views/widgets/LiquidGlassNavBar.dart';
import 'package:workforceclientapp/views/widgets/LogoImage.dart';
import 'package:workforceclientapp/views/widgets/ProfileInfoCard.dart';

class SelectServiceScreen extends GetView<SelectServiceController> {
  const SelectServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      dialogStyle: UpgradeDialogStyle.cupertino,
      cupertinoButtonTextStyle: const TextStyle(fontFamily: 'Poppins'),
      showReleaseNotes: false,
      upgrader: Upgrader(languageCode: Constants.selectedLang),
      child: Scaffold(
          resizeToAvoidBottomInset: false,
          extendBody: Platform.isIOS,
          appBar: AppBar(
            leadingWidth: MediaQuery.of(context).size.width,
            leading: Container(
              decoration: BoxDecoration(
                color: Get.context!.appColors.whiteColor,
                border: Border(
                  bottom: BorderSide(
                      color: Get.context!.appColors.blackColor.withOpacity(0.5),
                      width: 0.2),
                ),
              ),
              child: const Center(
                child: LogoImage(),
              ),
            ),
          ),
          backgroundColor: Get.context!.appColors.appbackgroundColor,
          bottomNavigationBar: Obx(() {
            final navBar = BottomNavigationBar(
              type: BottomNavigationBarType.shifting,
              enableFeedback: true,
              showSelectedLabels: true,
              elevation: 7,
              selectedLabelStyle: const TextStyle(fontFamily: 'Poppins'),
              unselectedLabelStyle: TextStyle(
                  fontFamily: 'Poppins',
                  color: Get.context!.appColors.blackColor),
              showUnselectedLabels: true,
              currentIndex: controller.currentIndex.value,
              onTap: (index) {
                print(index);
                // if (controller.isLoading.value) {
                //   return;
                // }
                changeTab(index);
                controller.currentIndex.value = index;
              },
              items: [
                BottomNavigationBarItem(
                    icon: controller.currentIndex.value == 0
                        ? SvgPicture.asset(
                            "lib/assets/icons/postjobRedIcon.svg")
                        : SvgPicture.asset(
                            "lib/assets/icons/postjobBlackIcon.svg",
                            color: Get.context!.appColors.blackColor),
                    label: Strings.postJob(context),
                    backgroundColor: Get.context!.appColors.whiteColor),
                BottomNavigationBarItem(
                    icon: controller.currentIndex.value == 1
                        ? SvgPicture.asset(
                            "lib/assets/icons/myordersRedIcon.svg")
                        : SvgPicture.asset(
                            "lib/assets/icons/myordersBlackIcon.svg",
                            color: Get.context!.appColors.blackColor,
                          ),
                    label: Strings.myJobsText(context),
                    backgroundColor: Get.context!.appColors.whiteColor),
                BottomNavigationBarItem(
                    icon: Obx(() {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          controller.currentIndex.value == 2
                              ? SvgPicture.asset(
                                  "lib/assets/icons/chatRedIcon.svg")
                              : SvgPicture.asset(
                                  "lib/assets/icons/chatBlackIcon.svg",
                                  color: Get.context!.appColors.blackColor),
                          if (controller.unreadMessagesCount.value > 0)
                            Positioned(
                              right: -6,
                              top: -4,
                              child: Container(
                                padding: EdgeInsets.all(2.r),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 16,
                                  minHeight: 16,
                                ),
                                child: Text(
                                  '${controller.unreadMessagesCount.value}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      );
                    }),
                    label: Strings.chatText(context),
                    backgroundColor: Get.context!.appColors.whiteColor),
                BottomNavigationBarItem(
                    icon: Obx(() {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          controller.currentIndex.value == 3
                              ? SvgPicture.asset(
                                  "lib/assets/icons/notificationRedIcon.svg")
                              : SvgPicture.asset(
                                  "lib/assets/icons/bellblackIcon.svg",
                                  color: Get.context!.appColors.blackColor),
                          if (Constants.unreadNotificationsCount.value > 0)
                            Positioned(
                              right: -6,
                              top: -4,
                              child: Container(
                                padding: EdgeInsets.all(2.r),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                constraints: BoxConstraints(
                                  minWidth: 16.r,
                                  minHeight: 16.r,
                                ),
                                child: Text(
                                  '${Constants.unreadNotificationsCount.value}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      );
                    }),
                    label: Strings.notification(context),
                    backgroundColor: Get.context!.appColors.whiteColor),
                BottomNavigationBarItem(
                    icon: controller.currentIndex.value == 4
                        ? SvgPicture.asset(
                            "lib/assets/icons/profileRedicon.svg")
                        : SvgPicture.asset(
                            "lib/assets/icons/profileBlackicon.svg",
                            color: Get.context!.appColors.blackColor),
                    label: Strings.profile(context),
                    backgroundColor: Get.context!.appColors.whiteColor),
              ],
              selectedItemColor:
                  const Color(MyColors.themeRedColor), // Active tab color
              unselectedItemColor: Get.context!.appColors.blackColor,
            );
            if (Platform.isIOS) {
              return LiquidGlassNavBar(
                items: navBar.items,
                currentIndex: navBar.currentIndex,
                onTap: navBar.onTap!,
                selectedItemColor: navBar.selectedItemColor!,
                unselectedItemColor: navBar.unselectedItemColor!,
              );
            }
            return navBar;
          }),
          body: Obx(() {
            return controller.currentIndex.value == 0
                ? mainScreenUI()
                : controller.currentIndex.value == 1
                    ? const PostedOrdersSection()
                    : controller.currentIndex.value == 2
                        ? const AllChats()
                        : controller.currentIndex.value == 3
                            ? const NotificationsScreen()
                            : ProfileSection(
                                isLoggedin: controller.isLoggedIn.value);
          })),
    );
  }

  void changeTab(int index) {
    if (index == 0) {
      if (controller.currentIndex.value == 0) {
        return;
      }
      controller.currentIndex.value = index;
      if (Get.isRegistered<SelectServiceController>()) {
        if (!Get.find<SelectServiceController>().isLoading.value) {
          Get.find<SelectServiceController>().refreshData();
        }
      }
    } else if (index == 1) {
      controller.currentIndex.value = index;
      if (Get.isRegistered<PostedOrdersController>()) {
        if (!Get.find<PostedOrdersController>().isLoading.value) {
          Get.find<PostedOrdersController>().refreshData();
        }
      }
    } else if (index == 2) {
      controller.currentIndex.value = index;
      // controller.unreadMessagesCount.value = 0;
      if (Get.isRegistered<AllChatsContoller>()) {
        if (!Get.find<AllChatsContoller>().isLoading.value) {
          Get.find<AllChatsContoller>().refreshData();
        }
      }
    } else if (index == 3) {
      controller.currentIndex.value = index;
      if (Get.isRegistered<NotificationScreenContoller>()) {
        if (!Get.find<NotificationScreenContoller>().isLoading.value) {
          Get.find<NotificationScreenContoller>().refreshData();
        }
      }
    }
  }

  Widget buildServiceListItem(Services service) {
    return GestureDetector(
      onTap: () async {
        try {
          controller.searchController.value.text = service.name!;
          controller.selectedServiceName = service.name!;
          controller.selectedServiceId = service.id!;
        } catch (e) {
          e.printError();
        }

        Commons.showProgressDialog(Get.context!);
        await controller.pleaseGetAllServiceQuestions(
            controller.selectedServiceId, controller.selectedServiceName);
        Commons.hideProgressDialog();
      },
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: Get.context!.appColors.cardGrayColor50,
        shape: RoundedRectangleBorder(
            side: const BorderSide(color: Color.fromARGB(255, 212, 212, 212)),
            borderRadius: BorderRadius.circular(8.0.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 10.0.h),
          child: Row(
            children: [
              service.icon != null
                  ? CachedSvgImage(
                      url: service.icon!.url!,
                      height: 34.h,
                      width: 34.w,
                    )
                  : SvgPicture.asset(
                      "lib/assets/images/tradesmenplaceholdericon.svg",
                      fit: BoxFit.contain,
                      height: 34.h,
                      width: 34.w,
                    ),
              SizedBox(width: 12.w),
              Expanded(
                child: AutoSizeText(
                  '${service.name}',
                  maxLines: 3,
                  minFontSize: 10,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 15),
                ),
              ),
              Icon(Icons.chevron_right,
                  color: Get.context!.appColors.blackColor80),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainScreenUI() {
    return RefreshIndicator(
      color: const Color(MyColors.themeRedColor),
      onRefresh: () async {
        Constants.servicesList.clear();
        controller.refreshData();
      },
      child: controller.isLoading.value
          ? const Center(
              child: CircularProgressIndicator(
              color: Color(MyColors.themeRedColor),
            ))
          : GestureDetector(
              onTap: () {
                FocusScope.of(Get.context!).unfocus();
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  // 1. Scrollable header content (login card + headings)
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        controller.isLoggedIn.value == "loggedOut"
                            ? Padding(
                                padding: EdgeInsets.only(
                                    left: 15.0.w, right: 15.0.w),
                                child: Card(
                                  elevation: 0,
                                  color: Get.context!.appColors.colorRed200,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 8.0.w,
                                            right: 8.0.w,
                                            top: 9.0.h),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 34.w,
                                              height: 34.h,
                                              decoration: BoxDecoration(
                                                color: Get.context!.appColors
                                                    .whiteColor,
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withValues(alpha: 0.3),
                                                    blurRadius: 5,
                                                    spreadRadius: 2,
                                                    offset: const Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              child: const Center(
                                                  child: Icon(
                                                      Icons.person_outline,
                                                      color: Color(MyColors
                                                          .themeRedColor),
                                                      size: 26)),
                                            ),
                                            SizedBox(width: 10.0.r),
                                            Expanded(
                                                child: Headingdescription(
                                                    text: Strings
                                                        .itSeemsYouAreNotLoginText(
                                                            Get.context!),
                                                    centerAlign: false,
                                                    size: 13,
                                                    minSize: 10)),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(12.0.r),
                                        child: SizedBox(
                                          height: 32.h,
                                          width: MediaQuery.of(Get.context!)
                                              .size
                                              .width
                                              .w,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              Constants.fromWhere =
                                                  "SelectServiceScreen";
                                              Get.toNamed(
                                                  AppLinks.login_screen);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(
                                                  MyColors.themeRedColor),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                              ),
                                            ),
                                            child: Text(
                                              Strings.loginText(Get.context!),
                                              style: TextStyle(
                                                fontSize: 13.sp,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox(),
                        const ContinueLastJobCard(),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 18.0.h, left: 20.w, right: 20.0.w),
                            child: HeadingTextW600(
                                text: Strings.postaJobText(Get.context!),
                                centerAlign: false,
                                size: 26,
                                minSize: 22),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                                top: 3.0.h, left: 20.w, right: 20.0.w),
                            child: HeadingTextW500(
                                text:
                                    Strings.selectServiceHeading(Get.context!),
                                centerAlign: false,
                                size: 21,
                                minSize: 18),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: 20.w, right: 20.0.w, top: 14.0.h),
                            child: Headingdescription(
                                text: Strings.selectServiceDesc(Get.context!),
                                centerAlign: false,
                                size: 14,
                                minSize: 11),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _PinnedHeaderDelegate(
                      height:
                          controller.searchInput.value.isNotEmpty ? 95.h : 74.h,
                      child: Container(
                        color: Get.context!.appColors.whiteColor,
                        padding: EdgeInsets.only(
                            top: 12.0.h,
                            left: 20.w,
                            right: 20.0.w,
                            bottom: 8.0.h),
                        child: _buildSearchField(),
                      ),
                    ),
                  ),

                  // 3. Services list
                  SliverToBoxAdapter(
                    child: Obx(() {
                      if (controller.searching.value) {
                        return Padding(
                          padding: EdgeInsets.only(top: 12.0.h),
                          child: Center(
                            child: SizedBox(
                              height: 24.0.h,
                              width: 24.0.w,
                              child: const CircularProgressIndicator(
                                color: Color(MyColors.themeRedColor),
                              ),
                            ),
                          ),
                        );
                      }
                      final services = controller.searchInput.value.isEmpty ||
                              controller.searchInput.value.length < 3
                          ? controller.allListOptions.toList()
                          : controller.filteredOptions.toList();
                      if (services.isEmpty) {
                        return Padding(
                          padding: EdgeInsets.only(top: 40.0.h),
                          child: Center(
                            child: Text(
                                controller.searchInput.value.isEmpty
                                    ? ""
                                    : Strings.noDataFound(Get.context!),
                                style: TextStyle(
                                    color: Get.context!.appColors.blackColor80,
                                    fontSize: 14.5.sp,
                                    fontFamily: 'Poppins')),
                          ),
                        );
                      }
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.only(
                            top: 12.0.h,
                            left: 20.w,
                            right: 20.0.w,
                            bottom: 24.0.h),
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 10.h),
                        itemCount: services.length,
                        itemBuilder: (context, index) {
                          return buildServiceListItem(services[index]);
                        },
                      );
                    }),
                  ),

                  // 4. Room for the floating iOS nav bar (0 on Android)
                  SliverToBoxAdapter(
                    child: Builder(
                      builder: (context) => SizedBox(
                          height: MediaQuery.paddingOf(context).bottom),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSearchField() {
    return Obx(() {
      return Column(
        children: [
          TextField(
            autofocus: false,
            enabled: controller.isEnabled.value,
            controller: controller.searchController.value,
            onTap: () {
              if (controller.searchInput.value.isEmpty) {
                controller.filterSearchResults(controller.searchInput.value);
              }
            },
            onChanged: (value) {
              controller.searchInput.value = value;
              controller.searchDebounce?.cancel();
              if (value.isEmpty || value.length < 3) {
                controller.searching.value = false;
                controller.filteredOptions.clear();
                return;
              }
              controller.searching.value = true;
              controller.searchDebounce =
                  Timer(const Duration(milliseconds: 700), manageSearch);
            },
            cursorColor: const Color(MyColors.themeRedColor),
            decoration: InputDecoration(
              prefixIcon:
                  Icon(Icons.search, color: Get.context!.appColors.blackColor),
              hintStyle:
                  TextStyle(color: Get.context!.appColors.lightGrayColor),
              hintMaxLines: 1,
              hint: AutoSizeText(
                Strings.searchForServicesText(Get.context!),
                maxLines: 1,
                minFontSize: 9,
                maxFontSize: 16,
                overflow: TextOverflow.visible,
                style: TextStyle(
                  fontSize: 16, // starting size
                  color: Get.context!.appColors.lightGrayColor,
                ),
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 6.0.w),
                child: GestureDetector(
                  onTap: () {
                    controller.searchDebounce?.cancel();
                    controller.searching.value = false;
                    controller.searchController.value.text = "";
                    controller.searchInput.value = "";
                    controller.filteredOptions.value = [];
                  },
                  child: controller.searchInput.value.isNotEmpty
                      ? Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'lib/assets/images/select_service_suffixicon.png',
                              width: 30.w,
                              height: 30.h,
                            ),
                            Image.asset(
                              'lib/assets/icons/cancelicon.png',
                              width: 12.w,
                              height: 12.h,
                            ),
                          ],
                        )
                      : const SizedBox(),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8.r)),
                borderSide: BorderSide(
                    color: Color(controller.textFieldBorderColor.value),
                    width: 1.5.w),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8.r)),
                borderSide: BorderSide(
                    color: Color(controller.textFieldBorderColor.value),
                    width: 2.w),
              ),
            ),
          ),
          controller.searchInput.value.isNotEmpty
              ? Padding(
                  padding: EdgeInsets.only(top: 2.0.h),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                        controller.searchInput.value.isEmpty ||
                                controller.searchInput.value.length < 3
                            ? ""
                            : "${controller.filteredOptions.toList().length} ${Strings.resultsFoundText(Get.context!)}",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: Get.context!.appColors.blackColor,
                            fontSize: 12.5.sp,
                            fontFamily: 'Poppins')),
                  ),
                )
              : const SizedBox(),
        ],
      );
    });
  }

  void manageSearch() async {
    final query = controller.searchInput.value;
    try {
      controller.searching.value = true;
      final results = await controller.searchServices();
      // Ignore stale responses if the user typed again meanwhile
      if (query == controller.searchInput.value) {
        controller.filteredOptions.value = results;
      }
    } catch (e) {
      throw Exception(e);
    } finally {
      if (query == controller.searchInput.value) {
        controller.searching.value = false;
      }
    }
  }
}

class PostedOrdersSection extends StatefulWidget {
  const PostedOrdersSection({super.key});

  @override
  State<PostedOrdersSection> createState() => _PostedOrdersSectionState();
}

class _PostedOrdersSectionState extends State<PostedOrdersSection> {
  PostedOrdersController controller = Get.put(PostedOrdersController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Container(
          color: Get.context!.appColors.whiteColor,
          child: Padding(
            padding: EdgeInsets.all(8.0.r),
            child: controller.isLoggedin.value == "loggedOut"
                ? _buildNoLoginView()
                : Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 10.0.r),
                            child: HeadingTextW600(
                                text: Strings.myJobsText(context),
                                centerAlign: false,
                                size: 22,
                                minSize: 18),
                          ),
                          PopupMenuButton<int>(
                            color: Get.context!.appColors.cardBlueColor50,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            onSelected: (value) {
                              if (value == 0) {
                                try {
                                  controller.sort.value = 'recently_updated';
                                  controller.updateSortPref('recently_updated');
                                  controller.isLoading.value = true;
                                  controller.getPostedOrdersList(
                                      1, controller.status.value);
                                } catch (e) {
                                  throw Exception(e);
                                }
                              } else if (value == 1) {
                                try {
                                  controller.sort.value = 'recently_posted';
                                  controller.updateSortPref('recently_posted');
                                  controller.isLoading.value = true;
                                  controller.getPostedOrdersList(
                                      1, controller.status.value);
                                } catch (e) {
                                  throw Exception(e);
                                }
                              } else if (value == 2) {
                                try {
                                  controller.sort.value = 'oldest_posted';
                                  controller.updateSortPref('oldest_posted');
                                  controller.isLoading.value = true;
                                  controller.getPostedOrdersList(
                                      1, controller.status.value);
                                } catch (e) {
                                  throw Exception(e);
                                }
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 0,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: controller.sort.value ==
                                              'recently_updated'
                                          ? const Icon(
                                              Icons.check,
                                              size: 20,
                                            )
                                          : null,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(
                                          Strings.recentlyUpdated(context),
                                          style: TextStyle(
                                              color: Get.context!.appColors
                                                  .blackColor80)),
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 1,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: controller.sort.value ==
                                              'recently_posted'
                                          ? const Icon(Icons.check, size: 20)
                                          : null,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(Strings.newest(context),
                                          style: TextStyle(
                                              color: Get.context!.appColors
                                                  .blackColor80)),
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 2,
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: controller.sort.value ==
                                              'oldest_posted'
                                          ? const Icon(Icons.check, size: 20)
                                          : null,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Text(Strings.oldest(context),
                                          style: TextStyle(
                                              color: Get.context!.appColors
                                                  .blackColor80)),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            icon: const Icon(Icons.more_vert),
                          ),
                        ],
                      ),
                      _buildFilterOptionsView(),
                      controller.isLoading.value == false
                          ? Expanded(
                              child: SingleChildScrollView(
                                // Room for the floating iOS nav bar
                                padding: EdgeInsets.only(
                                    bottom:
                                        MediaQuery.paddingOf(context).bottom),
                                child: Column(
                                  children: [
                                    controller.postedOrdersList.isNotEmpty
                                        ? ListView.builder(
                                            padding: EdgeInsets.zero,
                                            itemCount: controller
                                                .postedOrdersList.length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              return _buildOrderView(
                                                  controller.postedOrdersList
                                                      .elementAt(index),
                                                  index);
                                            },
                                          )
                                        : controller.selectedTabName.value ==
                                                "all"
                                            ? _buildNoJobPostedView()
                                            : _buildNoJobPostedView2(),
                                    controller.totalpostedOrders >
                                            controller.postedOrdersList.length
                                        ? _buildLoadMoreButton(context)
                                        : const SizedBox()
                                  ],
                                ),
                              ),
                            )
                          : SizedBox(
                              height: MediaQuery.of(context).size.height / 2,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Color(MyColors.themeRedColor),
                                ),
                              ),
                            ),
                    ],
                  ),
          ),
        );
      }),
    );
  }

  Widget _buildFilterOptionsView() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.all(8.0.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                controller.selectedTabName.value = "all";
                controller.isLoading.value = true;
                controller.status.value = "";
                controller.getPostedOrdersList(1, controller.status.value);
              },
              child: Card(
                elevation: 0,
                color: controller.selectedTabName.value == "all"
                    ? const Color(MyColors.themeRedColor)
                    : Get.context!.appColors.whiteColor,
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 10.0.w, right: 10.0.w, top: 2.0.h, bottom: 2.0.h),
                  child: Text(Strings.allText(Get.context!),
                      textAlign: TextAlign.start,
                      style: TextStyle(
                          color: controller.selectedTabName.value == "all"
                              ? Get.context!.appColors.whiteColor
                              : Get.context!.appColors.blackColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins')),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                controller.selectedTabName.value = "open";
                controller.isLoading.value = true;
                controller.status.value = "open";
                controller.getPostedOrdersList(1, controller.status.value);
              },
              child: Column(
                children: [
                  Card(
                    elevation: 0,
                    color: controller.selectedTabName.value == "open"
                        ? const Color(MyColors.themeRedColor)
                        : Get.context!.appColors.whiteColor,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 10.0.w,
                          right: 10.0.w,
                          top: 2.0.h,
                          bottom: 2.0.h),
                      child: Text(Strings.openText(Get.context!),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: controller.selectedTabName.value == "open"
                                  ? Get.context!.appColors.whiteColor
                                  : Get.context!.appColors.blackColor,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Poppins')),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                controller.isLoading.value = true;
                controller.selectedTabName.value = "Active";
                controller.status.value = "in_progress";
                controller.getPostedOrdersList(1, controller.status.value);
              },
              child: Column(
                children: [
                  Card(
                    elevation: 0,
                    color: controller.selectedTabName.value == "Active"
                        ? const Color(MyColors.themeRedColor)
                        : Get.context!.appColors.whiteColor,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 10.0.w,
                          right: 10.0.w,
                          top: 2.0.h,
                          bottom: 2.0.h),
                      child: Text(Strings.inprogressText(Get.context!),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color:
                                  controller.selectedTabName.value == "Active"
                                      ? Get.context!.appColors.whiteColor
                                      : Get.context!.appColors.blackColor,
                              fontSize: 14.0.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Poppins')),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                controller.isLoading.value = true;
                controller.selectedTabName.value = "completed";
                controller.status.value = "completed";
                controller.getPostedOrdersList(1, controller.status.value);
              },
              child: Column(
                children: [
                  Card(
                    elevation: 0,
                    color: controller.selectedTabName.value == "completed"
                        ? const Color(MyColors.themeRedColor)
                        : Get.context!.appColors.whiteColor,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 10.0.w,
                          right: 10.0.w,
                          top: 2.0.h,
                          bottom: 2.0.h),
                      child: Text(Strings.completed(Get.context!),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: controller.selectedTabName.value ==
                                      "completed"
                                  ? Get.context!.appColors.whiteColor
                                  : Get.context!.appColors.blackColor,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Poppins')),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                controller.isLoading.value = true;
                controller.selectedTabName.value = "cancelled";
                controller.status.value = "cancelled";
                controller.getPostedOrdersList(1, controller.status.value);
              },
              child: Column(
                children: [
                  Card(
                    elevation: 0,
                    color: controller.selectedTabName.value == "cancelled"
                        ? const Color(MyColors.themeRedColor)
                        : Get.context!.appColors.whiteColor,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 10.0.w,
                          right: 10.0.w,
                          top: 2.0.h,
                          bottom: 2.0.h),
                      child: Text(Strings.cancelledText(Get.context!),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: controller.selectedTabName.value ==
                                      "cancelled"
                                  ? Get.context!.appColors.whiteColor
                                  : Get.context!.appColors.blackColor,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Poppins')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _loadMoreData() {
    try {
      if (controller.postedOrders!.pagination != null) {
        if (controller.postedOrders!.pagination!.hasMore ?? false) {
          int page = controller.postedOrders!.pagination!.currentPage! + 1;
          controller.isLoadingMore.value = true;
          controller.getPostedOrdersList(page, controller.status.value);
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Widget _buildLoadMoreButton(BuildContext context) {
    return Obx(() {
      final loading = controller.isLoadingMore.value;

      return Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.width / 1.6,
            height: 42.h,
            child: ElevatedButton(
              onPressed: loading ? null : () => _loadMoreData(),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                padding: EdgeInsets.zero,
                backgroundColor:
                    const Color(MyColors.themeRedColor).withValues(alpha: 0.07),
                disabledBackgroundColor:
                    const Color(MyColors.themeRedColor).withValues(alpha: 0.04),
                foregroundColor: const Color(MyColors.themeRedColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(21.r),
                  side: BorderSide(
                    color: const Color(MyColors.themeRedColor)
                        .withValues(alpha: 0.25),
                  ),
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: loading
                    ? SizedBox(
                        key: const ValueKey(''),
                        width: 18.w,
                        height: 18.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(MyColors.themeRedColor),
                        ),
                      )
                    : Row(
                        key: const ValueKey('label'),
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            Strings.loadMoreText(context),
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                              color: const Color(MyColors.themeRedColor),
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Icon(Icons.keyboard_arrow_down, size: 19.sp),
                        ],
                      ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNoJobPostedView() {
    return SizedBox(
      height: MediaQuery.of(Get.context!).size.height * 0.6,
      child: Padding(
        padding: EdgeInsets.all(8.0.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Spacer(),
            SvgPicture.asset(
              "lib/assets/icons/noordersicon.svg",
              width: MediaQuery.of(Get.context!).size.width.w,
              height: MediaQuery.of(Get.context!).size.height.h / 5,
              fit: BoxFit.contain,
            ),
            Padding(
              padding: EdgeInsets.all(12.0.r),
              child: HeadingTextW700(
                text: Strings.noJobsText(Get.context!),
                centerAlign: true,
                size: 22,
                minSize: 18,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0.r),
              child: Headingdescription(
                text: Strings.startPostingYourJobsText(Get.context!),
                centerAlign: true,
                size: 13,
                minSize: 9,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildNoJobPostedView2() {
    return SizedBox(
      height: MediaQuery.of(Get.context!).size.height.h * 0.6,
      child: Padding(
        padding: EdgeInsets.all(8.0.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Spacer(),
            Padding(
              padding: EdgeInsets.all(12.0.r),
              child: HeadingTextW700(
                text: controller.selectedTabName.value == "Active"
                    ? Strings.noActiveJobsText(Get.context!)
                    : controller.selectedTabName.value == "open"
                        ? Strings.noOpenJobsText(Get.context!)
                        : controller.selectedTabName.value == "completed"
                            ? Strings.noCompleteJobsText(Get.context!)
                            : Strings.noCancelJobsText(Get.context!),
                centerAlign: true,
                size: 22,
                minSize: 18,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildNoLoginView() {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.0.r),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Spacer(),
                SvgPicture.asset("lib/assets/icons/noorderspostedicon.svg",
                    width: MediaQuery.of(Get.context!).size.width.w,
                    height: MediaQuery.of(Get.context!).size.height.h / 7,
                    fit: BoxFit.contain),
                Padding(
                  padding: EdgeInsets.all(12.0.r),
                  child: HeadingTextW600(
                      text: Strings.myJobsText(Get.context!),
                      centerAlign: true,
                      size: 20,
                      minSize: 17),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 12.0.r, right: 12.0.r),
                  child: Headingdescription(
                      text: Strings.pleaseLoginToSeeJobsText(Get.context!),
                      centerAlign: true,
                      size: 13,
                      minSize: 10),
                ),
                Padding(
                  padding:
                      EdgeInsets.only(left: 12.0.r, right: 12.0.r, top: 20.0.r),
                  child: FullWidthButtonPrimary(
                      text: Strings.loginText(Get.context!),
                      fontsize: 15.0,
                      color: MyColors.themeRedColor,
                      onPressed: () {
                        Constants.fromWhere = "SelectServiceScreen";
                        Get.toNamed(AppLinks.login_screen);
                      }),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOrderView(PostedJobDetail job, int index) {
    return GestureDetector(
      onTap: () async {
        try {
          for (final other in controller.postedOrdersList) {
            if (!identical(other, job)) other.isSelected.value = false;
          }
          job.isSelected.value = true;
          var res = await Get.toNamed(AppLinks.orders_details_screen,
              arguments: {'jobId': job.id ?? -1, 'index': index});
          Commons.showProgressDialog(Get.context!);
          controller.updateJobObject(job.id!, index);
        } catch (e) {
          throw Exception(e);
        }
      },
      child: Obx(() {
        return Container(
          margin: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: Get.context!.appColors.whiteColor.withOpacity(0.38),
            borderRadius: BorderRadius.circular(12.r),
            border: job.isSelected.value
                ? Border.all(color: const Color(MyColors.themeRedColor))
                : Border.all(
                    color: const Color(MyColors.darkMidGrayColor)
                        .withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color:
                    Get.context!.appColors.blackColor.withValues(alpha: 0.04),
                blurRadius: 5,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---- Title + Status row ----
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Get.context!.appColors.blackColor
                        .withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Text(
                    job.serviceName ?? "N/A",
                    style: TextStyle(
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins',
                      color: Get.context!.appColors.blackColor,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        job.title ?? "N/A",
                        style: TextStyle(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: Get.context!.appColors.blackColor,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),

                // ---- Service name chip ----

                Padding(
                  padding: const EdgeInsets.only(top: 5.0, bottom: 5),
                  child: Text(
                    job.desc ?? "N/A",
                    textAlign: TextAlign.start,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Get.context!.appColors.blackColor80,
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins',
                      height: 1.45,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Icon(Icons.access_time_rounded,
                        size: 14.r,
                        color: Get.context!.appColors.darkGrayColor),
                    SizedBox(width: 5.w),
                    AutoSizeText(
                        "${Strings.jobPostedat(Get.context!)}: ${Commons.formatDate(job.createdAt ?? "")}",
                        textAlign: TextAlign.start,
                        maxFontSize: 12,
                        minFontSize: 9,
                        style: TextStyle(
                          color: Get.context!.appColors.darkGrayColor,
                          fontSize: 11.sp, // responsive font size
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins',
                        )),
                  ],
                ),
                Obx(() => Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: _statusBadge(job),
                    )),

                // ---- Interested / Chat stats ----
                Obx(() {
                  if (job.tradespersonApplicationsCount == null ||
                      job.tradespersonApplicationsCount!.value == 0) {
                    return const SizedBox();
                  }
                  return Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 10.h, horizontal: 6.w),
                      decoration: BoxDecoration(
                        color: Get.context!.appColors.colorNeutral200
                            .withOpacity(0.35),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                if (job.tradespersonApplicationsCount != null)
                                  HeadingTextW600(
                                    text:
                                        '${job.tradespersonApplicationsCount!.value}',
                                    centerAlign: true,
                                    size: 20,
                                    minSize: 17,
                                  ),
                                Headingdescription(
                                  text: Strings.interested(Get.context!),
                                  centerAlign: true,
                                  size: 13,
                                  minSize: 10,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 1.w,
                            height: 36.h,
                            child: Container(
                                color: Get.context!.appColors.silverColor),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                if (job.inContactTradesmenCount != null)
                                  HeadingTextW600(
                                    text:
                                        '${job.inContactTradesmenCount!.value}',
                                    centerAlign: true,
                                    size: 20,
                                    minSize: 17,
                                  ),
                                Headingdescription(
                                  text: Strings.chatText(Get.context!),
                                  centerAlign: true,
                                  size: 13,
                                  minSize: 10,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                // ---- Send request card ----
                Obx(() {
                  return job.status!.value == "open"
                      ? Padding(
                          padding: EdgeInsets.only(top: 12.h),
                          child: GestureDetector(
                            onTap: () async {
                              Get.toNamed(
                                AppLinks.job_recommendations,
                                arguments: {
                                  'jobId': job.id,
                                  'fromWhere': 'MyOrders',
                                  'index': index,
                                },
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 8.h),
                              decoration: BoxDecoration(
                                color: const Color(MyColors.themeRedColor)
                                    .withValues(alpha: 0.06),
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: const Color(MyColors.themeRedColor)
                                      .withValues(alpha: 0.15),
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.send_to_mobile_outlined,
                                      color: Color(MyColors.themeRedColor),
                                    ),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    Expanded(
                                      child: AutoSizeText(
                                          Strings.sendARequestText(
                                              Get.context!),
                                          minFontSize: 10,
                                          maxFontSize: 13,
                                          maxLines: 2,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                              color:
                                                  Color(MyColors.themeRedColor),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Poppins')),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox();
                }),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _statusBadge(PostedJobDetail job) {
    final status = job.status!.value;

    late Color bgColor;
    late String label;
    late Widget icon;

    switch (status) {
      case "open":
        bgColor = Get.context!.appColors.cardColorSky200;
        label = Strings.openText(Get.context!);
        icon = SvgPicture.asset("lib/assets/icons/inprocessIcon.svg",
            height: 12.h, width: 12.w);
        break;
      case "in_progress":
        bgColor = Get.context!.appColors.cardColorGreenLight;
        label = Strings.inprogressText(Get.context!);
        icon = Lottie.asset(
          'lib/assets/icons/ActiveStatusRipple.json',
          width: 12.w,
          height: 12.h,
          fit: BoxFit.contain,
          repeat: true,
          animate: true,
        );
        break;
      case "cancelled":
        bgColor = Get.context!.appColors.cardcolorOrange200;
        label = Strings.cancelledText(Get.context!);
        icon = SvgPicture.asset("lib/assets/icons/jobCancelledIcon.svg",
            height: 12.h, width: 12.w);
        break;
      default:
        bgColor = Get.context!.appColors.cardColorGreen200;
        label = Strings.completed(Get.context!);
        icon = SvgPicture.asset("lib/assets/icons/completedTickIcon.svg",
            height: 12.h, width: 12.w);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          SizedBox(width: 4.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5.sp,
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
              color: Get.context!.appColors.blackColor80,
            ),
          ),
        ],
      ),
    );
  }
}

class _PinnedHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  _PinnedHeaderDelegate({required this.height, required this.child});

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _PinnedHeaderDelegate oldDelegate) {
    return oldDelegate.height != height || oldDelegate.child != child;
  }
}

class ProfileSection extends StatefulWidget {
  final String isLoggedin;
  const ProfileSection({super.key, required this.isLoggedin});

  @override
  State<ProfileSection> createState() => _ProfileSectionState();
}

class _ProfileSectionState extends State<ProfileSection> {
  bool isLoading = true.obs();
  String selectedTabName = "all";
  // final PostedOrdersController controller = Get.put(PostedOrdersController());
  final ImagePicker _picker = ImagePicker();
  late SharedPreferences _prefs;
  String imageUrl = "";
  String userName = "";
  String userEmail = "";
  ProfileController controller = Get.put(ProfileController());
  File? _selectedImage;

  Future<void> _pickImage() async {
    // ✅ Show options bottom sheet first
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt,
                    color: Color(MyColors.themeRedColor)),
                title: Text(Strings.cameraText(context)),
                onTap: () {
                  Get.back();
                  _pickImageFromSource(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library,
                    color: Color(MyColors.themeRedColor)),
                title: Text(Strings.galleryText(context)), // add this string
                onTap: () {
                  Get.back(); // close bottom sheet
                  _pickImageFromSource(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImageFromSource(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
        source: source, maxHeight: 1024, maxWidth: 1024, imageQuality: 70);

    if (pickedFile == null) {
      Fluttertoast.showToast(
          msg: Strings.somethingWentWrongPickingImages(context));
      return;
    }

    setState(() {
      _selectedImage = File(pickedFile.path);
    });
    Commons.showProgressDialog(context);
    bool res =
        await controller.pleaseUpdateProfileImage(_selectedImage!, context);
    if (res) {
      Commons.hideProgressDialog();
      getProfileImage();
    } else {
      Commons.hideProgressDialog();
    }
  }

  void checkIsLoggedIn() async {
    if (widget.isLoggedin == "loggedOut") {
      setState(() {
        isLoading = false.obs();
      });
    } else {
      setState(() {
        isLoading = false.obs();
      });
      _prefs = await SharedPreferences.getInstance();
      getProfileImage();
      updateNameValue();
    }
  }

  @override
  void initState() {
    super.initState();
    checkIsLoggedIn();
  }

  @override
  Widget build(BuildContext context) {
    // bottom: false so the page extends under the floating iOS nav bar;
    // the scroll view adds that space back as padding instead.
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return SafeArea(
      bottom: false,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Get.context!.appColors.whiteColor,
        body: Padding(
          padding: EdgeInsets.all(8.0.r),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Column(
              children: [
                widget.isLoggedin == "loggedOut"
                    ? _buildNoLoginView()
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? _buildImageView()
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: HeadingTextW600(
                            text: userName,
                            centerAlign: true,
                            size: 17,
                            minSize: 14),
                      )
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Container(
                        decoration: BoxDecoration(
                          color: Get.context!.appColors.lightGrayColor
                              .withOpacity(0.4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(5),
                        child: AutoSizeText(userEmail,
                            minFontSize: 10,
                            maxFontSize: 13,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Get.context!.appColors.blackColor
                                    .withOpacity(0.87),
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Poppins')),
                      )
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? SizedBox(
                        height: 20.h,
                      )
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: 12.0.r, top: 8.0.h, bottom: 8.0.h),
                          child: HeadingTextW600(
                              text: Strings.account(context),
                              centerAlign: false,
                              size: 16,
                              minSize: 13),
                        ))
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Padding(
                        padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                        child: ProfileInfoCard(
                          icon: "lib/assets/icons/contactInfoIcon.svg",
                          text: Strings.contactInformation(context),
                          onPressed: () async {
                            try {
                              await Get.to(
                                const ContactInformationScreen(),
                              );
                              updateNameValue();
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                        ),
                      )
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Padding(
                        padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                        child: ProfileInfoCard(
                          icon: "lib/assets/icons/manageAccountIcon.svg",
                          text: Strings.manageAccount(context),
                          onPressed: () {
                            try {
                              Get.toNamed(AppLinks.manage_account_screen);
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                        ),
                      )
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: 12.0.r, top: 8.0.h, bottom: 8.0.h),
                          child: HeadingTextW600(
                              text: Strings.settingsText(context),
                              centerAlign: false,
                              size: 16,
                              minSize: 13),
                        ))
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Padding(
                        padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                        child: ProfileInfoCard(
                          icon: "lib/assets/icons/bellIcon.svg",
                          text: Strings.notifications(context),
                          onPressed: () {
                            try {
                              // final tc = Get.find<ThemeController>();
                              // tc.toggleTheme();
                              Get.toNamed(AppLinks.notification_setting_screen);
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                        ),
                      )
                    : const SizedBox(),
                widget.isLoggedin != "loggedOut"
                    ? Padding(
                        padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                        child: ProfileInfoCard(
                          icon: "lib/assets/icons/languageIcon.svg",
                          text: Strings.languageText(context),
                          onPressed: () {
                            try {
                              Get.toNamed(AppLinks.change_language_screen);
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                        ),
                      )
                    : const SizedBox(),
                Padding(
                  padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                  child: ProfileInfoCard(
                    icon: "lib/assets/icons/languageIcon.svg",
                    text: Strings.themeText(context),
                    onPressed: () {
                      try {
                        Get.toNamed(AppLinks.change_theme_screen);
                      } catch (e) {
                        throw Exception(e);
                      }
                    },
                  ),
                ),
                Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 12.0.r, top: 8.0.h, bottom: 8.0.h),
                      child: HeadingTextW600(
                          text: Strings.help(context),
                          centerAlign: false,
                          size: 16,
                          minSize: 13),
                    )),
                Padding(
                  padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                  child: ProfileInfoCard(
                    icon: "lib/assets/icons/supportcentreIcon.svg",
                    text: Strings.supportCenter(context),
                    onPressed: () {
                      try {
                        Get.toNamed(AppLinks.support_centre);
                      } catch (e) {
                        throw Exception(e);
                      }
                    },
                  ),
                ),
                Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 12.0.r, top: 8.0.h, bottom: 8.0.h),
                      child: HeadingTextW600(
                          text: Strings.auftragText(context),
                          centerAlign: false,
                          size: 16,
                          minSize: 13),
                    )),
                Padding(
                  padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                  child: ProfileInfoCard(
                    icon: "lib/assets/icons/bookIcon.svg",
                    text: Strings.legalText(context),
                    onPressed: () {
                      try {
                        Get.toNamed(AppLinks.legal_guides_screen);
                      } catch (e) {
                        throw Exception(e);
                      }
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8.0.r, right: 8.0.r),
                  child: ProfileInfoCard(
                    icon: "lib/assets/icons/update.svg",
                    text: Strings.updateText(context),
                    onPressed: () {
                      try {
                        Get.to(() => const CheckUpdateScreen());
                      } catch (e) {
                        throw Exception(e);
                      }
                    },
                  ),
                ),
                widget.isLoggedin == "loggedOut"
                    ? const SizedBox()
                    : Padding(
                        padding: EdgeInsets.all(12.0.r),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: () async {
                              try {
                                Commons.logoutUser(false);
                              } catch (e) {
                                throw Exception(e);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.all(12.0.r),
                              elevation: 0,
                              backgroundColor:
                                  const Color(MyColors.themeRedColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    8), // Optional rounded corners
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  "lib/assets/icons/logoutIcon.svg",
                                  height: 22.h,
                                  width: 22.w,
                                ),
                                SizedBox(width: 8.r),
                                Padding(
                                  padding: EdgeInsets.only(left: 6.0.r),
                                  child: Text(
                                    Strings.logoutText(context),
                                    style: TextStyle(
                                      fontSize: 16
                                          .sp, // Adjust font size to fit inside
                                      color: Colors.white, // Text color
                                    ),
                                    textAlign: TextAlign.center,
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
      ),
    );
  }

  Widget _buildNoLoginView() {
    return Padding(
      padding: EdgeInsets.all(12.0.r),
      child: Card(
        elevation: 0,
        color: Get.context!.appColors.whiteColor,
        child: Padding(
          padding: EdgeInsets.all(12.0.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                "lib/assets/icons/noProfileIcon.svg",
                fit: BoxFit.contain,
                width: 50.w,
                height: 50.h,
              ),
              Padding(
                padding: EdgeInsets.all(8.0.r),
                child: HeadingTextW500(
                    text: Strings.pleaseLoginToSeeprofileText(Get.context!),
                    centerAlign: true,
                    size: 16,
                    minSize: 13),
              ),
              Padding(
                padding: EdgeInsets.all(12.0.r),
                child: FullWidthElevatedButton(
                    text: Strings.loginText(Get.context!),
                    color: MyColors.themeRedColor,
                    onPressed: () {
                      Constants.fromWhere = "SelectServiceScreen";
                      Get.toNamed(AppLinks.login_screen);
                    },
                    textColor: MyColors.whiteColor),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageView() {
    return Stack(
      children: [
        Padding(
            padding: EdgeInsets.all(6.0.r),
            child: SizedBox(
                height: 96.h,
                width: 96.w,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        height: 90.h,
                        width: 90.w,
                        child: imageUrl.isNotEmpty
                            ? ClipOval(
                                child: CachedNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.cover,
                                errorWidget: (context, url, error) =>
                                    SvgPicture.asset(
                                  "lib/assets/images/tradesmenplaceholdericon.svg",
                                  fit: BoxFit.cover,
                                  height: 100.h,
                                  width: 110.w,
                                ),
                              ))
                            : _selectedImage != null
                                ? Image.file(_selectedImage!,
                                    width: 100.w,
                                    height: 110.h,
                                    fit: BoxFit.cover)
                                : CircleAvatar(
                                    radius: 50,
                                    backgroundColor:
                                        const Color.fromARGB(255, 18, 125, 232),
                                    child: Text(
                                      userName.isNotEmpty
                                          ? userName[0].toUpperCase()
                                          : '?',
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.whiteColor,
                                        fontSize: 50 * 0.9,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Poppins',
                                      ),
                                    ),
                                  ),
                      ),
                    ),
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: GestureDetector(
                        onTap: () {
                          try {
                            _pickImage();
                          } catch (e) {
                            throw Exception(e);
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: SvgPicture.asset(
                            "lib/assets/icons/uploadImageicon.svg",
                            fit: BoxFit.cover,
                            height: 20.h,
                            width: 20.w,
                          ),
                        ),
                      ),
                    )
                  ],
                ))),
      ],
    );
  }

  Future<void> updateNameValue() async {
    userName = _prefs.getString('name') ?? "";
    userEmail = _prefs.getString('email') ?? "";
    setState(() {});
  }

  Future<void> getProfileImage() async {
    imageUrl = _prefs.getString('profile_img') ?? "";
    _selectedImage = null;
    if (mounted) {
      setState(() {});
    }
  }
}
