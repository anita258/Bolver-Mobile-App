// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:bolver/controller/product/product_controller.dart';

// class BrightnessOverlay extends StatelessWidget {
//   final RxBool showBrightnessOverlay;
//   final RxDouble overlayOpacity;
//   final ProductController productController;

//   const BrightnessOverlay({
//     super.key,
//     required this.showBrightnessOverlay,
//     required this.overlayOpacity,
//     required this.productController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => Positioned(
//         top: 480,
//         left: 0,
//         child: AnimatedOpacity(
//           opacity: showBrightnessOverlay.value ? overlayOpacity.value : 0.0,
//           duration: const Duration(milliseconds: 300),
//           child: Container(
//             width: 420,
//             height: 120,
//             color: Colors.black. withValues(alpha:0.4),
//             child: Column(
//               children: [
//                 SizedBox(
//                   width: 300,
//                   child: Slider(
//                     min: 0,
//                     max: 2,
//                     divisions: 2,
//                     value: productController.brightnessValue.value,
//                     onChanged: (value) {
//                       productController.brightnessValue.value = value;
//                     },
//                     activeColor: Colors.white,
//                     inactiveColor: Colors.white. withValues(alpha:0.6),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 300,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _buildBrightnessButton("Dark", Icons.circle, 0),
//                       _buildBrightnessButton("Original", Icons.circle, 1,
//                           opacity: 0.5),
//                       _buildBrightnessButton(
//                           "Bright", Icons.circle_outlined, 2),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBrightnessButton(String label, IconData icon, int value,
//       {double opacity = 1.0}) {
//     return Column(
//       children: [
//         IconButton(
//           onPressed: () {
//             productController.brightnessValue.value = value as double;
//           },
//           icon: Icon(icon, color: Colors.white. withValues(alpha:opacity)),
//           iconSize: 14,
//         ),
//         Text(
//           label,
//           style: const TextStyle(color: Colors.white, fontSize: 12),
//         ),
//       ],
//     );
//   }
// }
