import 'package:taskit/src/logger/dc_logger.dart';

import 'localization_extension.dart';

class StringStore {
  StringStore._();

  static Map<String, Map<String, String>> strings = stringsFallback;

  static const Map<String, Map<String, String>> stringsFallback =
      <String, Map<String, String>>{
    "en": {
      "app_name": "Fly",
      "excel": "Excel",
      "json": "JSON",
      "month": "Month",
      "first_name": "First Name",
      "last_name": "Last Name",
      "email": "Email",
      "phone_number": "Phone Number",
      "app_settings": "App Settings",
      "app_language": "App Language",
      'ask_question': 'Ask Question',
      'close': 'Close',
      "currency": "Currency",
      "push_notification": "Push Notification",
      "dark_mode": "Dark mode",
      "app_version_label": "App Version v",
      "app_copyright_text": "Nexa@2023",
      "logout": "Logout",
      "login_signup": "Login/Signup",
      "edit": "Edit",
      "company_name": "Company Name",
      "date": "Date",
      "delete": "Delete",
      "reset_password": "Reset Password",
      "open_email_app": "Open Email App",
      "greeting_forgot_password": "Forgot Password?",
      "description_forgot_password": "We are here to help you.",
      "msg_resent_email_sent":
          "We have sent a link to reset your password to your email {}",
      "greeting_login_page": "Welcome !",
      "description_login_page": "Sign In to access your account",
      "msg_sign_up_prompt": "Don't have an account?",
      "msg_sign_in_prompt": "Already have an account?",
      "password": "Password",
      "greeting_signup_page": "Welcome !",
      "description_signup_page": "Sign up to your account",
      "terms_condition": "Terms & Conditions",
      "privacy_policy": "Privacy Policy",
      "msg_success_account_created":
          "Your account has been created successfully.",
      "add": "Add",
      'action_ok': 'OK',
      'action_cancel': 'Cancel',
      'action_delete': 'Delete',
      'title_language': 'Language',
      'title_theme': 'Brightness',
      'title_tags': 'Tags',
      'title_members': 'Members',
      'action_reopen': 'Reopen',
    },
    "gu": {
      "title_app_setting": "એપ્લિકેશન સેટિંગ્સ",
    },
    "hi": {
      "title_app_setting": "ऐप सेटिंग्स",
    },
  };

  static String? identifyKeyByValue(String value) {
    logD("Input value is $value");
    if (value.isEmpty) {
      return null;
    }

    if (strings['en']!.containsValue(value)) {
      final key = strings['en']!.getKeyByValue(value);
      if (key != null) {
        logD("Key found by value => value : $value == key : $key");
        return key;
      }
    }
    return null;
  }
}
