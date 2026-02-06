import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({
    super.key,
    required this.title,
    this.initialCount = 0,
    this.step = 1,
    this.showFab = true,
    this.fabTooltip = 'Increment',
    this.accentColor,
    this.fabLocation = FloatingActionButtonLocation.endFloat,
  });

  final String title;
  final int initialCount;
  final int step;
  final bool showFab;
  final String fabTooltip;
  final Color? accentColor;
  final FloatingActionButtonLocation fabLocation;

  @override
  CounterScreenState createState() => CounterScreenState();
}

class CounterScreenState extends State<CounterScreen> {
  late int _counter;

  @override
  void initState() {
    super.initState();
    _counter = widget.initialCount; // start from the initialCount
  }

  void _incrementCounter() {
    setState(() {
      _counter += widget.step; // increment by the given step
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: widget.accentColor ?? Theme.of(context).primaryColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text('$_counter', style: Theme.of(context).textTheme.headlineSmall),
          ],
        ),
      ),
      floatingActionButton: widget.showFab
          ? FloatingActionButton(
              onPressed: _incrementCounter,
              tooltip: widget.fabTooltip,
              backgroundColor:
                  widget.accentColor ?? Theme.of(context).colorScheme.secondary,
              child: const Icon(Icons.add),
            )
          : null,
      floatingActionButtonLocation: widget.fabLocation,
    );
  }
}
