import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_technology/controllers/counter_controller.dart';

class CounterScreenTab extends StatefulWidget {
  const CounterScreenTab({super.key});

  @override
  State<CounterScreenTab> createState() => _CounterScreenTabState();
}

class _CounterScreenTabState extends State<CounterScreenTab> {
  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text(
                controller.count.toString(),
                style: TextStyle(fontSize: 80),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    controller.incrementCount();
                  },
                  child: Text('+'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    controller.decrementCount();
                  },
                  child: Text('-'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
