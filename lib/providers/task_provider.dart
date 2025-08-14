import 'package:flutter/foundation.dart';
import 'package:todo25/models/task_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> tasks = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  TaskProvider() {
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      _isLoading = true;
      notifyListeners();

      final QuerySnapshot querySnapshot = await _firestore.collection('tasks').get();
      
      tasks.clear();
      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id; // Add the document ID
        final task = TaskModel.fromJson(data);
        tasks.add(task);
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print('Error loading tasks: $e');
    }
  }

  Future<void> addNewTask(TaskModel task) async {
    try {
      final docRef = await _firestore.collection('tasks').add(task.toJson());
      task.id = docRef.id;
      tasks.add(task);
      notifyListeners();
    } catch (e) {
      print('Error adding task: $e');
    }
  }

  Future<void> deleteTask(TaskModel task) async {
    try {
      if (task.id != null) {
        await _firestore.collection('tasks').doc(task.id).delete();
        tasks.remove(task);
        notifyListeners();
      }
    } catch (e) {
      print('Error deleting task: $e');
    }
  }

  Future<void> switchTaskStatus(TaskModel task) async {
    try {
      final int index = tasks.indexOf(task);
      if (index != -1) {
        tasks[index].isCompleted = !tasks[index].isCompleted;
        
        if (task.id != null) {
          await _firestore.collection('tasks').doc(task.id).update({
            'is_completed': tasks[index].isCompleted,
          });
        }
        
        notifyListeners();
      }
    } catch (e) {
      print('Error switching task status: $e');
    }
  }

  Future<void> updateTask(TaskModel task, {String? title, String? subTitle, bool? isCompleted}) async {
    try {
      final int index = tasks.indexOf(task);
      if (index == -1) return;
      
      final Map<String, dynamic> updates = {};
      if (title != null) {
        tasks[index].title = title;
        updates['title'] = title;
      }
      if (subTitle != null) {
        tasks[index].subTitle = subTitle;
        updates['sub_title'] = subTitle;
      }
      if (isCompleted != null) {
        tasks[index].isCompleted = isCompleted;
        updates['is_completed'] = isCompleted;
      }
      
      if (task.id != null && updates.isNotEmpty) {
        await _firestore.collection('tasks').doc(task.id).update(updates);
      }
      
      notifyListeners();
    } catch (e) {
      print('Error updating task: $e');
    }
  }

  Future<void> refreshTasks() async {
    await _loadTasks();
  }
}


