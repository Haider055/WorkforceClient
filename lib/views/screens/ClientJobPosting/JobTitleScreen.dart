import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';
import 'package:workforceclientapp/Others/Strings.dart';
import 'package:workforceclientapp/views/screens/ClientJobPosting/CheckBoxQuestionsScreen.dart';
import 'package:workforceclientapp/views/screens/ClientJobPosting/JobDraft.dart';
import 'package:workforceclientapp/views/widgets/FullWidthButtonPrimary.dart';
import 'package:workforceclientapp/views/widgets/FullWidthOutlineButton.dart';
import 'package:workforceclientapp/views/widgets/HeadingTextW600.dart';
import 'package:workforceclientapp/views/widgets/Headingdescription.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';

class JobTitleScreen extends GetView<JobTitleController> {
  const JobTitleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {},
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
                      color: Get.context!.appColors.blackColor.withOpacity(0.5),
                      width: 0.2),
                ),
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.only(left: 8.0.w, right: 8.0.w),
                  child: AutoSizeText(
                    Constants.selectedServiceName,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    minFontSize: 9,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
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
                            horizontal: 10.0.w,
                            vertical: 7.0.h,
                          ),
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
                          padding: EdgeInsets.only(top: 0.0.h, right: 15.0.w),
                          // The bar was in an Obx but this label was not, so
                          // "Step 1/4" never changed.
                          child: Obx(() {
                            return Text(
                              "${Strings.step(context)} ${Constants.currentJobPostingStep.value}/${Constants.jobPostingSteps}",
                              style: TextStyle(
                                fontSize: 14.5.sp,
                                color: Get.context!.appColors.midGrayColor,
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 22,
                  child: Padding(
                    padding: EdgeInsets.all(12.0.r),
                    child: Column(
                      children: [
                        Card(
                          color: Get.context!.appColors.cardGrayColor50,
                          elevation: 0,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 18.0.w,
                                  top: 12.0.h,
                                  right: 18.0.w,
                                ),
                                child: HeadingTextW600(
                                  text: Strings.jobTitle(context),
                                  centerAlign: false,
                                  size: 20,
                                  minSize: 17,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 18.0.w,
                                  top: 5.0.h,
                                  right: 18.0.w,
                                ),
                                child: Headingdescription(
                                  text: Strings.jobTitleDesc(context),
                                  centerAlign: false,
                                  size: 13,
                                  minSize: 10,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(18.0.r),
                                child: TextField(
                                  maxLines: 6,
                                  keyboardType: TextInputType.text,
                                  textInputAction: TextInputAction.done,
                                  autofocus: false,
                                  maxLength: 150,
                                  showCursor: true,
                                  cursorColor: const Color(
                                    MyColors.themeRedColor,
                                  ),
                                  onSubmitted: (value) {
                                    onTextSubmit();
                                  },
                                  controller: controller.titleTextField(),
                                  decoration: InputDecoration(
                                    hintText: Strings.jobTitleHint(context),
                                    hintStyle: TextStyle(
                                      fontSize: 15.sp,
                                      color:
                                          Get.context!.appColors.darkGrayColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    fillColor:
                                        Get.context!.appColors.whiteColor,
                                    filled: true,
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        9.0.r,
                                      ),
                                      borderSide: BorderSide(
                                        color: Get
                                            .context!.appColors.lightGrayColor,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        9.0.r,
                                      ),
                                      borderSide: const BorderSide(
                                        color: Color(MyColors.themeRedColor),
                                      ),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        9.0.r,
                                      ),
                                      borderSide: BorderSide(
                                        color: Get
                                            .context!.appColors.lightGrayColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: EdgeInsets.all(8.0.r),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 25.0.w,
                              right: 12.0.w,
                            ),
                            child: FullWidthOutlineButton(
                              text: Strings.back(context),
                              fontsize: 15,
                              color: MyColors.themeRedColor,
                              onPressed: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                Get.back();
                              },
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 12.0.w,
                              right: 25.0.w,
                            ),
                            child: FullWidthButtonPrimary(
                              text: Strings.next(context),
                              fontsize: 15,
                              color: MyColors.themeRedColor,
                              onPressed: () {
                                onTextSubmit();
                              },
                            ),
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
      ),
    );
  }

  void onTextSubmit() {
    try {
      Constants.jobTitle = controller.titleTextField.value.text.trim();

      if (Constants.jobTitle.isEmpty) {
        Fluttertoast.showToast(msg: Strings.writeJobTitle(Get.context!));
        return;
      }

      // The 4-step flow skipped this length check; the other one applied it.
      // Keeping that difference, just stated plainly.
      if (Constants.jobPostingSteps != 4 && Constants.jobTitle.length <= 3) {
        Fluttertoast.showToast(
            msg: Strings.jobTitleMustBeAtLeast(Get.context!));
        return;
      }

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

    Get.to(() => const CheckBoxQuestionsScreen());
  }
}

class JobTitleController extends GetxController {
  final titleTextField = TextEditingController().obs;

  @override
  void onClose() {
    titleTextField.value.dispose();
    super.onClose();
  }
}
