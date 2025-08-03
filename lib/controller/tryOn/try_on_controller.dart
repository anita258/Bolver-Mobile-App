import 'package:get/get.dart';

class VirtualTryOnController extends GetxController {
  RxBool showSplitView = false.obs;
  RxBool showBrightnessOverlay = false.obs;
  RxDouble overlayOpacity = 0.0.obs;
}
