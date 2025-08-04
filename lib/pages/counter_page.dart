import 'package:flutter/material.dart';
import 'package:state/states/states_widget.dart';

class IncrementCounter extends StatefulWidget {
  const IncrementCounter({super.key});

  @override
  State<IncrementCounter> createState() => _IncrementCounterState();
}

class _IncrementCounterState extends State<IncrementCounter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
         Text('vada'),
    ),
    body:
     Center(
      child: 
      ElevatedButton(onPressed: () {
        final provider=MyInheritedWidget.of(context);
        provider!.incrementcounter();
        Navigator.pop(context);
        
      }, child: Text('increment counter'),
      )
    ),
    );
  }
}