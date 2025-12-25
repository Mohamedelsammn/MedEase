import 'package:get/get.dart';
import 'package:medease/view/screens/pages/bottomNavigationBar/booking_page.dart';
import 'package:medease/view/screens/pages/bottomNavigationBar/home_page.dart';
import 'package:medease/view/screens/pages/bottomNavigationBar/Prescriptions.dart';
import 'package:medease/view/screens/pages/bottomNavigationBar/pharmacy_page.dart';
import 'package:medease/view/screens/pages/bottomNavigationBar/settings.dart';

class MainController extends GetxController {
  RxInt currentIndex = 0.obs;

  final itemsList = [
    HomePage(),
    Booking_Page(),
     Prescriptions(),
    PharmacyPage(),
    SettingScreen()
  ].obs;
}
