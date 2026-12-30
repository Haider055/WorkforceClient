import 'dart:math';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:workforceclientapp/Controllers/UploadJobImagesController.dart';
import 'package:workforceclientapp/Others/Commons.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/Others/routes.dart';
import 'package:workforceclientapp/views/screens/ClientJobPosting/JobDraft.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthOutlineButton.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class UploadJobImageScreen extends GetView<UploadJobImagesController> {
  const UploadJobImageScreen({super.key});

  static const String _yes = "2";
  static const String _no = "1";

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Constants.currentJobPostingStep.value--;
          JobDraftService.save(step: Constants.currentJobPostingStep.value);
        }
      },
      child: Scaffold(
        backgroundColor: Get.context!.appColors.whiteColor,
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
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.0.w, right: 40.0.w),
                    child: AutoSizeText(
                      Constants.selectedServiceName,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      minFontSize: 9,
                      maxFontSize: 15,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  bottom: 0,
                  right: 12.w,
                  child: GestureDetector(
                    onTap: () {
                      Commons.showExitJobPostingDialog(Get.context!);
                    },
                    child: const Icon(Icons.close),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Progress Bar Section
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 7.0.h),
                child: Column(
                  children: [
                    Obx(() {
                      return StepProgressIndicator(
                        direction: Axis.horizontal,
                        totalSteps: Constants.jobPostingSteps,
                        currentStep: Constants.currentJobPostingStep.value,
                        selectedColor: const Color(MyColors.themeRedColor),
                        unselectedColor:
                            Get.context!.appColors.silverColor.withOpacity(0.8),
                      );
                    }),
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: EdgeInsets.only(top: 7.0.h, right: 5.0.w),
                        child: Obx(
                          () => Text(
                            "${Strings.step(context)} ${Constants.currentJobPostingStep.value}/${Constants.jobPostingSteps}",
                            style: TextStyle(
                              fontSize: 14.5.sp,
                              color: Get.context!.appColors.midGrayColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Scrollable Content Section
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(8.0.r),
                  child: Card(
                    elevation: 0,
                    color: Get.context!.appColors.cardGrayColor50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding:
                              EdgeInsets.fromLTRB(16.0.w, 16.0.h, 16.0.w, 0),
                          child: HeadingTextW600(
                            text: Strings.uploadPhotosText(context),
                            centerAlign: false,
                            size: 18,
                            minSize: 15,
                          ),
                        ),
                        Padding(
                          padding:
                              EdgeInsets.fromLTRB(16.0.w, 10.h, 16.0.w, 16.0.h),
                          child: Headingdescription(
                            text: Strings.addingPicturesHelpsBetterQuotes(
                                context),
                            centerAlign: false,
                            size: 13,
                            minSize: 10,
                          ),
                        ),

                        // "Yes"
                        _buildRadioOption(Strings.yesText(context), _yes),

                        // Picker + thumbnails + consent, only under "Yes"
                        Obx(() {
                          if (controller.selectedValue?.value != _yes) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _imagePickOption(),
                              if (controller.selectedImages.isNotEmpty)
                                Padding(
                                  padding:
                                      EdgeInsets.only(left: 12.0.w, top: 8.h),
                                  child: SizedBox(
                                    height: 100.h,
                                    child: _HorizontalScrollArrow(
                                      builder: (scrollController) =>
                                          ListView.builder(
                                        controller: scrollController,
                                        scrollDirection: Axis.horizontal,
                                        itemCount:
                                            controller.selectedImages.length,
                                        itemBuilder: (context, index) {
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8.r),
                                            child: Stack(
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 6.0.w,
                                                      right: 6.0.w,
                                                      top: 2.0.h,
                                                      bottom: 2.0.h),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.r),
                                                    child: Image.file(
                                                      controller.selectedImages[
                                                          index],
                                                      width: 82.w,
                                                      height: 95.h,
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right: 0,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      controller.selectedImages
                                                          .removeAt(index);
                                                      controller.saveDraft();
                                                    },
                                                    child: Card(
                                                      color: Get.context!
                                                          .appColors.whiteColor,
                                                      child: const Padding(
                                                        padding:
                                                            EdgeInsets.all(1.0),
                                                        child: Icon(
                                                          Icons.cancel_outlined,
                                                          color: Color(MyColors
                                                              .themeRedColor),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              if (controller.selectedImages.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.0.w, vertical: 8.h),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        checkColor:
                                            Get.context!.appColors.whiteColor,
                                        fillColor:
                                            WidgetStateProperty.resolveWith(
                                                (states) {
                                          return controller.isChecked.value
                                              ? const Color(
                                                  MyColors.themeRedColor)
                                              : Get.context!.appColors
                                                  .whiteColor;
                                        }),
                                        value: controller.isChecked.value,
                                        onChanged: (bool? newValue) {
                                          controller.isChecked.value =
                                              newValue ?? false;
                                        },
                                      ),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () {
                                            controller.isChecked.value =
                                                !controller.isChecked.value;
                                          },
                                          child: Headingdescription(
                                            text: Strings.photoShareAgree(
                                                context),
                                            centerAlign: false,
                                            size: 11,
                                            minSize: 7,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.0.w, vertical: 2.h),
                                child: Headingdescription(
                                  text: Strings.disclaimerInPickImageText(
                                      context),
                                  centerAlign: false,
                                  size: 11,
                                  minSize: 8,
                                ),
                              )
                            ],
                          );
                        }),

                        // "No / maybe later"
                        _buildRadioOption(Strings.noText(context), _no),
                        SizedBox(height: 16.h),
                      ],
                    ),
                  ),
                ),
              ),

              Container(
                padding: EdgeInsets.all(10.5.r),
                color: Get.context!.appColors.whiteColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14.0.w),
                        child: FullWidthOutlineButton(
                          text: Strings.back(context),
                          fontsize: 15.0,
                          color: MyColors.themeRedColor,
                          onPressed: () {
                            // Hold on to the picked photos so stepping back
                            // and forward again does not lose them.
                            controller.stashImages();
                            Get.back();
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14.0.w),
                        child: FullWidthButtonPrimary(
                          text: Strings.next(context),
                          fontsize: 15.0,
                          color: MyColors.themeRedColor,
                          onPressed: _onNext,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onNext() {
    final hasImages = controller.selectedImages.isNotEmpty;
    final sharing = controller.selectedValue?.value == _yes;

    // Consent is required ONLY on the "Yes + at least one photo" path.
    // No option chosen, "No", or "Yes" with nothing picked all pass straight
    // through.
    if (sharing && hasImages && !controller.isChecked.value) {
      Fluttertoast.showToast(
          msg: Strings.pleaseAgreeToSharePhoto(Get.context!));
      return;
    }

    controller.stashImages();
    Constants.currentJobPostingStep.value++;
    JobDraftService.save(step: Constants.currentJobPostingStep.value);
    Get.toNamed(AppLinks.pick_address_screen);
  }

  Widget _buildRadioOption(String text, String optionValue) {
    return Obx(() {
      final bool isSelected = controller.selectedValue?.value == optionValue;

      return GestureDetector(
        // Was `if (val == 0)`, a branch that could never run, so tapping the
        // card body to choose "No" left the photos in the list. They stayed
        // hidden but still demanded the consent checkbox, and Next was stuck
        // on a toast about photos the user could not see.
        onTap: () => _selectOption(optionValue),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.0.w, vertical: 8.0.h),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(2.0.r),
            decoration: BoxDecoration(
              color: isSelected
                  ? Get.context!.appColors.colorRed200
                  : Get.context!.appColors.whiteColor,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: isSelected
                    ? const Color(MyColors.themeRedColor)
                    : Get.context!.appColors.lightSilverColor,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Radio<String>(
                  value: optionValue,
                  // was selectedValue!.value — crashed if it was ever null
                  groupValue: controller.selectedValue?.value,
                  activeColor: const Color(MyColors.themeRedColor),
                  onChanged: (value) {
                    if (value != null) _selectOption(value);
                  },
                ),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                        fontSize: 16.sp,
                        color: Get.context!.appColors.blackColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  /// Single place where the option changes, so the radio and the card body
  /// can never drift apart again.
  void _selectOption(String optionValue) {
    controller.selectedValue?.value = optionValue;

    if (optionValue == _no) {
      controller.selectedImages.clear();
      controller.isChecked.value = false;
    }
  }

  Widget _imagePickOption() {
    return Column(
      children: [
        SizedBox(height: 9.0.h),
        Padding(
          padding: EdgeInsets.only(left: 19.0.w),
          child: Align(
            alignment: Alignment.topLeft,
            child: Headingdescription(
              text: Strings.max15MbFileText(Get.context!),
              centerAlign: false,
              size: 12,
              minSize: 9,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(4.0.r),
          child: GestureDetector(
            onTap: controller.pickImage,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.0.w),
              child: SizedBox(
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      "lib/assets/images/pickimage_rectangle.png",
                      width: double.infinity,
                      height: 70.0.h,
                      fit: BoxFit.fill,
                      color: Get.context!.appColors.whiteColor,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "lib/assets/images/pickimage_icon.png",
                          width: 40.0.w,
                          height: 40.0.h,
                          fit: BoxFit.fill,
                        ),
                        SizedBox(width: 12.0.w),
                        Flexible(
                          child: Text(
                            Strings.uploadFilesFromGallery(Get.context!),
                            style: TextStyle(
                                fontSize: 16.0.sp,
                                color: Get.context!.appColors.blackColor),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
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
