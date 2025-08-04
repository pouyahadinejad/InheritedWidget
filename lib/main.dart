// import 'package:flutter/material.dart';
// void main()=>runApp(MyApp());

// class MyInheritedWidget extends InheritedWidget{
//  final String text;
//   MyInheritedWidget({super.key,required super.child,required this.text});


//  static MyInheritedWidget of(BuildContext context){
//   final MyInheritedWidget? result=context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>();
//   return result!;
//  }
  
//   @override
//   bool updateShouldNotify(covariant MyInheritedWidget oldWidget) {
//     // TODO: implement updateShouldNotify
//     return text!=oldWidget.text;
//   }

// }



// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MyInheritedWidget(
//       text: 'P',
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'App1',
//         theme: ThemeData(
//         primaryColor: Colors.indigo),
//         home: PageOne(),),
//     );
//   }
// }

// class PageOne extends StatelessWidget {
//   const PageOne({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Center(
//         child: PageTwo(),
//       ),
//     );
//   }
// }
// class PageTwo extends StatelessWidget {
//   const PageTwo({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // final mytext=context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>()!.text;
//     final mytext=MyInheritedWidget.of(context).text;
//     return Container(
//       width: 400.0,
//       height: 400.0,
//       color: Theme.of(context).primaryColor,
//       child: Center(
//       child: Text(
//        mytext,style: TextStyle(fontSize: 30.0,color: Colors.white),),),
//     );
//   }
// }



/////////////////////////////////////////////////////////


import 'package:flutter/material.dart';
import 'package:state/pages/color_page.dart';
import 'package:state/pages/counter_page.dart';
import 'package:state/states/states_widget.dart';
void main()=>runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeCounter(
      // counter: 1,
      child: Builder(
        builder: (context) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'App1',
            theme: ThemeData(
              scaffoldBackgroundColor: MyInheritedWidget.of(context)?.stateModel.backgroundColor,
              primaryColor:Colors.white,
              ),
            home: Scaffold(
              appBar: AppBar(),
              body: PageOne(),
              ),
              );
        }
      ),
          );
  }
}


class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    final counter=MyInheritedWidget.of(context)!.stateModel.counter;
    return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$counter ',
                style: TextStyle(fontSize: 100.0),
                ),
                SizedBox(height: 47),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => ChangeColor(),));},
                     child: Text('Change Color')),
                     SizedBox(width: 47),
                     ElevatedButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => IncrementCounter(),));
                     }, 
                     child: Text('Change counter'))
                      ],
                      )
              ],
            ),
          );
  }
}
