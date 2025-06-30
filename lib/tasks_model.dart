import 'package:flutter/material.dart';

class TasksModel {
  final int taskCount;
  final String taskTitle;
  final Widget? navigateTo;

  TasksModel({
    required this.taskCount,
    required this.taskTitle,
    this.navigateTo,
  });
}