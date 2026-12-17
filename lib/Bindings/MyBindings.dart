import 'package:get/get.dart';
import 'package:workforceclientapp/Controllers/AccountSuspendedController.dart';
import 'package:workforceclientapp/Controllers/AllChatsContoller.dart';
import 'package:workforceclientapp/Controllers/BlockController.dart';
import 'package:workforceclientapp/Controllers/BlockPeopleController.dart';
import 'package:workforceclientapp/Controllers/ChangeLanguageController.dart';
import 'package:workforceclientapp/Controllers/CreateNewPasswordController.dart';
import 'package:workforceclientapp/Controllers/EndtheOrderController.dart';
import 'package:workforceclientapp/Controllers/EulaController.dart';
import 'package:workforceclientapp/Controllers/ForgotPasswordContoller.dart';
import 'package:workforceclientapp/Controllers/JobPostCompleteController.dart';
import 'package:workforceclientapp/Controllers/JobRecommendationController.dart';
import 'package:workforceclientapp/Controllers/LegalDetailController.dart';
import 'package:workforceclientapp/Controllers/LegalGuidesController.dart';
import 'package:workforceclientapp/Controllers/LoginContoller.dart';
import 'package:workforceclientapp/Controllers/ManageAccountController.dart';
import 'package:workforceclientapp/Controllers/NotificationsContoller.dart';
import 'package:workforceclientapp/Controllers/OPTVerificationController.dart';
import 'package:workforceclientapp/Controllers/OnboardingScreenController.dart';
import 'package:workforceclientapp/Controllers/PasswordUpdatedController.dart';
import 'package:workforceclientapp/Controllers/PickAddressController.dart';
import 'package:workforceclientapp/Controllers/PostedOrderDetailsController.dart';
import 'package:workforceclientapp/Controllers/PostedOrdersController.dart';
import 'package:workforceclientapp/Controllers/PrivacyPolicyController.dart';
import 'package:workforceclientapp/Controllers/ProfileController.dart';
import 'package:workforceclientapp/Controllers/ReportController.dart';
import 'package:workforceclientapp/Controllers/ReviewScreenController.dart';
import 'package:workforceclientapp/Controllers/SelectLanguageController.dart';
import 'package:workforceclientapp/Controllers/SelectServiceController.dart';
import 'package:workforceclientapp/Controllers/SignupContoller.dart';
import 'package:workforceclientapp/Controllers/SplashController.dart';
import 'package:workforceclientapp/Controllers/SupportCentreController.dart';
import 'package:workforceclientapp/Controllers/TermsandConditionController.dart';
import 'package:workforceclientapp/Controllers/ThemeController.dart';
import 'package:workforceclientapp/Controllers/TradesmenDetailController.dart';
import 'package:workforceclientapp/Controllers/UploadJobImagesController.dart';
import 'package:workforceclientapp/views/screens/ClientJobPosting/JobDescriptionScreen.dart';
import 'package:workforceclientapp/views/screens/ClientJobPosting/JobTitleScreen.dart';

class SelectServiceBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<SelectServiceController>(SelectServiceController());
  }
}

class SplashScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}

class SelectLanguageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<SelectLanguageController>(SelectLanguageController());
  }
}

class ChangeLanguageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ChangeLanguageController>(ChangeLanguageController());
  }
}

class OnBoardScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<OnboardingScreenController>(OnboardingScreenController());
  }
}

class LegalGuidesBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<LegalGuidesController>(LegalGuidesController());
  }
}

class LegalDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<LegalDetailController>(LegalDetailController());
  }
}

class LoginScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<LoginContoller>(LoginContoller());
  }
}

class ForgotPasswordBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ForgotPasswordContoller>(ForgotPasswordContoller());
  }
}

class CreateNewPasswordBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<CreateNewPasswordController>(CreateNewPasswordController());
  }
}

class OTPVerificationBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<OTPVerificationController>(OTPVerificationController());
  }
}

class SignupScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<SignUpContoller>(SignUpContoller());
  }
}

class PasswordUpdatedBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<PasswordUpdatedController>(PasswordUpdatedController());
  }
}

class JobDescriptionBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<JobDescController>(JobDescController());
  }
}

class JobTitleBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<JobTitleController>(JobTitleController());
  }
}

class JobPostCompletedBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<JobPostCompleteController>(JobPostCompleteController());
  }
}

class PickAddressBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<PickAddressController>(PickAddressController());
  }
}

class UploadJobImageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<UploadJobImagesController>(UploadJobImagesController());
  }
}

class ReviewScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ReviewScreenController>(ReviewScreenController());
  }
}

class PostedOrdersSectionBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<PostedOrdersController>(PostedOrdersController());
  }
}

class AllChatsBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<AllChatsContoller>(AllChatsContoller());
  }
}

class EndTheOrderBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<EndtheOrderController>(EndtheOrderController());
  }
}

class OrdersDetailsScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<PostedOrderDetailsController>(PostedOrderDetailsController());
  }
}

class JobRecommendationsBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<JobRecommendationController>(JobRecommendationController());
  }
}

class TradesmenDetailScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<TradesmenDetailController>(TradesmenDetailController());
  }
}

class DeleteAccountScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ProfileController>(ProfileController());
  }
}

class UpdatePasswordScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<CreateNewPasswordController>(CreateNewPasswordController());
  }
}

class NotificationSettingScreenBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<NotificationsContoller>(NotificationsContoller());
  }
}

class TermsAndConditionsBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<TermsandconditionController>(TermsandconditionController());
  }
}

class PrivacyPolicyBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<PrivacyPolicyController>(PrivacyPolicyController());
  }
}

class ManageAccountScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<ManageAccountController>(ManageAccountController());
  }
}

class SupportCentreBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<SupportCentreController>(SupportCentreController());
  }
}

class EulaBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<EulaController>(EulaController());
  }
}

class ReportScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<ReportController>(ReportController());
  }
}

class AccountSuspendedBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<AccountSuspendedController>(AccountSuspendedController());
  }
}

class BlockScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<BlockController>(BlockController());
  }
}

class BlockedPeopleScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.put<BlockPeopleController>(BlockPeopleController());
  }
}

class ThemeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ThemeController>(ThemeController());
  }
}
