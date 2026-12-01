import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';

class CounterBuilderPage extends StatelessWidget {
  CounterBuilderPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetBuilder'),
      ),
      body: GetBuilder<CounterController>(
        builder: (controller) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Versi 2: GetBuilder (Manual update())',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Text(
                  '${controller.manualCount}',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  children: [
                    ElevatedButton.icon(
                      onPressed: controller.incrementManual,
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah'),
                    ),
                    ElevatedButton.icon(
                      onPressed: controller.decrementManual,
                      icon: const Icon(Icons.remove),
                      label: const Text('Kurang'),
                    ),
                    OutlinedButton.icon(
                      onPressed: controller.confirmResetManual,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}