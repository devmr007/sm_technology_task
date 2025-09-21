import 'package:get/get.dart';

class CounterController extends GetxController {
  RxInt count = 0.obs;

  incrementCount() {
    count.value++;
  }

  decrementCount() {
    count.value--;
  }
}
