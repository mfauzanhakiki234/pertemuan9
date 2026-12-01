import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  final RxInt count = 0.obs;
  int manualCount = 0;

  void _checkMilestone(int value) {
    if (value > 0 && value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Counter mencapai kelipatan 10: $value',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.shade600,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12),
      );
    }
  }

  void incrementObs() {
    count.value++;
    _checkMilestone(count.value);
  }

  void decrementObs() {
    if (count.value > 0) {
      count.value--;
    }
  }

  void confirmResetObs() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya, Reset',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      onConfirm: () {
        count.value = 0;
        Get.back();
      },
    );
  }

  void incrementManual() {
    manualCount++;
    update();
    _checkMilestone(manualCount);
  }

  void decrementManual() {
    if (manualCount > 0) {
      manualCount--;
      update();
    }
  }

  void confirmResetManual() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textConfirm: 'Ya, Reset',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      onConfirm: () {
        manualCount = 0;
        update();
        Get.back();
      },
    );
  }
}