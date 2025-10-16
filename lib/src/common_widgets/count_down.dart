import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CountdownWidget extends StatefulWidget {
  const CountdownWidget({super.key});

  @override
  _CountdownWidgetState createState() => _CountdownWidgetState();
}

class _CountdownWidgetState extends State<CountdownWidget> {
  late Timer _timer;
  int _start = 60;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          timer.cancel();
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$_start',
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}

class CountdownController extends GetxController {
  var start = 60.obs;
  late Timer _timer;

  @override
  void onInit() {
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value == 0) {
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }
}

class CountdownWidgets extends StatelessWidget {
  final CountdownController _controller = Get.put(CountdownController());

  CountdownWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Text(
        '${_controller.start}',
        style: Theme.of(context).textTheme.headlineMedium,
      );
    });
  }
}
