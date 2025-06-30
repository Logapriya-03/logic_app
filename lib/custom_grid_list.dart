import 'package:flutter/material.dart';
import 'package:logic_app/empty_screen.dart';
import 'package:logic_app/tasks_model.dart';

class CustomGridList extends StatelessWidget {
  const CustomGridList({super.key, required this.tasksModel});

  final List<TasksModel> tasksModel;

  @override
  Widget build(BuildContext context) {
    void navigateToScreen(Widget screenName) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (ctx) => screenName));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.count(
        crossAxisCount: 3,
        crossAxisSpacing: 20.0,
        mainAxisSpacing: 20.0,
        children:
            tasksModel.map((tasks) {
              return GestureDetector(
                onTap: () {
                  if (tasks.navigateTo != null) {
                    navigateToScreen(tasks.navigateTo!);
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (ctx) => EmptyScreenText()),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(width: 1.5, color: Colors.black12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.note_alt, color: Colors.orange),
                          SizedBox(width: 5.0),
                          Text('Task - ${tasks.taskCount}'),
                        ],
                      ),
                      Text(tasks.taskTitle, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
