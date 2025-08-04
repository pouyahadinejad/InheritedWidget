import 'package:flutter/material.dart';
import 'package:state/models/state_model.dart';


class ChangeCounter extends StatefulWidget {
  final Widget child;
  const ChangeCounter({super.key,required this.child});

  @override
  State<ChangeCounter> createState() => ChangeCounterState();
}

class ChangeCounterState extends State<ChangeCounter> {
  StateModel stateModel=StateModel();


  void incrementcounter(){
   final counter=stateModel.counter+1;
   final newStateModel=stateModel.copy(counter: counter);
   setState(() {
     stateModel=newStateModel;
   });
  }
  
  void changeBackgroundColor(Color backgroundColor){
    final newStateModel=stateModel.copy(backgroundColor: backgroundColor);
    setState(() {
      stateModel=newStateModel;
    });
  }


  @override
  Widget build(BuildContext context) {
   return MyInheritedWidget(
    stateModel: stateModel,
    counterState: this,
    child: widget.child);
  }
}

class MyInheritedWidget extends InheritedWidget{
  final StateModel stateModel;
  final ChangeCounterState counterState;

  MyInheritedWidget({
    super.key,
    required this.stateModel,
    required super.child,
    required this.counterState,
    });


//   static int? of(BuildContext context){
//   final int? result =context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>()?.counter;
//   return result;
// }

static ChangeCounterState? of(BuildContext context){
  final ChangeCounterState? result =context
  .dependOnInheritedWidgetOfExactType<MyInheritedWidget>()
  ?.counterState;
  return result;
}

  @override
  bool updateShouldNotify(covariant MyInheritedWidget oldWidget) {
    
    return stateModel !=oldWidget.stateModel;
  }

} 