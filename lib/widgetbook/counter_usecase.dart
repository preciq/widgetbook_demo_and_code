import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

// Import the widget from our main app
import 'package:widgetbook_demo_and_code/main.dart'; // adjust package name if different

@widgetbook.UseCase(name: 'Default Counter', type: MyHomePage)
Widget defaultCounterUseCase(BuildContext context) {
  // Return an instance of MyHomePage to showcase
  return const MyHomePage(title: 'Flutter Counter Home');
}
