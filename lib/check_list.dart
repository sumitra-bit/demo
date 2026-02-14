import 'package:flutter/material.dart';
import 'package:notekit/database/checklist_database.dart';

class CheckLists extends StatefulWidget {
  const CheckLists({super.key});
  @override
  State<StatefulWidget> createState() {
    return CheckListState();
  }
}

class CheckListState extends State<CheckLists> {
  List<Map<String, dynamic>> checklists = [];
  TextEditingController input = TextEditingController();

  Future<void> loadChecklist() async {
    final data = await ChecklistDatabase.instance.getChecklist();
    setState(() {
      checklists = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadChecklist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Check List")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: checklists.length,
              itemBuilder: (context, index) {
                return Row(
                  children: [
                    Checkbox(
                      value: checklists[index]['isChecked'] == 0,
                      onChanged: (bool? val) async {
                        int newValue = val! ? 1 : 0;
                        await ChecklistDatabase.instance.updateCheckbox(
                          checklists[index]['id'],
                          newValue,
                        );
                        await loadChecklist();
                      },
                    ),
                    Expanded(child: Text(checklists[index]['tasks'])),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              controller: input,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(hintText: "Add Checklist"),
              onSubmitted: (value) async {
                if (value.isNotEmpty) {
                  await ChecklistDatabase.instance.insertChecklist({
                    'tasks': value,
                    'isChecked': 1,
                  });
                  input.clear();
                  await loadChecklist();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
