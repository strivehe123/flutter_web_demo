import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget{
  @override
  _MyAppState createState() => _MyAppState();

}
class _MyAppState extends State<MyApp>{

   List<String>  _food = [
    '鱼香肉丝',
    '红烧肉',
    '青椒肉丝',
    '青椒炒肉',
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        body:GridView.count(
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          crossAxisCount: 2,
          children: List.generate(
            _food.length,
            (index){
              return ChildWidget(food:_food[index],index:index,onDel:(index){
                setState(() {
                  _food.removeAt(index);
                }) ;
              });
            }
          )
        )
      )
    );
  }
}

class ChildWidget extends StatefulWidget{
  final String food;
  final int index;
  final Function(int index)? onDel;
  ChildWidget({Key? key, required this.food, required this.index, this.onDel}):super(key:key);
  @override
  _ChildWidgetState createState() => _ChildWidgetState();
}
class _ChildWidgetState extends State<ChildWidget>{
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
      Container(
      color: Colors.red,
      child: Center(
        child: Text(
          widget.food,
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
          ),
        ),
      ),
    ),
    IconButton(onPressed: ()=>widget.onDel!(widget.index), icon: Icon(Icons.delete,color: Colors.white,))
    ]);
  }
}
