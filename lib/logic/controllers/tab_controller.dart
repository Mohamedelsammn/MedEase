// ignore_for_file: non_constant_identifier_names

import 'package:get/get.dart';
import 'package:medease/view/screens/pages/pharmacy/history.dart';
import 'package:medease/view/screens/pages/hospital_tab_bar/available.dart';
import 'package:medease/view/screens/pages/hospital_tab_bar/busy.dart';
import 'package:medease/view/screens/pages/pharmacy/ongoing.dart';
import 'package:medease/view/screens/pages/tabBar/cancled_screen.dart';
import 'package:medease/view/screens/pages/tabBar/complete._screen.dart';
import 'package:medease/view/screens/pages/tabBar/upcomming_screen.dart';

class TabBarController extends GetxController {
  bool isSwitch = false;

  void Switch() {
    isSwitch = !isSwitch;
    update();
  }

  var orderList = [
    Ongoing(),
    const History(),
  ].obs;

  final tabs = [
    UpComming(),
     Completed(),
    Cancled(),
  ].obs;

  final hospitalTapList = [Available(), BusyHospitals()].obs;
}
