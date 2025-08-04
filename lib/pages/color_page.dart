import 'package:flutter/material.dart';
import 'package:state/states/states_widget.dart';

class ChangeColor extends StatelessWidget {
  const ChangeColor({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 64),
          child: Center(
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  buildColorButton(context,Colors.red,),
                  buildColorButton(context,Colors.orange,),
                  buildColorButton(context,Colors.greenAccent,),
                  buildColorButton(context,Colors.indigo,),
            
              ],),
            ),
          ),
        ),
      ),
    );
  }
}
Widget buildColorButton(BuildContext context,Color color){
  return Container(margin: EdgeInsets.symmetric(vertical: 8),
  child: ElevatedButton(
    style:ElevatedButton.styleFrom(
  backgroundColor: color,
    elevation: 0
  ) ,onPressed: (){final provider =MyInheritedWidget.of(context);
  provider!.changeBackgroundColor(color);
  Navigator.pop(context);
  },
   child: Container(height: 100.0,)),);
}