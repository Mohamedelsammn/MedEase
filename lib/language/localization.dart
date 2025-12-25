import 'package:get/get.dart';
import 'package:medease/language/ar.dart';
import 'package:medease/language/en.dart';

import 'package:medease/utilis/string.dart';

class Localization extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        ene: en,
        ara: ar,
      };
}
