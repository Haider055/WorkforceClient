import 'dart:math';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:workforceclientapp/Controllers/PostedOrderDetailsController.dart';
import 'package:workforceclientapp/Models/PostedJobAnswers.dart';
import 'package:workforceclientapp/Models/TradesmenRequest.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/screens/Chat/ConversationScreen.dart';
import 'package:workforceclientapp/views/screens/JobRecommendations/TradesmenDetailScreen.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthElevatedButton.dart';
import 'package:workforceclientapp/views/widgets/FullWidthOutlineButton.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW500.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW700.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:lottie/lottie.dart' as lottie;
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class OrdersDetailsScreen extends GetView<PostedOrderDetailsController> {
  const OrdersDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          // Get.back(result: "back");
        }
      },
      child: Obx(() {
        return Scaffold(
          backgroundColor: Get.context!.appColors.whiteColor,
          appBar: AppBar(
            leadingWidth: MediaQuery.of(context).size.width.w,
            leading: Container(
              decoration: BoxDecoration(
                color: Get.context!.appColors.whiteColor,
                border: Border(
                  bottom: BorderSide(
                      color: Get.context!.appColors.blackColor.withOpacity(0.5),
                      width: 0.2),
                ),
              ),
              child: Center(
                child: Stack(
                  children: [
                    Center(
                        child: HeadingTextW600(
                      text: Strings.jobDetailText(context),
                      centerAlign: false,
                      size: 19,
                      minSize: 16,
                    )),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(left: 12.0.w),
                        child: const Align(
                            alignment: Alignment.centerLeft,
                            child: Icon(Icons.arrow_back_ios)),
                      ),
                    ),
                    Obx(() {
                      return controller.isLoading.value
                          ? const SizedBox()
                          : controller.postedJobDetail.status!.value ==
                                      "cancelled" ||
                                  controller.postedJobDetail.status!.value ==
                                      "completed" ||
                                  controller.postedJobDetail.status!.value ==
                                      'in_progress'
                              ? const SizedBox()
                              : Positioned(
                                  right: 0,
                                  child: PopupMenuButton<int>(
                                    color:
                                        Get.context!.appColors.cardBlueColor50,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    onSelected: (value) {
                                      if (value == 0) {
                                        try {
                                          Get.toNamed(
                                            AppLinks.end_the_order_screen,
                                            arguments: {
                                              'jobId':
                                                  controller.postedJobDetail.id,
                                            },
                                          );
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
                                            SvgPicture.asset(
                                              "lib/assets/icons/cancelRedIcon.svg",
                                              fit: BoxFit.contain,
                                              height: 18.h,
                                              width: 18.w,
                                            ),
                                            SizedBox(width: 10.w),
                                            Text(Strings.cancelJobText(context),
                                                style: const TextStyle(
                                                    color: Color(MyColors
                                                        .themeRedColor))),
                                          ],
                                        ),
                                      ),
                                    ],
                                    icon: const Icon(Icons.more_vert),
                                  ),
                                );
                    }),
                  ],
                ),
              ),
            ),
          ),
          body: controller.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(MyColors.themeRedColor),
                  ),
                )
              : SafeArea(
                  child: Column(
                    children: [
                      // Padding(
                      //   padding: EdgeInsets.only(left: 28.0.w, top: 12.0.h),
                      //   child: SingleChildScrollView(
                      //     scrollDirection: Axis.horizontal,
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       children: [
                      //         GestureDetector(
                      //           onTap: () {
                      //             controller.chatTabColor.value =
                      //                 MyColors.silverColor;
                      //             controller.recommendedTabColor.value =
                      //                 MyColors.silverColor;
                      //             controller.tradesmenTabColor.value =
                      //                 MyColors.silverColor;
                      //             controller.orderDetailTabColor.value =
                      //                 MyColors.themeRedColor;
                      //             controller.selectedTabName.value =
                      //                 "orderDetail";
                      //           },
                      //           child: Column(
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               Text(Strings.orderDetail(Get.context!),
                      //                   textAlign: TextAlign.start,
                      //                   style: TextStyle(
                      //                       color: Color(controller
                      //                           .orderDetailTabColor.value),
                      //                       fontSize: 15.sp,
                      //                       fontWeight: FontWeight.w500,
                      //                       fontFamily: 'Poppins')),
                      //               SizedBox(
                      //                 height: 8.h,
                      //               ),
                      //               controller.selectedTabName.value ==
                      //                       "orderDetail"
                      //                   ? Container(
                      //                       width: 70.w, // Thin line
                      //                       height: 2
                      //                           .h, // Adjust height as needed
                      //                       color: Color(controller
                      //                           .orderDetailTabColor
                      //                           .value), // Red color
                      //                     )
                      //                   : const SizedBox(),
                      //             ],
                      //           ),
                      //         ),
                      //         SizedBox(width: 25.w),
                      //         GestureDetector(
                      //           onTap: () {
                      //             controller.chatTabColor.value =
                      //                 MyColors.silverColor;
                      //             controller.recommendedTabColor.value =
                      //                 MyColors.silverColor;
                      //             controller.tradesmenTabColor.value =
                      //                 MyColors.themeRedColor;
                      //             controller.orderDetailTabColor.value =
                      //                 MyColors.silverColor;
                      //             controller.selectedTabName.value =
                      //                 "tradesmen";
                      //           },
                      //           child: Column(
                      //             children: [
                      //               Text(Strings.tradesman(Get.context!),
                      //                   textAlign: TextAlign.start,
                      //                   style: TextStyle(
                      //                       color: Color(controller
                      //                           .tradesmenTabColor.value),
                      //                       fontSize: 15.sp,
                      //                       fontWeight: FontWeight.w500,
                      //                       fontFamily: 'Poppins')),
                      //               SizedBox(
                      //                 height: 8.h,
                      //               ),
                      //               controller.selectedTabName.value ==
                      //                       "tradesmen"
                      //                   ? Container(
                      //                       width: 70.w, // Thin line
                      //                       height: 2
                      //                           .h, // Adjust height as needed
                      //                       color: Color(controller
                      //                           .tradesmenTabColor
                      //                           .value), // Red color
                      //                     )
                      //                   : const SizedBox(),
                      //             ],
                      //           ),
                      //         ),
                      //         SizedBox(width: 25.w),
                      //         SizedBox(width: 25.w),
                      //         SizedBox(width: 30.w),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      Expanded(
                        child: DefaultTabController(
                          length: 2,
                          child: Column(
                            children: [
                              Container(
                                height: 48.h,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 14.w, vertical: 8.h),
                                padding: EdgeInsets.all(4.r),
                                decoration: BoxDecoration(
                                  color:
                                      Get.context!.appColors.cardGrayColor100,
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                                child: TabBar(
                                  indicator: BoxDecoration(
                                    color: const Color(MyColors.themeRedColor),
                                    borderRadius: BorderRadius.circular(11.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            const Color(MyColors.themeRedColor)
                                                .withValues(alpha: 0.25),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  indicatorSize: TabBarIndicatorSize.tab,
                                  dividerColor: Colors.transparent,
                                  labelColor: Get.context!.appColors.whiteColor,
                                  unselectedLabelColor:
                                      Get.context!.appColors.darkGrayColor,
                                  labelStyle: TextStyle(
                                    fontSize: 13.5.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                  ),
                                  unselectedLabelStyle: TextStyle(
                                    fontSize: 13.5.sp,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                  ),
                                  tabs: [
                                    Tab(
                                        text: Strings.jobDetailText(
                                            Get.context!)),
                                    Tab(text: Strings.tradesman(Get.context!)),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: TabBarView(
                                  children: [
                                    // Tab 1: Order Detail
                                    orderDetailsView(),

                                    // Tab 2: Tradesman
                                    tradesmanSection(),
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
        );
      }),
    );
  }

  Widget _buildNoTradesmenView() {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Spacer(),
          Image.asset("lib/assets/images/nointerstedtradesmenimage.png",
              width: MediaQuery.of(Get.context!).size.width.w,
              height: MediaQuery.of(Get.context!).size.height.h / 5,
              fit: BoxFit.contain),
          Padding(
            padding: EdgeInsets.all(12.0.r),
            child: HeadingTextW700(
                text: Strings.nointerestedTradesmanText(Get.context!),
                centerAlign: true,
                size: 22,
                minSize: 18),
          ),
          Padding(
            padding: EdgeInsets.only(left: 12.0.w, right: 12.0.w),
            child: Headingdescription(
                text:
                    Strings.nointerestedTradesmanDescriptionText(Get.context!),
                centerAlign: true,
                size: 13,
                minSize: 10),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _jobAnswersView(PostedJobAnswers postedJobAnswers) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 12.0.h),
        HeadingTextW500(
            text: postedJobAnswers.question!.question ?? "N/A",
            centerAlign: false,
            size: 14,
            minSize: 11),
        SizedBox(height: 10.0.h),
        Headingdescription(
            text: postedJobAnswers.answer ?? "N/A",
            centerAlign: false,
            size: 14,
            minSize: 11),
        SizedBox(height: 7.0.h),
        postedJobAnswers.id == controller.postedJobDetail.jobAnswers!.last.id
            ? const SizedBox()
            : Container(
                height: 0.5.h,
                color: Get.context!.appColors.lightGrayColor,
              )
      ],
    );
  }

  Widget _jobPhotosView(String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(6.0.r),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: SizedBox(
                      height: 95.h,
                      width: 82.w,
                      child: CachedNetworkImage(
                        imageUrl: url,
                        fit: BoxFit.fill,
                        errorWidget: (context, url, error) => SvgPicture.asset(
                          "lib/assets/images/tradesmenplaceholdericon.svg",
                          fit: BoxFit.cover,
                          height: 95.h,
                          width: 82.w,
                        ),
                      ))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _jobContactView() {
    return Obx(() {
      final status = controller.postedJobDetail.status!.value;
      if (status != "completed" && status != "in_progress") {
        return const SizedBox();
      }
      if (controller.loadingJobContact.value) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: const Center(
            child: CircularProgressIndicator(
              color: Color(MyColors.themeRedColor),
            ),
          ),
        );
      }
      final contact = controller.jobContact.value;
      final tradesman = contact?.tradesman;
      if (tradesman == null) return const SizedBox();
      final review = status == "completed" ? contact!.tradesmanReview : null;

      return Padding(
        padding: EdgeInsets.only(left: 14.0.w, right: 14.0.w, bottom: 4.0.h),
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0.r),
          ),
          color: Get.context!.appColors.cardGrayColor200,
          child: Padding(
            padding: EdgeInsets.all(16.0.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      "lib/assets/icons/interestedtradesmenLogo.svg",
                      height: 16.h,
                      width: 16.w,
                    ),
                    SizedBox(width: 8.w),
                    HeadingTextW500(
                      text: Strings.hiredTradesmanText(Get.context!),
                      centerAlign: false,
                      size: 14,
                      minSize: 11,
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24.r,
                      backgroundColor: Get.context!.appColors.silverColor,
                      backgroundImage: tradesman.profileImg != null
                          ? NetworkImage(tradesman.profileImg!)
                          : null,
                      child: tradesman.profileImg == null
                          ? Icon(Icons.person,
                              color: Get.context!.appColors.whiteColor)
                          : null,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: () {
                                    try {
                                      Get.toNamed(
                                          AppLinks.tradesmen_detail_screen,
                                          arguments: {
                                            'tradesmenId': tradesman.id ?? "-1"
                                          });
                                    } catch (e) {
                                      throw Exception(e);
                                    }
                                  },
                                  child: Text(
                                    tradesman.companyName != null &&
                                            tradesman.companyName!.isNotEmpty
                                        ? tradesman.companyName!
                                        : tradesman.name ?? 'N/A',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Poppins',
                                      color: Get.context!.appColors.blackColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (tradesman.memberSince != null)
                            Text(
                              "${Strings.memberSinceText(Get.context!)} ${tradesman.memberSince}",
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontFamily: 'Poppins',
                                color: Get.context!.appColors.darkGrayColor,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (review != null) ...[
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Divider(
                        height: 1, color: Get.context!.appColors.silverColor),
                  ),
                  HeadingTextW500(
                    text: Strings.reviews(Get.context!),
                    centerAlign: false,
                    size: 14,
                    minSize: 11,
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      RatingBarIndicator(
                        rating: (review.rating.value ?? 0).toDouble(),
                        itemCount: 5,
                        itemSize: 16.r,
                        itemPadding: EdgeInsets.only(right: 2.w),
                        itemBuilder: (context, _) => const Icon(
                            Icons.star_rounded,
                            color: Color(MyColors.themeRedColor)),
                      ),
                      SizedBox(width: 8.w),
                      Flexible(
                        child: Text(
                          "${Strings.reviewedOn(Get.context!)} ${TradesmenDetailScreen.formatDate(review.createdAt.value)}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5.sp,
                            fontFamily: 'Poppins',
                            color: Get.context!.appColors.darkGrayColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  if ((review.comment.value ?? "").trim().isNotEmpty) ...[
                    Text(
                      review.comment.value ?? "",
                      style: TextStyle(
                        fontSize: 13.sp,
                        height: 1.5,
                        fontFamily: 'Poppins',
                        color: Get.context!.appColors.blackColor,
                      ),
                    ),
                  ],
                ],
                controller.postedJobDetail.status!.value == 'in_progress'
                    ? Padding(
                        padding:
                            EdgeInsets.only(top: 18.0.h, left: 8.w, right: 8.w),
                        child: SizedBox(
                          height: 37.h,
                          width: MediaQuery.of(Get.context!).size.width.w,
                          child: ElevatedButton(
                            onPressed: () async {
                              _confirmAndComplete();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(MyColors.themeRedColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            child: Text(
                              Strings.markAsCompleteText(Get.context!),
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox(),
                (status == "completed" && (review == null))
                    ? Column(
                        children: [
                          SizedBox(height: 12.h),
                          FullWidthElevatedButton(
                            text: Strings.giveReview(Get.context!),
                            color: MyColors.themeRedColor,
                            textColor: MyColors.whiteColor,
                            onPressed: () async {
                              if (review == null) {
                                Get.toNamed(AppLinks.review_screen, arguments: {
                                  'jobPostingId': controller.jobId.value,
                                  'tradesmenId': tradesman.id,
                                });
                              }
                            },
                          ),
                        ],
                      )
                    : const SizedBox(),
              ],
            ),
          ),
        ),
      );
    });
  }

  // Future<bool> updateReviewDialog({
  //   required int jobPostingId,
  //   required int revieweeId,
  //   required int id,
  //   required int rating,
  //   required String comment,
  // }) async {
  //   int updatedRating = rating;
  //   String updatedComment = comment;

  //   final bool? confirmed = await showDialog<bool>(
  //     context: Get.context!,
  //     barrierDismissible: true,
  //     builder: (dialogContext) => Dialog(
  //       backgroundColor: Colors.white,
  //       insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
  //       shape:
  //           RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
  //       child: SingleChildScrollView(
  //         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text(
  //               Strings.howwouldYourateTradesmenText(dialogContext),
  //               textAlign: TextAlign.center,
  //               style: TextStyle(
  //                 fontSize: 17.sp,
  //                 fontWeight: FontWeight.w600,
  //                 fontFamily: 'Poppins',
  //                 color: const Color(MyColors.blackColor),
  //               ),
  //             ),
  //             SizedBox(height: 10.h),
  //             Text(
  //               Strings.howyourExperiencewithtradesman(dialogContext),
  //               textAlign: TextAlign.center,
  //               style: TextStyle(
  //                 fontSize: 14.sp,
  //                 fontFamily: 'Poppins',
  //                 color: const Color(MyColors.darkGrayColor),
  //                 height: 1.4,
  //               ),
  //             ),
  //             SizedBox(height: 16.h),
  //             RatingBar.builder(
  //               initialRating: updatedRating.toDouble(),
  //               minRating: 1,
  //               direction: Axis.horizontal,
  //               allowHalfRating: false,
  //               itemCount: 5,
  //               glowColor: Colors.amber,
  //               itemSize: 40.r,
  //               itemPadding: EdgeInsets.symmetric(horizontal: 2.0.r),
  //               itemBuilder: (context, _) => const Icon(
  //                 Icons.star,
  //                 color: Color(MyColors.infoYellowColor),
  //               ),
  //               onRatingUpdate: (value) => updatedRating = value.toInt(),
  //             ),
  //             SizedBox(height: 16.h),
  //             TextField(
  //               maxLines: 4,
  //               onChanged: (value) => updatedComment = value,
  //               cursorColor: const Color(MyColors.themeRedColor),
  //               decoration: InputDecoration(
  //                 hintText: Strings.pleaseExplaininyourownWords(dialogContext),
  //                 hintStyle: TextStyle(
  //                   fontSize: 14.sp,
  //                   color: const Color(MyColors.midGrayColor),
  //                   fontWeight: FontWeight.w400,
  //                 ),
  //                 fillColor: const Color(MyColors.whiteColor),
  //                 filled: true,
  //                 focusedBorder: OutlineInputBorder(
  //                   borderRadius: BorderRadius.circular(9.0.r),
  //                   borderSide:
  //                       const BorderSide(color: Color(MyColors.lightGrayColor)),
  //                 ),
  //                 border: OutlineInputBorder(
  //                   borderRadius: BorderRadius.circular(9.0.r),
  //                   borderSide:
  //                       const BorderSide(color: Color(MyColors.lightGrayColor)),
  //                 ),
  //               ),
  //             ),
  //             SizedBox(height: 24.h),
  //             Row(
  //               children: [
  //                 Expanded(
  //                   child: FullWidthOutlineButton(
  //                     text: Strings.cancelText(dialogContext),
  //                     fontsize: 14,
  //                     color: MyColors.colorNeutral700,
  //                     onPressed: () => Navigator.of(dialogContext).pop(false),
  //                   ),
  //                 ),
  //                 SizedBox(width: 12.w),
  //                 Expanded(
  //                   child: FullWidthButtonPrimary(
  //                     text: Strings.giveReview(dialogContext),
  //                     fontsize: 14,
  //                     color: MyColors.themeRedColor,
  //                     onPressed: () {
  //                       if (updatedRating == 0) {
  //                         Fluttertoast.showToast(
  //                             msg: Strings.pleaseGiveSomeRatingText(
  //                                 dialogContext));
  //                         return;
  //                       }
  //                       if (updatedComment.isEmpty) {
  //                         Fluttertoast.showToast(
  //                             msg: Strings.reviewCannotbeemptyText(
  //                                 dialogContext));
  //                         return;
  //                       }
  //                       Navigator.of(dialogContext).pop(true);
  //                     },
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );

  //   if (confirmed != true) return false;

  //   Commons.showProgressDialog(Get.context!);
  //   var res = await controller.pleaseUpdateReview(
  //       id, updatedComment, jobPostingId, revieweeId, updatedRating);
  //   Commons.hideProgressDialog();
  //   if (res) {
  //     controller.jobContact.value!.tradesmanReview!.comment.value =
  //         updatedComment;
  //     controller.jobContact.value!.tradesmanReview!.rating.value =
  //         updatedRating;
  //   }
  //   return true;
  // }

  Widget orderDetailsView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
                top: 20.0.h, bottom: 7.0.h, left: 18.w, right: 18.w),
            child: HeadingTextW600(
                text: controller.postedJobDetail.serviceName ?? "N/A",
                centerAlign: false,
                size: 17,
                minSize: 14),
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.0.w, top: 4.0.h),
            child: Align(
              alignment: Alignment.topLeft,
              child: Card(
                elevation: 0,
                color: controller.postedJobDetail.status!.value == "open"
                    ? Get.context!.appColors.cardColorSky200
                    : controller.postedJobDetail.status!.value == "in_progress"
                        ? Get.context!.appColors.cardColorGreenLight
                        : controller.postedJobDetail.status!.value ==
                                "cancelled"
                            ? Get.context!.appColors.cardcolorOrange200
                            : Get.context!.appColors.cardColorGreen200,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r)),
                child: Padding(
                  padding: EdgeInsets.all(5.0.r),
                  child: controller.postedJobDetail.status!.value == "open"
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                                "lib/assets/icons/inprocessIcon.svg",
                                height: 14.0.h,
                                width: 14.0.w),
                            SizedBox(
                              width: 6.0.w,
                            ),
                            Headingdescription(
                                text: Strings.openText(Get.context!),
                                centerAlign: false,
                                size: 12,
                                minSize: 9)
                          ],
                        )
                      : controller.postedJobDetail.status!.value ==
                              "in_progress"
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                lottie.Lottie.asset(
                                  'lib/assets/icons/ActiveStatusRipple.json',
                                  width: 14.w,
                                  height: 14.h,
                                  fit: BoxFit.contain,
                                  repeat: true,
                                  animate: true,
                                ),
                                SizedBox(
                                  width: 6.0.w,
                                ),
                                Headingdescription(
                                    text: Strings.inprogressText(Get.context!),
                                    centerAlign: false,
                                    size: 12,
                                    minSize: 9)
                              ],
                            )
                          : controller.postedJobDetail.status!.value ==
                                  "cancelled"
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(
                                        "lib/assets/icons/jobCancelledIcon.svg",
                                        height: 14.0.h,
                                        width: 14.0.w),
                                    SizedBox(
                                      width: 6.0.w,
                                    ),
                                    Headingdescription(
                                        text:
                                            Strings.cancelledText(Get.context!),
                                        centerAlign: false,
                                        size: 12,
                                        minSize: 9)
                                  ],
                                )
                              : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(
                                        "lib/assets/icons/completedTickIcon.svg",
                                        height: 14.0.h,
                                        width: 14.0.w),
                                    SizedBox(
                                      width: 6.0.w,
                                    ),
                                    Headingdescription(
                                        text: Strings.completed(Get.context!),
                                        centerAlign: false,
                                        size: 12,
                                        minSize: 9)
                                  ],
                                ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 18.0.w),
              child: AutoSizeText(
                  "${Strings.jobPostedat(Get.context!)}: ${formatDates(controller.postedJobDetail.createdAt ?? "")}",
                  textAlign: TextAlign.start,
                  maxFontSize: 12,
                  minFontSize: 10,
                  style: TextStyle(
                    color: Get.context!.appColors.blackColor80,
                    fontSize: 12.sp, // responsive font size
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Poppins',
                  )),
            ),
          ),
          controller.postedJobDetail.status!.value == 'completed'
              ? SizedBox(
                  width: 170.w,
                  height: 170.h,
                  child: Center(
                    child: lottie.Lottie.asset(
                      'lib/assets/icons/auftragnow_completed_contract.json',
                      width: 170.w,
                      height: 170.h,
                      fit: BoxFit.contain,
                      repeat: true,
                      animate: true,
                    ),
                  ),
                )
              : controller.postedJobDetail.status!.value == 'in_progress'
                  ? SizedBox(
                      width: 170.w,
                      height: 170.h,
                      child: Center(
                        child: lottie.Lottie.asset(
                          'lib/assets/icons/auftragnow_running_contract.json',
                          width: 170.w,
                          height: 170.h,
                          fit: BoxFit.contain,
                          repeat: true,
                          animate: true,
                        ),
                      ),
                    )
                  : const SizedBox(),
          controller.postedJobDetail.status!.value == 'completed'
              ? Column(children: [
                  HeadingTextW600(
                      text: Strings.contractCompleted(Get.context!),
                      centerAlign: false,
                      size: 16,
                      minSize: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AutoSizeText(
                        controller.jobContact.value == null
                            ? ""
                            : formatDates(controller.postedJobDetail.startedAt),
                        maxFontSize: 13,
                        minFontSize: 9,
                        maxLines: 1,
                        style: const TextStyle(),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 8.0.w, right: 8.0.w),
                        child: Container(
                          width: 14.w,
                          height: 2,
                          color: Get.context!.appColors.blackColor
                              .withOpacity(0.38),
                        ),
                      ),
                      AutoSizeText(
                        controller.jobContact.value == null
                            ? ""
                            : formatDates(
                                controller.postedJobDetail.completedAt),
                        maxFontSize: 13,
                        minFontSize: 9,
                        maxLines: 1,
                        style: const TextStyle(),
                      ),
                    ],
                  ),
                ])
              : controller.postedJobDetail.status!.value == 'in_progress'
                  ? Column(
                      children: [
                        HeadingTextW600(
                            text: Strings.contractInProgress(Get.context!),
                            centerAlign: false,
                            size: 16,
                            minSize: 12),
                        AutoSizeText(
                          controller.jobContact.value == null
                              ? ""
                              : "${Strings.dated(Get.context!)}: ${formatDates(controller.postedJobDetail.startedAt ?? '')}",
                          maxFontSize: 14,
                          minFontSize: 9,
                          maxLines: 1,
                          style: const TextStyle(),
                        ),
                      ],
                    )
                  : const SizedBox(),
          controller.postedJobDetail.status!.value == 'completed' ||
                  controller.postedJobDetail.status!.value == 'in_progress'
              ? const SizedBox(
                  height: 15,
                )
              : const SizedBox(),
          _jobContactView(),
          Obx(() {
            return (controller.postedJobDetail.status!.value == "completed" ||
                    controller.postedJobDetail.status!.value == 'in_progress')
                ? const SizedBox()
                : controller.loadingInterestedTradesmen.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeRedColor),
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.only(left: 14.0.w, right: 14.0.w),
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0.r),
                          ),
                          color: Get.context!.appColors.cardGrayColor100,
                          child: Padding(
                            padding: EdgeInsets.all(8.0.r),
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.all(8.0.r),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        "lib/assets/icons/interestedtradesmenLogo.svg",
                                        height: 16.h,
                                        width: 16.w,
                                      ),
                                      SizedBox(width: 8.w),
                                      HeadingTextW500(
                                        text: Strings.interestedTradesman(
                                            Get.context!),
                                        centerAlign: false,
                                        size: 14,
                                        minSize: 11,
                                      ),
                                    ],
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                        left: 8.0.w, right: 8.0.w),
                                    child: RichText(
                                      maxLines: 2,
                                      softWrap: false,
                                      overflow: TextOverflow.ellipsis,
                                      text: TextSpan(
                                        text: Strings.youGot(Get.context!),
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          color:
                                              Get.context!.appColors.blackColor,
                                          fontSize: 14.sp,
                                        ),
                                        children: [
                                          TextSpan(
                                            text:
                                                " ${controller.postedJobDetail.tradespersonApplicationsCount ?? "0"} ",
                                            style: TextStyle(
                                              color: const Color(
                                                  MyColors.themeRedColor),
                                              fontFamily: 'Poppins',
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                Strings.pickTheBestAndStartWork(
                                                    Get.context!),
                                            style: TextStyle(
                                              color: Get.context!.appColors
                                                  .blackColor,
                                              fontFamily: 'Poppins',
                                              fontSize: 14.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                GridView.builder(
                                  padding: EdgeInsets.all(8.r),
                                  itemCount: controller.tradesmenImages.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 8,
                                    crossAxisSpacing: 5,
                                    mainAxisSpacing: 5,
                                  ),
                                  itemBuilder: (context, index) {
                                    return CircleAvatar(
                                      radius: 33.r,
                                      backgroundImage: NetworkImage(
                                          controller.tradesmenImages[index]),
                                    );
                                  },
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                ),
                                Builder(builder: (tabContext) {
                                  return Padding(
                                    padding: EdgeInsets.all(4.0.r),
                                    child: FullWidthElevatedButton(
                                      text: Strings.interestedTradesman(
                                          Get.context!),
                                      color: MyColors.themeRedColor,
                                      onPressed: () {
                                        try {
                                          DefaultTabController.of(tabContext)
                                              .animateTo(1);
                                          controller.chatTabColor.value =
                                              MyColors.silverColor;
                                          controller.recommendedTabColor.value =
                                              MyColors.silverColor;
                                          controller.tradesmenTabColor.value =
                                              MyColors.themeRedColor;
                                          controller.orderDetailTabColor.value =
                                              MyColors.silverColor;
                                          controller.selectedTabName.value =
                                              "tradesmen";
                                          // TradesmenSection(
                                          //     jobId: controller.jobId.value,
                                          //     jobStatus:
                                          //         controller.postedJobDetail.status!.value ??
                                          //             "");
                                        } catch (e) {
                                          throw Exception(e);
                                        }
                                      },
                                      textColor: MyColors.whiteColor,
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                      );
          }),
          Obx(() {
            return controller.postedJobDetail.status!.value == "cancelled" ||
                    controller.postedJobDetail.status!.value == "completed" ||
                    controller.postedJobDetail.status!.value == 'in_progress'
                ? const SizedBox()
                : Padding(
                    padding: EdgeInsets.only(
                        left: 14.0.w, right: 14.0.w, top: 10.0.h),
                    child: GestureDetector(
                      onTap: () async {
                        try {
                          Get.toNamed(
                            AppLinks.job_recommendations,
                            arguments: {
                              'jobId': controller.postedJobDetail.id,
                              'fromWhere': 'orderDetail',
                              'index': controller.jobIndex
                            },
                          );
                        } catch (e) {
                          throw Exception(e);
                        }
                      },
                      child: Card(
                        elevation: 0,
                        color: const Color(MyColors.themeRedColor)
                            .withValues(alpha: 0.25),
                        child: Padding(
                          padding: EdgeInsets.all(11.0.r),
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
                                      Strings.sendARequestText(Get.context!),
                                      minFontSize: 10,
                                      maxFontSize: 13,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                          color: Color(MyColors.themeRedColor),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins')),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
          }),
          Padding(
            padding: EdgeInsets.only(left: 14.0.w, right: 14.0.w, top: 10.0.h),
            child: Card(
              elevation: 0,
              color: Get.context!.appColors.cardGrayColor50,
              child: Padding(
                padding: EdgeInsets.all(4.0.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 12.0.h),
                        child: HeadingTextW500(
                            text: Strings.info(Get.context!),
                            centerAlign: false,
                            size: 18,
                            minSize: 15),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(top: 12.0.h, left: 8.0.w),
                        child: HeadingTextW500(
                            text: Strings.jobTitle(Get.context!),
                            centerAlign: false,
                            size: 16,
                            minSize: 13),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(top: 4.0.h, left: 8.0.w),
                        child: Headingdescription(
                            text: controller.postedJobDetail.title ?? "N/A",
                            centerAlign: false,
                            size: 14,
                            minSize: 11),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(top: 12.0.h, left: 8.0.w),
                        child: HeadingTextW500(
                            text: Strings.jobDescription(Get.context!),
                            centerAlign: false,
                            size: 16,
                            minSize: 13),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: 4.0.h,
                            left: 8.0.w,
                            right: 8.0.w,
                            bottom: 6.0.h),
                        child: Headingdescription(
                            text: controller.postedJobDetail.desc ?? "N/A",
                            centerAlign: false,
                            size: 13,
                            minSize: 10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14.0.r),
            child: Card(
              elevation: 0,
              color: Get.context!.appColors.cardGrayColor50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 12.0.h),
                    child: HeadingTextW500(
                        text: Strings.detailsText(Get.context!),
                        centerAlign: false,
                        size: 18,
                        minSize: 15),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0.r),
                    child: controller.postedJobDetail.jobAnswers != null
                        ? ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                                controller.postedJobDetail.jobAnswers!.length,
                            itemBuilder: (context, index) {
                              return _jobAnswersView(controller
                                  .postedJobDetail.jobAnswers![index]);
                            },
                          )
                        : Padding(
                            padding: EdgeInsets.all(5.0.r),
                            child: Headingdescription(
                                text: Strings.dataNotFound(Get.context!),
                                centerAlign: false,
                                size: 15,
                                minSize: 12),
                          ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding:
                EdgeInsets.only(left: 14.0.w, right: 14.0.w, bottom: 14.0.h),
            child: SizedBox(
              width: MediaQuery.of(Get.context!).size.width.w,
              child: Card(
                elevation: 0,
                color: Get.context!.appColors.cardGrayColor50,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.0.r),
                      child: HeadingTextW500(
                          text: Strings.photos(Get.context!),
                          centerAlign: false,
                          size: 18,
                          minSize: 14),
                    ),
                    controller.postedJobDetail.imageList != null
                        ? controller.postedJobDetail.imageList!.isNotEmpty
                            ? Padding(
                                padding: EdgeInsets.only(
                                    left: 14.0.w, bottom: 6.0.h),
                                child: SizedBox(
                                  height: 118
                                      .h, // Adjust height based on your image size
                                  child: _HorizontalScrollArrow(
                                    builder: (scrollController) =>
                                        ListView.builder(
                                      controller: scrollController,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: controller
                                          .postedJobDetail.imageList!.length,
                                      itemBuilder: (context, index) {
                                        return GestureDetector(
                                          onTap: () {
                                            openImageGallery(
                                                context,
                                                controller
                                                    .postedJobDetail.imageList!,
                                                index);
                                          },
                                          child: _jobPhotosView(controller
                                              .postedJobDetail
                                              .imageList![index]),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              )
                            : Padding(
                                padding: EdgeInsets.only(bottom: 16.0.h),
                                child: Center(
                                  child: Headingdescription(
                                      text: Strings.noPhotosWereUploaded(
                                          Get.context!),
                                      centerAlign: false,
                                      size: 15,
                                      minSize: 12),
                                ),
                              )
                        : Padding(
                            padding: EdgeInsets.only(bottom: 16.0.h),
                            child: Center(
                              child: Headingdescription(
                                  text: Strings.noPhotosWereUploaded(
                                      Get.context!),
                                  centerAlign: false,
                                  size: 15,
                                  minSize: 12),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.0.w, right: 14.0.w),
            child: SizedBox(
              width: MediaQuery.of(Get.context!).size.width.w,
              height: MediaQuery.of(Get.context!).size.height.h / 2,
              child: Card(
                elevation: 0,
                color: Get.context!.appColors.lightSilverColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 12.0.w, top: 12.0.h),
                      child: HeadingTextW500(
                          text: Strings.yourAddress(Get.context!),
                          centerAlign: false,
                          size: 18,
                          minSize: 15),
                    ),
                    Padding(
                      padding: EdgeInsets.all(6.0.r),
                      child: Card(
                        elevation: 0,
                        color: Get.context!.appColors.whiteColor,
                        child: Padding(
                          padding: EdgeInsets.all(7.0.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: RichText(
                                      maxLines: 3,
                                      softWrap: true,
                                      overflow: TextOverflow.visible,
                                      text: TextSpan(
                                        style: TextStyle(
                                          color:
                                              Get.context!.appColors.blackColor,
                                          fontSize: 13.sp,
                                        ),
                                        children: [
                                          TextSpan(
                                            text:
                                                "${Strings.addressText(Get.context!)}: ",
                                            style: TextStyle(
                                              color: Get.context!.appColors
                                                  .blackColor,
                                              fontFamily: 'Poppins',
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          TextSpan(
                                            text: controller
                                                    .postedJobDetail.location ??
                                                "N/A",
                                            style: TextStyle(
                                              color: Get.context!.appColors
                                                  .blackColor,
                                              fontFamily: 'Poppins',
                                              fontSize: 14.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              RichText(
                                maxLines: 2,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Get.context!.appColors.blackColor,
                                    fontSize: 13.sp,
                                  ),
                                  children: [
                                    TextSpan(
                                      text:
                                          "${Strings.postcodeText(Get.context!)}: ",
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.blackColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          controller.postedJobDetail.postcode ??
                                              "N/A",
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.blackColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              RichText(
                                maxLines: 2,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Get.context!.appColors.blackColor,
                                    fontSize: 13.sp,
                                  ),
                                  children: [
                                    TextSpan(
                                      text:
                                          "${Strings.cityText(Get.context!)}: ",
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.blackColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    TextSpan(
                                      text: controller.postedJobDetail.city ??
                                          "N/A",
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.blackColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              RichText(
                                maxLines: 2,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Get.context!.appColors.blackColor,
                                    fontSize: 13.sp,
                                  ),
                                  children: [
                                    TextSpan(
                                      text:
                                          "${Strings.countryText(Get.context!)}: ",
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.blackColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          controller.postedJobDetail.country ??
                                              "N/A",
                                      style: TextStyle(
                                        color:
                                            Get.context!.appColors.blackColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 10.0.w, right: 10.0.w, top: 14.0.h),
                      child: HeadingTextW500(
                          text: Strings.viewOnMap(Get.context!),
                          centerAlign: false,
                          size: 18,
                          minSize: 15),
                    ),
                    Obx(() {
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(10.0.r),
                          child: GoogleMap(
                            // onMapCreated: _onMapCreated,
                            initialCameraPosition: CameraPosition(
                              target: controller.currentPosition.value,
                              zoom: 15.0,
                            ),
                            markers: {
                              Marker(
                                markerId: const MarkerId("selected_location"),
                                position: controller.currentPosition.value,
                                draggable:
                                    false, // Marker moves with camera, not drag
                              ),
                            },
                            rotateGesturesEnabled: false,
                            scrollGesturesEnabled: false,
                            // onCameraMove:
                            //     _onCameraMove, // Updates marker as the camera moves
                            // onCameraIdle:
                            //     _onCameraIdle, // When the map stops moving
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void openImageGallery(
      BuildContext context, List<String> images, int startIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _ImageGalleryScreen(
          images: images,
          initialIndex: startIndex,
        ),
      ),
    );
  }

  /// Formats e.g. "2026-12-02 20:08:25" as "2 Dec, 2026 08:08 pm".
  String formatDates(String? raw) {
    if (raw == null || raw.trim().isEmpty) return "";
    final parsed = DateTime.tryParse(raw.trim());
    if (parsed == null) return raw;
    final local = parsed.toLocal();
    final date = DateFormat('d MMM, yyyy').format(local);
    final time = DateFormat('hh:mm a').format(local).toLowerCase();
    return "$date $time";
  }

  final bool _isUpdatingStatus = false;

  Future<void> _confirmAndComplete() async {
    final bool? confirmed = await showDialog<bool>(
      context: Get.context!,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Get.context!.appColors.blackColor,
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
                      onPressed: () {
                        completeTheJob();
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

  Future<void> _confirmAndStartContract(int requestId, int userId) async {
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
                        startTheJob(requestId, userId);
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

  void startTheJob(int requestId, int tradesmanId) async {
    try {
      Get.back();
      Commons.showProgressDialog(Get.context!);
      var res = await controller.updateJobStatus("in_progress",
          controller.postedJobDetail.id!, requestId, tradesmanId);
      if (res) {
        controller.postedJobDetail.status!.value = "in_progress";
        Fluttertoast.showToast(
            msg: Strings.yourJobstartedActiveNowActiveText(Get.context!));
        controller.getJobDetails(controller.jobId.value);
        controller.getTradesmenList();
      }
      Commons.hideProgressDialog();
    } catch (e) {
      throw Exception(e);
    }
  }

  void completeTheJob() async {
    try {
      Get.back();
      Commons.showProgressDialog(Get.context!);
      int requestId = 0;
      int tradesmanId = 0;
      if (controller.jobContact.value != null) {
        if (controller.jobContact.value!.tradesman != null) {
          if (controller.jobContact.value!.tradesman!.id != null &&
              controller.jobContact.value!.id != null) {
            tradesmanId = controller.jobContact.value!.tradesman!.id!;
            requestId = controller.jobContact.value!.id!;
          } else {
            Fluttertoast.showToast(
                msg: Strings.somethingWentWrong(Get.context!));
            return;
          }
        } else {
          //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
          return;
        }
      } else {
        //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));
        return;
      }
      if (tradesmanId == 0 || requestId == 0) {
        //Fluttertoast.showToast(msg: Strings.somethingWentWrong(Get.context!));

        return;
      }
      var res = await controller.updateJobStatus(
          "completed", controller.postedJobDetail.id!, requestId, tradesmanId);
      if (res) {
        Fluttertoast.showToast(
            msg: Strings.jobhasbeenCompletedText(Get.context!));
        controller.getJobDetails(controller.jobId.value);
        controller.getTradesmenList();
        Get.toNamed(AppLinks.review_screen, arguments: {
          'jobPostingId': controller.postedJobDetail.id!,
          'tradesmenId': tradesmanId
        });
      }
      Commons.hideProgressDialog();
    } catch (e) {
      throw Exception(e);
    }
  }

  Widget tradesmanSection() {
    return SingleChildScrollView(
      child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: _buildInterstedTradesmenView()),
    );
  }

  Widget _buildInterstedTradesmenView() {
    return Obx(() {
      final applicationStatus = controller.applicationStatus.value;
      final requestedTradesmen = controller.requestedTradesmen.value;
      final allSelected = applicationStatus == "All";
      final allOptionColor =
          allSelected ? MyColors.cardSkyColor100 : MyColors.colorNeutral100;
      final allOptionTextColor =
          allSelected ? MyColors.cardSkyColor700 : MyColors.colorNeutral700;
      final acceptedOptionColor =
          allSelected ? MyColors.colorNeutral100 : MyColors.cardSkyColor100;
      final acceptedOptionTextColor =
          allSelected ? MyColors.colorNeutral700 : MyColors.cardSkyColor700;
      return Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: HeadingTextW600(
                  text: Strings.reviewApplicants(Get.context!),
                  centerAlign: false,
                  size: 16,
                  minSize: 13),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 12.0.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    try {
                      controller.selectAllApplications();
                    } catch (e) {
                      throw Exception(e);
                    }
                  },
                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r)),
                    color: Color(allOptionColor),
                    child: Padding(
                      padding: EdgeInsets.all(4.0.r),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            applicationStatus == "All"
                                ? "lib/assets/icons/ticklogoblue.svg"
                                : "lib/assets/icons/ticklogoblack.svg",
                            height: 14.h,
                            width: 14.w,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(
                            width: 4.0.w,
                          ),
                          Text(Strings.allText(Get.context!),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Color(allOptionTextColor),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Poppins')),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 6.0.w),
                  child: GestureDetector(
                    onTap: () {
                      try {
                        controller.selectChatApplications();
                      } catch (e) {
                        throw Exception(e);
                      }
                    },
                    child: Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.r)),
                      color: Color(acceptedOptionColor),
                      child: Padding(
                        padding: EdgeInsets.all(4.0.r),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              applicationStatus == "chat"
                                  ? "lib/assets/icons/ticklogoblue.svg"
                                  : "lib/assets/icons/ticklogoblack.svg",
                              height: 14.h,
                              width: 14.w,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(
                              width: 4.0.w,
                            ),
                            Text(Strings.chatText(Get.context!),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Color(acceptedOptionTextColor),
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Poppins')),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          controller.loadingTradesmen.value || requestedTradesmen == null
              ? Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 32.0.h),
                    child: const CircularProgressIndicator(
                        color: Color(MyColors.themeRedColor)),
                  ),
                )
              : requestedTradesmen.tradesmenRequestList != null
                  ? requestedTradesmen.tradesmenRequestList!.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              requestedTradesmen.tradesmenRequestList!.length,
                          itemBuilder: (context, index) {
                            return Obx(() {
                              final sortedTradesmen = _hiredTradesmanFirst(
                                  requestedTradesmen.tradesmenRequestList!);
                              return _buildTradesmenView(
                                  sortedTradesmen[index]);
                            });
                          },
                        )
                      : SizedBox(
                          height:
                              MediaQuery.of(Get.context!).size.height.h / 1.5,
                          child: Center(
                            child: Headingdescription(
                                text: Strings.noTradesmen(Get.context!),
                                centerAlign: false,
                                size: 16,
                                minSize: 12),
                          ),
                        )
                  : const SizedBox(),
        ],
      );
    });
  }

  /// Returns the list with the hired tradesman moved to the top,
  /// keeping the rest in their original order.
  List<TradesmenRequest> _hiredTradesmanFirst(List<TradesmenRequest> list) {
    final hiredId = controller.jobContact.value?.tradesman?.id;
    if (hiredId == null) return list;
    final hired = list.where((t) => t.userId == hiredId);
    final others = list.where((t) => t.userId != hiredId);
    return [...hired, ...others];
  }

  Widget _buildTradesmenView(TradesmenRequest tradesmen) {
    RxBool hiredTradesman = false.obs;
    if (controller.jobContact.value != null) {
      if (controller.jobContact.value!.tradesman != null) {
        if (controller.jobContact.value!.tradesman!.id != null) {
          hiredTradesman.value =
              controller.jobContact.value!.tradesman!.id! == tradesmen.userId;
        }
      }
    }
    return Obx(() {
      return controller.applicationStatus.value == 'chat' &&
              (tradesmen.status == "declined" ||
                  tradesmen.status == "expired" ||
                  tradesmen.status == "rejected" ||
                  tradesmen.status == 'pending' ||
                  tradesmen.status == 'cancelled')
          ? const SizedBox()
          : Padding(
              padding: EdgeInsets.only(left: 2.0.w, right: 2.0.w, top: 3.0.h),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                color: Get.context!.appColors.lightSilverColor,
                child: Column(children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      tradesmen.tradesmenProfile != null
                          ? tradesmen.tradesmenProfile!.companyType != null
                              ? tradesmen.tradesmenProfile!.companyType
                                          ?.toLowerCase() ==
                                      "company"
                                  ? Row(
                                      children: [
                                        Align(
                                          alignment: Alignment.topLeft,
                                          child: Padding(
                                            padding:
                                                EdgeInsets.only(left: 12.0.w),
                                            child: Card(
                                              color: Get.context!.appColors
                                                  .infoYellowColor,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(9.r),
                                                    bottomRight:
                                                        Radius.circular(9.r)),
                                              ),
                                              elevation: 0,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 7.0.w,
                                                    vertical: 2.5.h),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SvgPicture.asset(
                                                      "lib/assets/icons/AgencyIconsvg.svg",
                                                      fit: BoxFit.contain,
                                                      height: 13.h,
                                                      width: 13.w,
                                                    ),
                                                    SizedBox(width: 4.w),
                                                    Headingdescription(
                                                      text: Strings.agency(
                                                          Get.context!),
                                                      centerAlign: false,
                                                      size: 10,
                                                      minSize: 7,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                  : const SizedBox()
                              : const SizedBox()
                          : const SizedBox(),
                      Obx(() {
                        return hiredTradesman.value
                            ? Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: EdgeInsets.only(left: 12.0.w),
                                  child: Card(
                                    color: Get
                                        .context!.appColors.cardColorGreen200,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(9.r),
                                          bottomRight: Radius.circular(9.r)),
                                    ),
                                    elevation: 0,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 7.0.w, vertical: 2.5.h),
                                      child: Headingdescription(
                                        text: Strings.hiredTradesmanText(
                                            Get.context!),
                                        centerAlign: false,
                                        size: 10,
                                        minSize: 7,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : const SizedBox();
                      }),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 12.0.h),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            try {
                              Get.toNamed(AppLinks.tradesmen_detail_screen,
                                  arguments: {
                                    'tradesmenId': tradesmen.userId ?? "-1"
                                  });
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                          child: Padding(
                            padding: EdgeInsets.only(left: 10.0.w),
                            child: tradesmen.userProfileImg != null
                                ? CircleAvatar(
                                    radius: 24.r,
                                    backgroundImage: NetworkImage(tradesmen
                                        .userProfileImg
                                        .toString()), // Replace with actual image
                                  )
                                : SvgPicture.asset(
                                    "lib/assets/images/tradesmenplaceholdericon.svg"),
                          ),
                        ),
                        SizedBox(width: 8.0.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    flex: 6,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Flexible(
                                          child: GestureDetector(
                                            onTap: () {
                                              try {
                                                Get.toNamed(
                                                    AppLinks
                                                        .tradesmen_detail_screen,
                                                    arguments: {
                                                      'tradesmenId':
                                                          tradesmen.userId ??
                                                              "-1"
                                                    });
                                              } catch (e) {
                                                throw Exception(e);
                                              }
                                            },
                                            child: Text(
                                              tradesmen.tradesmenProfile!
                                                          .companyType! ==
                                                      'company'
                                                  ? tradesmen.tradesmenProfile!
                                                      .companyName!
                                                  : (tradesmen.userName ??
                                                      "N/A"),
                                              softWrap: false,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: Get.context!.appColors
                                                      .blackColor,
                                                  fontSize: 14.0.sp),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Flexible(
                                          child: Padding(
                                            padding:
                                                EdgeInsets.only(right: 10.0.w),
                                            child: RichText(
                                              maxLines: 1,
                                              softWrap: false,
                                              overflow: TextOverflow.ellipsis,
                                              text: TextSpan(
                                                style: TextStyle(
                                                  color: Get.context!.appColors
                                                      .blackColor,
                                                  fontSize: 13.sp,
                                                ),
                                                children: [
                                                  tradesmen.serviceArea != null
                                                      ? TextSpan(
                                                          text:
                                                              "${tradesmen.serviceArea!.radius ?? "N/A"} KM",
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.red,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        )
                                                      : const TextSpan(
                                                          text: "N/A KM",
                                                          style: TextStyle(
                                                            color: Colors.red,
                                                            fontWeight:
                                                                FontWeight.bold,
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
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            "${tradesmen.reviewsCount ?? 0} ${Strings.reviews(Get.context!)}",
                                            style: TextStyle(
                                                color: Get.context!.appColors
                                                    .midGrayColor,
                                                fontSize: 12.8.sp),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 5,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Icon(
                                          Icons.star,
                                          size: 16.sp,
                                          color: const Color(
                                              MyColors.themeRedColor),
                                        ),
                                        SizedBox(
                                          width: 2.0.w,
                                        ),
                                        Flexible(
                                          child: Padding(
                                            padding:
                                                EdgeInsets.only(right: 10.0.w),
                                            child: Text(
                                              "${tradesmen.rating!.length > 3 ? tradesmen.rating!.substring(0, 3) : tradesmen.rating! ?? "0"}/5",
                                              style: TextStyle(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!tradesmen.fromRequest)
                    Padding(
                      padding: EdgeInsets.only(
                          left: 11.0.w, right: 11.0.w, top: 4.0.h),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                            padding: EdgeInsets.all(4.0.r),
                            child: ExpandableText(
                                tradesmen.coverLetter ?? "N/A",
                                expandText: Strings.showMore(Get.context!),
                                collapseText: Strings.showLess(Get.context!),
                                maxLines: 2,
                                linkStyle: TextStyle(
                                    color: Colors.grey,
                                    fontFamily: 'Poppins',
                                    fontSize: 12.0.sp),
                                style: TextStyle(
                                    color: Get.context!.appColors.blackColor,
                                    fontFamily: 'Poppins',
                                    fontSize: 14.0.sp))),
                      ),
                    ),
                  Obx(() {
                    return hiredTradesman.value
                        ? Padding(
                            padding: EdgeInsets.only(left: 10.0.w, top: 3.0.h),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Card(
                                elevation: 0,
                                color: controller
                                            .postedJobDetail.status!.value ==
                                        "open"
                                    ? Get.context!.appColors.cardColorSky200
                                    : controller.postedJobDetail.status!
                                                .value ==
                                            "in_progress"
                                        ? Get.context!.appColors
                                            .cardColorGreenLight
                                        : controller.postedJobDetail.status!
                                                    .value ==
                                                "cancelled"
                                            ? Get.context!.appColors
                                                .cardcolorOrange200
                                            : Get.context!.appColors
                                                .cardColorGreen200,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.r)),
                                child: Padding(
                                  padding: EdgeInsets.all(5.0.r),
                                  child: controller
                                              .postedJobDetail.status!.value ==
                                          "in_progress"
                                      ? Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            lottie.Lottie.asset(
                                              'lib/assets/icons/ActiveStatusRipple.json',
                                              width: 12.w,
                                              height: 12.h,
                                              fit: BoxFit.contain,
                                              repeat: true,
                                              animate: true,
                                            ),
                                            SizedBox(
                                              width: 6.0.w,
                                            ),
                                            Headingdescription(
                                                text: Strings.inprogressText(
                                                    Get.context!),
                                                centerAlign: false,
                                                size: 9,
                                                minSize: 6)
                                          ],
                                        )
                                      : Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            SvgPicture.asset(
                                                "lib/assets/icons/completedTickIcon.svg",
                                                height: 12.0.h,
                                                width: 12.0.w),
                                            SizedBox(
                                              width: 6.0.w,
                                            ),
                                            Headingdescription(
                                                text: Strings.completed(
                                                    Get.context!),
                                                centerAlign: false,
                                                size: 9,
                                                minSize: 6)
                                          ],
                                        ),
                                ),
                              ),
                            ),
                          )
                        : const SizedBox();
                  }),
                  // Send Request Button
                  Obx(() {
                    return tradesmen.loadingValue.value.isEmpty
                        ? tradesmen.status == "pending"
                            ? Padding(
                                padding: EdgeInsets.all(8.0.r),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            left: 5.0.w, right: 5.0.w),
                                        child: FullWidthElevatedButton(
                                            onPressed: () async {
                                              tradesmen.loadingValue.value =
                                                  "0";
                                              int chatId = await controller
                                                  .pleaseUpdateRequestsStatus(
                                                      controller.jobId.value,
                                                      tradesmen.id!,
                                                      "approved",
                                                      Get.context!);
                                              if (chatId != -1) {
                                                Fluttertoast.showToast(
                                                    msg: Strings
                                                        .therequesthasbeenapproved(
                                                            Get.context!));
                                                tradesmen.status = "approved";
                                                controller.postedJobDetail
                                                    .status!.value = '';
                                                controller.postedJobDetail
                                                    .status!.value = 'open';
                                                tradesmen.loadingValue.value =
                                                    "";
                                                print(chatId);
                                                tradesmen.chatId = chatId;
                                              } else {
                                                Fluttertoast.showToast(
                                                    msg: Strings
                                                        .somethingWentWrong(
                                                            Get.context!));
                                                tradesmen.loadingValue.value =
                                                    "";
                                              }
                                            },
                                            text: Strings.accept(Get.context!),
                                            color: MyColors.themeRedColor,
                                            textColor: MyColors.whiteColor),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            left: 5.0.w, right: 5.0.w),
                                        child: FullWidthElevatedButton(
                                            onPressed: () async {
                                              tradesmen.loadingValue.value =
                                                  "0";
                                              int chatId = await controller
                                                  .pleaseUpdateRequestsStatus(
                                                      controller.jobId.value,
                                                      tradesmen.id!,
                                                      "declined",
                                                      Get.context!);
                                              if (chatId != -1) {
                                                Fluttertoast.showToast(
                                                    msg: Strings
                                                        .therequesthasbeendeclined(
                                                            Get.context!));
                                                tradesmen.status = "declined";
                                                tradesmen.loadingValue.value =
                                                    "";
                                              } else {
                                                Fluttertoast.showToast(
                                                    msg: Strings
                                                        .somethingWentWrong(
                                                            Get.context!));
                                                tradesmen.loadingValue.value =
                                                    "";
                                              }
                                            },
                                            text: Strings.reject(Get.context!),
                                            color: MyColors.colorNeutral200,
                                            textColor: MyColors.blackColor),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            : tradesmen.status == "declined" ||
                                    tradesmen.status == "expired" ||
                                    tradesmen.status == "rejected"
                                ? Padding(
                                    padding: EdgeInsets.only(
                                        left: 13.0.w,
                                        right: 13.0.w,
                                        bottom: 0.0.h,
                                        top: 5.0.h),
                                    child: FullWidthElevatedButton(
                                        onPressed: () {},
                                        text: Strings.requestRejected(
                                            Get.context!),
                                        color: MyColors.lightGrayColor,
                                        textColor: MyColors.whiteColor),
                                  )
                                : tradesmen.status == "cancelled"
                                    ? Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          Strings.jobHasRemovedAndNoActive(
                                              Get.context!),
                                          style: TextStyle(
                                              color: const Color(
                                                  MyColors.themeRedColor),
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500,
                                              fontSize: 11.0.sp),
                                        ),
                                      )
                                    : controller.postedJobDetail.status!
                                                .value ==
                                            'completed'
                                        ? Padding(
                                            padding: EdgeInsets.only(
                                                left: 13.0.w,
                                                right: 13.0.w,
                                                bottom: 0.0.h,
                                                top: 5.0.h),
                                            child: FullWidthElevatedButton(
                                                onPressed: () {},
                                                text:
                                                    Strings.jobHasBeenDoneText(
                                                        Get.context!),
                                                color: MyColors.lightGrayColor,
                                                textColor: MyColors.whiteColor),
                                          )
                                        : Padding(
                                            padding: EdgeInsets.only(
                                                left: 13.0.w,
                                                right: 13.0.w,
                                                bottom: 0.0.h,
                                                top: 5.0.h),
                                            child: FullWidthElevatedButton(
                                                onPressed: () async {
                                                  var result = await Get.to(
                                                    const ConversationScreen(),
                                                    arguments: {
                                                      'hiredTradesman':
                                                          hiredTradesman.value,
                                                      'chat': null,
                                                      'chatId':
                                                          tradesmen.chatId,
                                                      'fromWhere': 'OrderDetail'
                                                    },
                                                  );
                                                  if (result != null) {
                                                    if (result == "update") {}
                                                  }
                                                },
                                                text: Strings.chatText(
                                                    Get.context!),
                                                color: MyColors.themeRedColor,
                                                textColor: MyColors.whiteColor),
                                          )
                        : Center(
                            child: Padding(
                              padding: EdgeInsets.all(4.0.r),
                              child: const CircularProgressIndicator(
                                color: Color(MyColors.themeRedColor),
                              ),
                            ),
                          );
                  }),
                  Obx(() {
                    return (controller.postedJobDetail.status!.value ==
                                    "in_progress" ||
                                controller.postedJobDetail.status!.value ==
                                    "open") &&
                            (tradesmen.status == "approved" ||
                                tradesmen.status == "in_progress")
                        ? Padding(
                            padding:
                                EdgeInsets.only(left: 13.0.w, right: 13.0.w),
                            child: FullWidthElevatedButton(
                              text: controller.postedJobDetail.status!.value ==
                                      "in_progress"
                                  ? Strings.markAsCompleteText(Get.context!)
                                  : Strings.startContractNowText(Get.context!),
                              color: MyColors.themeRedColor,
                              onPressed: () async {
                                if (controller.postedJobDetail.status!.value ==
                                    "in_progress") {
                                  _confirmAndComplete();
                                } else {
                                  _confirmAndStartContract(
                                      tradesmen.id!, tradesmen.userId!);
                                }
                              },
                              textColor: MyColors.whiteColor,
                            ),
                          )
                        : const SizedBox();
                  }),
                  Obx(() {
                    return hiredTradesman.value
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                  width: 50.w,
                                  height: 60.h,
                                  child: Center(
                                    child: lottie.Lottie.asset(
                                      'lib/assets/icons/auftragnow_running_contract.json',
                                      width: 50.w,
                                      height: 60.h,
                                      fit: BoxFit.contain,
                                      repeat: true,
                                      animate: true,
                                    ),
                                  )),
                              HeadingTextW500(
                                  text: Commons.formatDate(
                                      controller.postedJobDetail.startedAt ??
                                          ''),
                                  centerAlign: true,
                                  size: 13,
                                  minSize: 10),
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Container(
                                  width: controller
                                              .postedJobDetail.status!.value ==
                                          "completed"
                                      ? 14.w
                                      : 0.w,
                                  height: 2,
                                  color: Get.context!.appColors.blackColor
                                      .withOpacity(0.38),
                                ),
                              ),
                              controller.postedJobDetail.status!.value ==
                                      "completed"
                                  ? SizedBox(
                                      width: 50.w,
                                      height: 60.h,
                                      child: Center(
                                        child: lottie.Lottie.asset(
                                          'lib/assets/icons/auftragnow_completed_contract.json',
                                          width: 50.w,
                                          height: 60.h,
                                          fit: BoxFit.contain,
                                          repeat: true,
                                          animate: true,
                                        ),
                                      ))
                                  : const SizedBox(),
                              controller.postedJobDetail.status!.value ==
                                      "completed"
                                  ? HeadingTextW500(
                                      text: Commons.formatDate(controller
                                              .postedJobDetail.completedAt ??
                                          ''),
                                      centerAlign: true,
                                      size: 13,
                                      minSize: 10)
                                  : const SizedBox()
                            ],
                          )
                        : const SizedBox();
                  }),
                  tradesmen.fromRequest
                      ? Padding(
                          padding: EdgeInsets.only(
                              top: 4.0.h,
                              left: 12.0.w,
                              right: 12.0.w,
                              bottom: 8.0.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Strings.youSentRequesttothisTradesmanText(
                                    Get.context!),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: const Color(MyColors.themeRedColor),
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11.0.sp),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox(),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 3.0.h, left: 12.0.w, bottom: 3.0.w),
                      child: Headingdescription(
                          text: tradesmen.humanReadableCreatedAt ?? "N/A",
                          centerAlign: false,
                          size: 11,
                          minSize: 8),
                    ),
                  ),
                ]),
              ));
    });
  }
}

class _ImageGalleryScreen extends StatelessWidget {
  final List<String> images;
  final int initialIndex;

  const _ImageGalleryScreen({
    required this.images,
    required this.initialIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.context!.appColors.blackColor,
      appBar: AppBar(
        backgroundColor: Get.context!.appColors.blackColor,
        iconTheme: IconThemeData(color: Get.context!.appColors.whiteColor),
      ),
      body: PhotoViewGallery.builder(
        scrollPhysics: const BouncingScrollPhysics(),
        pageController: PageController(initialPage: initialIndex),
        itemCount: images.length,
        builder: (context, index) {
          return PhotoViewGalleryPageOptions(
            imageProvider: NetworkImage(images[index]),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 2,
          );
        },
        loadingBuilder: (context, event) => Center(
          child: CircularProgressIndicator(
              color: Get.context!.appColors.whiteColor),
        ),
      ),
    );
  }
}

/// Wraps a horizontal list and shows an arrow on its right edge while there
/// is more to see; tapping it scrolls the list to the right.
class _HorizontalScrollArrow extends StatefulWidget {
  const _HorizontalScrollArrow({required this.builder});

  final Widget Function(ScrollController scrollController) builder;

  @override
  State<_HorizontalScrollArrow> createState() => _HorizontalScrollArrowState();
}

class _HorizontalScrollArrowState extends State<_HorizontalScrollArrow> {
  final ScrollController _scrollController = ScrollController();
  bool _canScrollRight = false;

  void _updateArrow(ScrollMetrics metrics) {
    final canScrollRight = metrics.pixels < metrics.maxScrollExtent - 1;
    if (canScrollRight != _canScrollRight) {
      setState(() => _canScrollRight = canScrollRight);
    }
  }

  void _scrollRight() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final target = min(position.pixels + position.viewportDimension * 0.7,
        position.maxScrollExtent);
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (notification) {
            _updateArrow(notification.metrics);
            return false;
          },
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              _updateArrow(notification.metrics);
              return false;
            },
            child: widget.builder(_scrollController),
          ),
        ),
        if (_canScrollRight)
          Positioned(
            right: 4.w,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: _scrollRight,
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    color: Get.context!.appColors.whiteColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Get.context!.appColors.blackColor
                            .withValues(alpha: 0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.chevron_right,
                    color: Color(MyColors.themeRedColor),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
