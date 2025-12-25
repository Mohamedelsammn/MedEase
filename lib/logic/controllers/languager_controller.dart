import 'dart:ui';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:medease/utilis/string.dart';

class LanguageController extends GetxController {
  GetStorage storage = GetStorage();
  var langLocal = ene;

  @override
  void onInit() {
    super.onInit();
    
    langLocal = storage.read("l") ?? ene;
  }

  void saveLanguage(String lang) {
    storage.write("l", lang);
    langLocal = lang;
    update();
  }

  void changeLanguage(String typeLang) {
    var locale = Locale(typeLang);
    
    Get.updateLocale(locale);
    saveLanguage(typeLang);
    update();
  }

   String getCurrentLanguage() {
    return langLocal;
  }
}
