import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:workforceclientapp/Models/CheckBoxQuestion.dart';
import 'package:workforceclientapp/Models/QuestionOption.dart';
import 'package:workforceclientapp/Models/RadioQuestion.dart';
import 'package:workforceclientapp/Models/TextQuestion.dart';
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

class CheckBoxQuestionsScreen extends StatefulWidget {
  const CheckBoxQuestionsScreen({super.key});

  @override
  State<CheckBoxQuestionsScreen> createState() =>
      _CheckBoxQuestionsScreenState();
}

class _CheckBoxQuestionsScreenState extends State<CheckBoxQuestionsScreen> {
  int _currentIndex = 0;
  late final PageController _pageController =
      PageController(initialPage: _currentIndex);
  bool isLoading = true.obs();
  int selectedServiceId = -1;
  final data = Get.arguments;
  String header = "";
  late List<Map<String, dynamic>> questionsList = [];
  Map<String, List<int>> radioAddedSubQues = {};
  Map<String, List<int>> checkBoxAddedSubQues = {};
  late SharedPreferences prefs;
  bool preventNav = false;

  Timer? _textDraftTimer;

  void _nextPage() async {
    if (preventNav) {
      return;
    }
    preventNav = true;
    Future.delayed(
      const Duration(milliseconds: 210),
      () {
        preventNav = false;
      },
    );

    if (questionsList.elementAt(_currentIndex).entries.first.key ==
        "checkbox") {
      CheckBoxQuestion ques =
          questionsList.elementAt(_currentIndex).values.first;
      if (ques.isRequired! == 1 && ques.selectedOptions.isEmpty) {
        Fluttertoast.showToast(
            msg: Strings.thisQuestionIsCompulsToAns(Get.context!));
        return;
      }
    } else if (questionsList.elementAt(_currentIndex).entries.first.key ==
        "radio") {
      RadioQuestion radioQuestion =
          questionsList.elementAt(_currentIndex).values.first;
      if (radioQuestion.isRequired! == 1 &&
          radioQuestion.selectedOption!.isEmpty) {
        Fluttertoast.showToast(
            msg: Strings.thisQuestionIsCompulsToAns(Get.context!));
        return;
      }
    } else {
      TextQuestion question =
          questionsList.elementAt(_currentIndex).values.first;
      if (question.isRequired! == 1 && question.answer.isEmpty) {
        Fluttertoast.showToast(
            msg: Strings.thisQuestionIsCompulsToAns(Get.context!));
        return;
      }
    }
    //
    if (_currentIndex < questionsList.length - 1) {
      FocusScope.of(context).unfocus();
      Constants.currentJobPostingStep.value++;
      JobDraftService.save(step: Constants.currentJobPostingStep.value);
      // prefs.setString('answer1', questionsList.elementAt(_currentIndex))

      _pageController.nextPage(
          duration: const Duration(milliseconds: 200), curve: Curves.easeInOut);
    } else {
      Constants.questionsList = questionsList;
      Constants.currentJobPostingStep.value++;
      JobDraftService.save(step: Constants.currentJobPostingStep.value);
      await Get.toNamed(AppLinks.job_description_screen);
    }
  }

  void _previousPage() {
    if (preventNav) {
      return;
    }
    preventNav = true;
    Future.delayed(
      const Duration(milliseconds: 210),
      () {
        preventNav = false;
      },
    );
    if (_currentIndex > 0) {
      Constants.currentJobPostingStep.value--;
      JobDraftService.save(step: Constants.currentJobPostingStep.value);
      _pageController.previousPage(
          duration: const Duration(milliseconds: 200), curve: Curves.easeInOut);
      FocusScope.of(context).unfocus();
    } else {
      Constants.currentJobPostingStep.value--;
      JobDraftService.save(step: Constants.currentJobPostingStep.value);
      Get.back();
      setState(() {});
      // Get.offNamed(AppLinks.job_title_screen);
    }
  }

  @override
  void initState() {
    super.initState();
    header = Constants.selectedServiceName;
    questionsList = Constants.questionsList;
    final resume = JobDraftService.takeResume();
    if (resume != null) {
      _currentIndex = resume.index;
      Constants.radioAddedSubQues = resume.radioSubQues;
      Constants.checkBoxAddedSubQues = resume.checkBoxSubQues;
    }
    // Same map objects as in Constants, so what this screen records outlives
    // it and is there again when the user comes back from the title screen.
    radioAddedSubQues = Constants.radioAddedSubQues;
    checkBoxAddedSubQues = Constants.checkBoxAddedSubQues;
    manageLastJob();

    Future.delayed(const Duration(milliseconds: 100), () {
      Constants.titleTVFocus.value = true;
      setState(() {});
    });
  }

  void manageLastJob() async {
    prefs = await SharedPreferences.getInstance();
    prefs.setBool('hasLastJob', true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () {
          if (FocusScope.of(Get.context!).hasFocus) {
            FocusScope.of(Get.context!).unfocus();
          }
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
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
                child: Stack(
                  children: [
                    Center(
                        child: Padding(
                      padding: EdgeInsets.only(left: 8.0.w, right: 32.0.w),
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
          ),
          body: SafeArea(
            child: Column(
              children: [
                Column(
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
                    Obx(() {
                      return Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.only(top: 0.0.h, right: 15.0.w),
                          child: Text(
                            "${Strings.step(Get.context!)} ${Constants.currentJobPostingStep.value}/${Constants.jobPostingSteps}",
                            style: TextStyle(
                                fontSize: 14.5.sp,
                                color: Get.context!.appColors.midGrayColor),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: questionsList.length,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.all(12.0.r),
                        child: Column(
                          children: [
                            questionsList.elementAt(index).entries.first.key ==
                                    "checkbox"
                                ? _buildCheckboxQuestion(
                                    questionsList
                                        .elementAt(index)
                                        .entries
                                        .first
                                        .value,
                                    context)
                                : questionsList
                                            .elementAt(index)
                                            .entries
                                            .first
                                            .key ==
                                        "radio"
                                    ? _buildMCQQuestion(
                                        questionsList
                                            .elementAt(index)
                                            .entries
                                            .first
                                            .value,
                                        context)
                                    : _buildTextQuestion(
                                        questionsList
                                            .elementAt(index)
                                            .entries
                                            .first
                                            .value,
                                        context),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0.r),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 25.0.w, right: 12.0.w),
                          child: FullWidthOutlineButton(
                              text: Strings.back(Get.context!),
                              fontsize: 15.0,
                              color: MyColors.themeRedColor,
                              onPressed: () {
                                _previousPage();
                              }),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 12.0.w, right: 25.0.w),
                          child: FullWidthButtonPrimary(
                              text: Strings.next(context),
                              fontsize: 15.0,
                              color: MyColors.themeRedColor,
                              onPressed: () {
                                _nextPage();
                              }),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxQuestion(
      CheckBoxQuestion question, BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 12.0.h, left: 12.0.w, right: 12.0.w),
            child: Align(
              alignment: Alignment.topLeft,
              child: HeadingTextW600(
                  text: question.question!,
                  centerAlign: false,
                  size: 20,
                  minSize: 17),
            ),
          ),
          SizedBox(height: 6.0.h),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 12.0.w, right: 12.0.w),
              child: Headingdescription(
                  text:
                      question.description == null ? "" : question.description!,
                  centerAlign: false,
                  size: 14,
                  minSize: 10),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8.0.r),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 3,
                  mainAxisSpacing: 3,
                  childAspectRatio: 1,
                ),
                itemCount: question.options?.length ?? 0,
                itemBuilder: (context, index) {
                  return _buildCheckboxOption(
                      question.options!.elementAt(index), question);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------ sub-questions
  //
  // A sub-question goes into questionsList as the very same map object that
  // sits in its option's questionsList, so it is found again by identity.
  // Stored positions went stale as soon as anything was inserted or removed
  // in front of them.

  int _indexOf(Map<String, dynamic> question) =>
      questionsList.indexWhere((q) => identical(q, question));

  /// Options currently chosen on [question]; none for a text question.
  List<QuestionOption> _chosenOptions(Map<String, dynamic> question) {
    final entry = question.entries.first;
    if (entry.key == "checkbox") {
      CheckBoxQuestion ques = entry.value;
      return (ques.options ?? const <QuestionOption>[])
          .where((o) => o.selected)
          .toList();
    }
    if (entry.key == "radio") {
      RadioQuestion ques = entry.value;
      return (ques.options ?? const <QuestionOption>[])
          .where((o) => o.id != null && o.id == ques.selectedOptionId)
          .toList();
    }
    return const [];
  }

  /// Inserts [option]'s sub-questions after position [at]. Each is followed
  /// by the sub-questions of answers it still holds from earlier, so nothing
  /// below it goes missing. Returns the position after the last insert.
  int _insertSubQuestions(int at, QuestionOption option) {
    var next = at + 1;
    for (final sub in option.questionsList) {
      if (_indexOf(sub) != -1) continue;
      questionsList.insert(next, sub);
      Constants.jobPostingSteps++;
      next++;
      for (final chosen in _chosenOptions(sub)) {
        next = _insertSubQuestions(next - 1, chosen);
      }
    }
    return next;
  }

  /// Removes [option]'s sub-questions together with everything they in turn
  /// added, wherever they sit in the list now.
  void _removeSubQuestions(QuestionOption option) {
    for (final sub in option.questionsList) {
      if (_indexOf(sub) == -1) continue;
      for (final chosen in _chosenOptions(sub)) {
        _removeSubQuestions(chosen);
      }
      questionsList.removeAt(_indexOf(sub));
      Constants.jobPostingSteps--;
    }
  }

  int _positionOf(Object question) {
    final index =
        questionsList.indexWhere((q) => identical(q.values.first, question));
    return index == -1 ? _currentIndex : index;
  }

  void _setCheckboxOption(
      CheckBoxQuestion question, QuestionOption option, bool selected) {
    setState(() {
      option.selected = selected;
      if (selected) {
        if (!question.selectedOptionsIds.contains(option.id)) {
          question.selectedOptions.add(option.optionText!);
          question.selectedOptionsIds.add(option.id!);
        }
        _insertSubQuestions(_positionOf(question), option);
      } else {
        question.selectedOptions.remove(option.optionText);
        question.selectedOptionsIds.remove(option.id);
        _removeSubQuestions(option);
      }
    });
    JobDraftService.save(step: Constants.currentJobPostingStep.value);
  }

  void _selectRadioOption(RadioQuestion question, QuestionOption option) {
    setState(() {
      for (final previous in question.options ?? const <QuestionOption>[]) {
        if (previous.id == question.selectedOptionId &&
            !identical(previous, option)) {
          _removeSubQuestions(previous);
        }
      }
      question.selectedOption = option.optionText!;
      question.selectedOptionId = option.id!;
      _insertSubQuestions(_positionOf(question), option);
    });
    JobDraftService.save(step: Constants.currentJobPostingStep.value);
  }

  Widget _buildCheckboxOption(
      QuestionOption option, CheckBoxQuestion question) {
    bool selectAnswer = option.selected;
    return Padding(
      padding: EdgeInsets.all(5.0.r),
      child: GestureDetector(
        onTap: () => _setCheckboxOption(question, option, !option.selected),
        child: Card(
          color: Get.context!.appColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0.r),
            side: BorderSide(
              color: Get.context!.appColors.silverColor,
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    question.hasIcon == 1 &&
                            option.icon != null &&
                            option.icon!.url != null
                        ? SvgPicture.network(
                            option.icon!.url!,
                            color: Get.context!.appColors.blackColor,
                            width: 40.w,
                            height: 40.h,
                          )
                        : const Center(
                            child: SizedBox(),
                          ),
                    SizedBox(height: 5.h),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 4.0.w, right: 4.0.w, bottom: 5.0.h, top: 5.0.h),
                      child: option.optionText != null
                          ? Headingdescription(
                              text: option.optionText!,
                              centerAlign: true,
                              size: 14,
                              minSize: 11)
                          : const Text("N/A"),
                    )
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Checkbox(
                  side: BorderSide(
                    color: Get.context!.appColors.blackColor,
                    width: 2.0.w,
                  ),
                  value: selectAnswer,
                  onChanged: (bool? value) =>
                      _setCheckboxOption(question, option, value ?? false),
                  activeColor: const Color(MyColors.themeRedColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMCQOptions(QuestionOption option, RadioQuestion question) {
    String selectAnswer = question.selectedOption.toString();
    return GestureDetector(
      // Same path as the radio itself: a tap on the card used to set the
      // answer without adding or removing its sub-questions.
      onTap: () => _selectRadioOption(question, option),
      child: Padding(
        padding: EdgeInsets.only(left: 12.0.w, right: 12.0.w),
        child: Card(
          elevation: 0,
          color: selectAnswer == option.optionText
              ? Get.context!.appColors.colorRed200
              : Get.context!.appColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0.r),
            side: BorderSide(
              color: selectAnswer == option.optionText
                  ? const Color(MyColors.themeRedColor)
                  : Get.context!.appColors.silverColor,
            ),
          ),
          child: RadioListTile(
            title: Text(option.optionText!),
            value: option.optionText,
            groupValue: selectAnswer,
            activeColor: const Color(MyColors.themeRedColor),
            secondary: question.hasIcon == 1 &&
                    option.icon != null &&
                    option.icon!.url != null
                ? SvgPicture.network(
                    option.icon!.url!,
                    width: 28.w,
                    color: Get.context!.appColors.blackColor,
                    height: 28.h,
                  )
                : const SizedBox(),
            onChanged: (value) => _selectRadioOption(question, option),
          ),
        ),
      ),
    );
  }

  Widget _buildMCQQuestion(RadioQuestion question, BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 0,
        color: Get.context!.appColors.cardGrayColor50,
        child: Padding(
          padding: EdgeInsets.only(bottom: 8.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Question Title
              Padding(
                padding:
                    EdgeInsets.only(top: 12.0.h, left: 20.0.w, right: 20.0.w),
                child: HeadingTextW600(
                  text: question.question ?? '',
                  centerAlign: false,
                  size: 18,
                  minSize: 15,
                ),
              ),
              // Question Description
              Padding(
                padding:
                    EdgeInsets.only(left: 20.0.w, top: 10.0.h, right: 20.0.w),
                child: Headingdescription(
                    text: question.description ?? '',
                    centerAlign: false,
                    size: 14,
                    minSize: 10),
              ),
              SizedBox(height: 12.h),
              // Options list - scrolls only if needed
              Expanded(
                child: ListView.builder(
                  itemCount: question.options?.length ?? 0,
                  itemBuilder: (context, index) {
                    return _buildMCQOptions(
                      question.options![index],
                      question,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextQuestion(TextQuestion question, BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 0,
        color: Get.context!.appColors.cardGrayColor50,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding:
                      EdgeInsets.only(top: 12.0.h, left: 20.0.w, right: 20.0.w),
                  child: HeadingTextW600(
                      text: question.question!,
                      centerAlign: false,
                      size: 20,
                      minSize: 17),
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding:
                      EdgeInsets.only(left: 20.0.w, top: 15.0.h, right: 20.0.w),
                  child: Headingdescription(
                      text: question.description == null
                          ? ""
                          : question.description!,
                      centerAlign: false,
                      size: 16,
                      minSize: 12),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(20.0.w),
                child: TextField(
                  onSubmitted: (value) {
                    _nextPage();
                  },
                  controller: question.editField(question.editField.value),
                  onChanged: (value) {
                    question.answer = value;
                    _textDraftTimer?.cancel();
                    _textDraftTimer =
                        Timer(const Duration(milliseconds: 500), () {
                      JobDraftService.save(
                          step: Constants.currentJobPostingStep.value);
                    });
                  },
                  cursorColor: const Color(MyColors.themeRedColor),
                  decoration: InputDecoration(
                      fillColor: Get.context!.appColors.whiteColor,
                      filled: true,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(9.0.r),
                          borderSide: const BorderSide(
                              color: Color(MyColors.themeRedColor))),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(9.0.r),
                          borderSide: const BorderSide(
                              color: Color(MyColors.themeRedColor)))),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
