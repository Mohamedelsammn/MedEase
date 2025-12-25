// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:medease/logic/controllers/hospital_controller.dart';
// import 'package:medease/view/widgets/home/category_widget.dart';

// class Category extends StatelessWidget {
//   Category({super.key});

//   final controller = Get.put(HospitalController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text(
//           "Category",
//           style: TextStyle(
//               color: Colors.black, fontSize: 21, fontWeight: FontWeight.w500),
//         ),
//         actions: const [
//           CircleAvatar(
//             radius: 30,
//             backgroundImage: AssetImage("assets/img/h1.png"),
//           ),
//           SizedBox(
//             width: 10,
//           ),
//         ],
//       ),
//       body: GetBuilder<HospitalController>(
//         init: HospitalController(),
//         builder: (_) {
//           return GridView.builder(
//               padding: const EdgeInsets.only(top: 30),
//               itemCount: controller.categoryList.length,
//               gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
//                   maxCrossAxisExtent: 100,
//                   mainAxisSpacing: 2,
//                   crossAxisSpacing: 4,
//                   childAspectRatio: .8),
//               itemBuilder: (context, i) {
//                 return CategoryWidget(
//                   categouryModel: controller.categoryList[i],
//                 );
//               });
//         },
//       ),
//     );
//   }
// }
