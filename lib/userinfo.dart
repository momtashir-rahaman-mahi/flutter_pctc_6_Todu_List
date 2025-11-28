import 'package:flutter/material.dart';

class userinfo extends StatefulWidget {
  const userinfo({super.key});

  @override
  State<userinfo> createState() => _userinfoState();
}

class _userinfoState extends State<userinfo> {
  List<String>_task=[];
  TextEditingController _textcontrol=TextEditingController();

  _addtask()
  {
    if(_textcontrol.text.isNotEmpty)
    {
      setState(() {
        _task.add(_textcontrol.text);
        _textcontrol.clear();
      });
     /// print(_task);
    }
  }

  _removetask(int index)
  {
    setState(()
    {
      _task.removeAt(index);
    });
  }

  _removeall()
  {
    setState(()
    {

      _task.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple To Do List",style: TextStyle(color: Colors.lightGreen.shade700,fontSize: 40),),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20,),
            TextField(
                controller: _textcontrol,
              decoration: InputDecoration(
                hintText: 'Enter The Text',
                hintStyle: TextStyle(color: Colors.black,fontSize: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
                suffixIcon: IconButton(onPressed: ()=>_addtask(), icon: Icon(Icons.add)),  /// This  line is working  CHAT-GPT  CODE
               /// suffixIcon: IconButton(onPressed: _addtask, icon: Icon(Icons.add)),     /// This  line is working  CHAT-GPT  CODE

              /////  suffixIcon: IconButton(onPressed: ()=>_addtask, icon: Icon(Icons.add)),   /// A line ta kaj korba na ,sir er code problem ase

              ),
            ),
               SizedBox(height: 20),
            Expanded(
              child: ListView.builder
                (
                  itemCount: _task.length,
                  itemBuilder: (context,index)
                  {
                    return Card(
                      child: ListTile(
                        title: Text(_task[index]),
                        trailing: IconButton(onPressed:()=> _removetask(index), icon: Icon(Icons.delete)),
                      ),

                    );
                  }
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: _removeall,child: Icon(Icons.delete_forever,),

    ),
    );
  }
}
