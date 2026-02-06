import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:widgetbook_demo_and_code/counter/counter_screen.dart'; // import the CounterScreen widget

/// Note how each of these use cases allows us to statically represent the widget in a different state.
@widgetbook.UseCase(name: 'Default Counter', type: CounterScreen)
Widget defaultCounterUseCase(BuildContext context) {
  // The default counter screen (starts at 0, step 1, FAB shown)
  return const CounterScreen(title: 'Flutter Counter Home');
}

@widgetbook.UseCase(name: 'Starts at 10', type: CounterScreen)
Widget startsAtTenUseCase(BuildContext context) {
  // Counter starting at 10 instead of 0
  return const CounterScreen(title: 'Flutter Counter Home', initialCount: 10);
}

@widgetbook.UseCase(name: 'No FAB', type: CounterScreen)
Widget noFabUseCase(BuildContext context) {
  // Counter screen without a FloatingActionButton
  return const CounterScreen(title: 'Flutter Counter Home', showFab: false);
}

/// On the other hand, the playground use case allows for dynamic interaction with the widget properties using knobs.
@widgetbook.UseCase(name: 'Playground', type: CounterScreen)
Widget playgroundCounterUseCase(BuildContext context) {
  return CounterScreen(
    title: context.knobs.string(
      label: 'Title',
      initialValue: 'Flutter Counter Home',
    ),
    initialCount: context.knobs.double
        .slider(
          label: 'Initial Count',
          initialValue: 0,
          min: 0,
          max: 100,
          divisions: 100,
        )
        .toInt(),
    step: context.knobs.double
        .slider(
          label: 'Step',
          initialValue: 1,
          min: 1,
          max: 10,
          divisions: 9, // 1 to 10 in steps of 1
        )
        .toInt(),
    showFab: context.knobs.boolean(label: 'Show FAB', initialValue: true),
    fabTooltip: context.knobs.string(
      label: 'FAB Tooltip',
      initialValue: 'Increment',
    ),
    accentColor: context.knobs.color(
      label: 'Accent Color',
      initialValue: Colors.blue,
    ),
    fabLocation: context.knobs.object.dropdown<FloatingActionButtonLocation>(
      label: 'FAB Location',
      options: [
        FloatingActionButtonLocation.endFloat,
        FloatingActionButtonLocation.centerFloat,
        FloatingActionButtonLocation.startFloat,
      ],
    ),
  );
}
