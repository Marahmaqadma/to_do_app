import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/core/services/task_helper.dart';
import 'package:to_do_app/core/theme/app_colors.dart';
import 'package:to_do_app/features/tasks/data/tasks.dart';
import 'package:to_do_app/features/tasks/presentation/widgets/task_list.dart';
import 'package:to_do_app/features/tasks/presentation/widgets/empty_tasks_view.dart';
import 'package:to_do_app/features/tasks/presentation/pages/add_edit_task.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = TaskHelper.getTasks();

  void addTask() async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => const AddEditTaskPage()),
    );
    if (task == null) return;
    setState(() => tasks.add(task));
    TaskHelper.saveTask(task);
  }

  void editTask(Task old) async {
    final task = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => AddEditTaskPage(task: old)),
    );
    if (task == null) return;
    setState(() => tasks[tasks.indexOf(old)] = task);
    TaskHelper.saveTask(task);
  }

  void toggleTask(Task task, bool value) {
    setState(() => task.isCompleted = value);
    TaskHelper.saveTask(task);
  }

  void deleteTask(Task task) {
    setState(() => tasks.remove(task));
    TaskHelper.deleteTask(task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'My Tasks',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.mainText,
          ),
        ),
      ),
      body: tasks.isEmpty
          ? const EmptyTasksView()
          : TaskList(
        tasks: tasks,
        onToggle: toggleTask,
        onTap: editTask,
        onDelete: deleteTask,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: addTask,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}