import 'package:get/get_navigation/get_navigation.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'hi': 'hello',
          'name': 'What is your Name',
        },
        'bn_BD': {
          'hi': 'হাই',
          'name': 'আপনার নাম কি',
        }
      };
}
