import 'package:flutter/material.dart';
import 'package:logic_app/custom_grid_list.dart';
import 'package:logic_app/easy_tasks/counter/counter_screen.dart';
import 'package:logic_app/easy_tasks/even_or_odd/filter_numbers_screen.dart';
import 'package:logic_app/easy_tasks/palindrome_checker/palindrome_checker.dart';
import 'package:logic_app/tasks_model.dart';

import 'easy_tasks/cubit_usage/data_usage_screen.dart';
import 'easy_tasks/isolate/isolate_demo_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  int taskIndex = 0;

  void onChangedIndex(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  final List<TasksModel> easyTasks = [
    TasksModel(taskCount: 1, taskTitle: 'Counter with Reset', navigateTo: CounterScreen()),
    TasksModel(taskCount: 2, taskTitle: 'Palindrome Checker', navigateTo: PalindromeChecker()),
    TasksModel(taskCount: 3, taskTitle: 'Even/Odd Number List', navigateTo: FilterNumbersScreen()),
    TasksModel(taskCount: 4, taskTitle: 'Product Price Calculator'),
    TasksModel(taskCount: 5, taskTitle: 'Custom Login Logic'),
    TasksModel(taskCount: 6, taskTitle: 'Cubit Usage', navigateTo: CubitUsageScreen()),
    TasksModel(taskCount: 7, taskTitle: 'Isolate Demo', navigateTo: IsolateDemoScreen()),
  ];

  final List<TasksModel> normalTasks = [
    TasksModel(taskCount: 1, taskTitle: 'Dynamic List of Text fields'),
    TasksModel(taskCount: 2, taskTitle: 'Todo List with checkboxes'),
    TasksModel(taskCount: 3, taskTitle: 'Dynamic Expense splitter'),
    TasksModel(taskCount: 4, taskTitle: 'Survey form with dynamic questions'),
    TasksModel(taskCount: 5, taskTitle: 'Shopping List builder'),
    TasksModel(taskCount: 6, taskTitle: 'Live score Tracker'),

  ];

  final List<TasksModel> hardTasks = [
    TasksModel(taskCount: 1, taskTitle: 'Dynamic Dropdown with live builder'),
    TasksModel(taskCount: 2, taskTitle: 'Drag and drop List Builder'),
    TasksModel(taskCount: 3, taskTitle: 'Form builder with dynamic validation'),
    TasksModel(taskCount: 4, taskTitle: 'Mini spreadsheet'),
    TasksModel(taskCount: 5, taskTitle: 'Dynamic Poll system'),
    TasksModel(taskCount: 6, taskTitle: 'Nested Comment Thread'),
    TasksModel(taskCount: 7, taskTitle: 'Multi step form with review'),
  ];

  Widget _customPages(int index) {
    switch (index) {
      case 0:
        return CustomGridList(tasksModel: easyTasks);
      case 1:
        return CustomGridList(tasksModel: normalTasks);
      case 2:
        return CustomGridList(tasksModel: hardTasks);
      default:
        return CustomGridList(tasksModel: []);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Logic App'),),
      body: _customPages(currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.task_outlined, color: Colors.orange),
            label: 'Level-1',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task_outlined, color: Colors.orange),
            label: 'Level-2',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.task_outlined, color: Colors.orange),
            label: 'Level-3',
          ),
        ],
        onTap: (value) {
          onChangedIndex(value);
        },
      ),
    );
  }
}
