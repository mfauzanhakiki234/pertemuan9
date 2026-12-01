import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import 'counter_builder_page.dart';

class CounterObxPage extends StatelessWidget {
  CounterObxPage({super.key});

  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - Obx'),
        actions: [
          TextButton.icon(
            onPressed: () => Get.to(() => CounterBuilderPage()),
            icon: const Icon(Icons.swap_horiz, color: Colors.white),
            label: const Text(
              'GetBuilder',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Versi 1: Obx (Reactive Otomatis)',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Obx(
                  () => Text(
                '${controller.count.value}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: controller.incrementObs,
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah'),
                ),
                ElevatedButton.icon(
                  onPressed: controller.decrementObs,
                  icon: const Icon(Icons.remove),
                  label: const Text('Kurang'),
                ),
                OutlinedButton.icon(
                  onPressed: controller.confirmResetObs,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}