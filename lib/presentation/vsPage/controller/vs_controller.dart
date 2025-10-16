import 'dart:async';
import 'package:assessment/core/router/app_routes_config.dart';
import 'package:get/get.dart';

class VsController extends GetxController {
  final RxString timer = '20'.obs;
  Timer? _timer;
  int _remainingSeconds = 20;

  void startTimer() {
    _remainingSeconds = 20;
    timer.value = '20';
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _remainingSeconds--;
      this.timer(_remainingSeconds.toString());
      if (_remainingSeconds == 13) {
        Get.offNamed(RouterName.GAME);
        _timer?.cancel();
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  @override
  void onClose() {
    stopTimer();
    super.onClose();
  }
}
