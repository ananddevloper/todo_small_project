import 'package:flutter/material.dart';
import 'package:todo_small_project/modal/todo_modal.dart';

class TodSmallProject extends StatefulWidget {
  const TodSmallProject({super.key});

  @override
  State<TodSmallProject> createState() => _TodSmallProjectState();
}

class _TodSmallProjectState extends State<TodSmallProject> {
  List<TodoModal> listDesign = [];

  var textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'TODO SMALL PROJECT',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return getListHrere(
                    desctipation: listDesign[index].title,
                    index: index,
                    update: listDesign[index].updateValue
                  );
                },
                separatorBuilder: (context, index) =>
                    Divider(color: Colors.transparent),
                
                itemCount: listDesign.length,
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: textController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      labelText: 'Type Here',
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    String rahul = textController.text;
                    TodoModal desigenObject = TodoModal(title: rahul, updateValue: false );
                    listDesign.add(desigenObject);
                    textController.clear();

                    setState(() {});
                  },
                  icon: Icon(Icons.add, size: 40),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Card getListHrere({
    required String desctipation, 
    required int index,
    required bool update,
    }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Checkbox(
              value: update, 
              onChanged: (value) {
                listDesign[index]= TodoModal(title: desctipation , updateValue: value! );
                setState(() {
                  
                });
              }),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    desctipation,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w200),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () {
                listDesign.removeAt(index);
                setState(() {});
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: Colors.red,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.delete),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
