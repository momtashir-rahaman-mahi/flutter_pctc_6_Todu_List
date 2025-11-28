import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int count=0;

  increment()
  {
    setState(()
    {
      count++;
      print(count);

    });
  }
   decrement()
   {
     setState(() {
       count--;
     });
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text(" Counting App ",style: TextStyle(fontSize: 40),),
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
      ),
      body: Center(
      child: Text(count.toString(),style:
      TextStyle(fontSize: 40,color: Colors.black,fontWeight: FontWeight.bold),),
      ),
      floatingActionButton: FloatingActionButton(onPressed: increment,child: Icon(Icons.add),),
     /// floatingActionButton: FloatingActionButton(onPressed: decrement,child: Icon(Icons.add),),


    );
  }
}
