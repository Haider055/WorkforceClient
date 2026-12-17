import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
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

class JobDescriptionScreen extends GetView<JobDescController> {
  const JobDescriptionScreen({super.key});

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
      child: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Get.context!.appColors.whiteColor,
          appBar: AppBar(
            leadingWidth: MediaQuery.of(context).size.width,
            leading: Container(
              decoration: BoxDecoration(
                color: Get.context!.appColors.whiteColor,
                border: Border(
                  bottom: BorderSide(
                      color: Get.context!.appColors.blackColor
                          .withValues(alpha: 0.5),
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
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  )),
                  Positioned(
                      top: 0,
                      bottom: 0,
                      right: 12.w,
                      child: GestureDetector(
                          onTap: () {
                            Commons.showExitJobPostingDialog(Get.context!);
                          },
                          child: const Icon(Icons.close)))
                ],
              ),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Obx(() {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.0.w, vertical: 7.0.h),
                          child: StepProgressIndicator(
                            direction: Axis.horizontal,
                            totalSteps: Constants.jobPostingSteps,
                            currentStep: Constants.currentJobPostingStep.value,
                            selectedColor: const Color(MyColors.themeRedColor),
                            unselectedColor: Get.context!.appColors.silverColor
                                .withOpacity(0.8),
                          ),
                        );
                      }),
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.only(top: 0.0.h, right: 15.w),
                          // The bar was in an Obx but this label was not, so
                          // the step number never changed.
                          child: Obx(() {
                            return Text(
                              "${Strings.step(Get.context!)} ${Constants.currentJobPostingStep.value}/${Constants.jobPostingSteps}",
                              style: TextStyle(
                                  fontSize: 14.5.sp,
                                  color: Get.context!.appColors.midGrayColor),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 16,
                  child: Padding(
                    padding: EdgeInsets.all(12.0.r),
                    // Scrollable so the 12-line field plus its error line
                    // cannot overflow on short screens.
                    child: SingleChildScrollView(
                      child: Card(
                        color: Get.context!.appColors.cardGrayColor50,
                        elevation: 0,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                  left: 18.0.w, top: 12.0.h, right: 18.0.w),
                              child: HeadingTextW600(
                                  text: Strings.description(context),
                                  centerAlign: false,
                                  size: 20,
                                  minSize: 17),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  left: 18.0.w, top: 5.0.h, right: 18.0.w),
                              child: Headingdescription(
                                text: Strings.tellUsMoreAboutYourNeed(
                                    Get.context!),
                                centerAlign: false,
                                size: 14,
                                minSize: 10,
                              ),
                            ),
                            Obx(() {
                              return Padding(
                                padding: EdgeInsets.all(18.0.r),
                                child: TextField(
                                  maxLines: 12,
                                  autofocus: false,
                                  keyboardType: TextInputType.multiline,
                                  textInputAction: TextInputAction.newline,
                                  // `enabled: Constants.descTVFocus.value` is
                                  // gone. It was read outside any Obx so it
                                  // never took effect, and toggling a field's
                                  // enabled state to kill the keyboard causes
                                  // flicker of its own. A real unfocus does
                                  // the job.
                                  showCursor: true,
                                  onChanged: (value) {
                                    Constants.jobDescription = value;
                                    controller.saveDraftSoon();
                                    controller.errorText.value = '';
                                  },
                                  onSubmitted: (value) {
                                    Constants.jobDescription = value;
                                    onTextSubmit();
                                  },
                                  controller: controller.descTextField(),
                                  cursorColor:
                                      const Color(MyColors.themeRedColor),
                                  decoration: InputDecoration(
                                      hintText:
                                          Strings.pleaseExplaininyourownWords(
                                              Get.context!),
                                      hintStyle: TextStyle(
                                          fontSize: 15.sp,
                                          color: Get
                                              .context!.appColors.darkGrayColor,
                                          fontWeight: FontWeight.w400),
                                      fillColor:
                                          Get.context!.appColors.whiteColor,
                                      filled: true,
                                      // An empty string still counts as an
                                      // error to Flutter (red border + blank
                                      // error line), so pass null instead.
                                      errorText:
                                          controller.errorText.value.isEmpty
                                              ? null
                                              : controller.errorText.value,
                                      enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(9.0.r),
                                          borderSide: BorderSide(
                                              color: Get.context!.appColors
                                                  .lightGrayColor)),
                                      focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(9.0.r),
                                          borderSide: const BorderSide(
                                              color:
                                                  Color(MyColors.themeRedColor))),
                                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(9.0.r), borderSide: BorderSide(color: Get.context!.appColors.lightGrayColor))),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.all(8.0.r),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Padding(
                            padding:
                                EdgeInsets.only(left: 25.0.w, right: 12.0.w),
                            child: FullWidthOutlineButton(
                                text: Strings.back(context),
                                fontsize: 15,
                                color: MyColors.themeRedColor,
                                onPressed: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Get.back();
                                }),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding:
                                EdgeInsets.only(left: 12.0.w, right: 25.0.w),
                            child: FullWidthButtonPrimary(
                                text: Strings.next(context),
                                fontsize: 15,
                                color: MyColors.themeRedColor,
                                onPressed: () {
                                  Constants.jobDescription =
                                      controller.descTextField.value.text;
                                  onTextSubmit();
                                }),
                          ),
                        )
                      ],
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

  void onTextSubmit() {
    try {
      if (Constants.jobDescription.trim().isEmpty) {
        controller.errorText.value = Strings.writeJobDescription(Get.context!);
        Fluttertoast.showToast(msg: Strings.writeJobDescription(Get.context!));
        return;
      }
      controller.errorText.value = '';

      Constants.currentJobPostingStep.value++;
      JobDraftService.save(step: Constants.currentJobPostingStep.value);
      _goNext();
    } catch (e) {
      debugPrint('Error in onTextSubmit: $e');
    }
  }

  Future<void> _goNext() async {
    FocusManager.instance.primaryFocus?.unfocus();

    await Future.delayed(const Duration(milliseconds: 120));

    Get.toNamed(AppLinks.upload_job_image_screen);
  }
}

class JobDescController extends GetxController {
  final descTextField = TextEditingController().obs;
  RxString errorText = ''.obs;

  /// The description is saved once typing pauses, not on every keystroke.
  Timer? _draftTimer;

  void saveDraftSoon() {
    _draftTimer?.cancel();
    _draftTimer = Timer(const Duration(milliseconds: 500), () {
      JobDraftService.save(step: Constants.currentJobPostingStep.value);
    });
  }

  @override
  void onInit() {
    super.onInit();
    // Restores what was typed if the user steps back into this screen.
    descTextField.value.text = Constants.jobDescription;
  }

  @override
  void onClose() {
    _draftTimer?.cancel();
    descTextField.value.dispose();
    super.onClose();
  }
}
