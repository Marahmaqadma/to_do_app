import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app/core/theme/app_colors.dart';
import 'package:to_do_app/features/tasks/data/tasks.dart';

class AddEditTaskPage extends StatefulWidget {
  final Task? task;
  const AddEditTaskPage({super.key, this.task});

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  DateTime? time;

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      titleController.text = widget.task!.title;
      descriptionController.text = widget.task!.description ?? '';
      time = widget.task!.reminderTime;
    }
  }

  Future<void> pickTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (date == null || !mounted) return;
    final clock = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (clock == null) return;
    setState(() {
      time = DateTime(date.year, date.month, date.day, clock.hour, clock.minute);
    });
  }

  void save() {
    String? error;
    if (titleController.text.trim().isEmpty) {
      error = 'Please enter a title';
    } else if (time == null) {
      error = 'Please pick a time';
    } else if (time!.isBefore(DateTime.now())) {
      error = 'Time must be in the future';
    }

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    final task = Task(
      id: widget.task?.id ?? DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      reminderTime: time!,
    );
    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(
          widget.task == null ? 'New Task' : 'Edit Task',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.mainText,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: pickTime,
            child: Text(
              time == null
                  ? 'Pick date & time'
                  : DateFormat('dd/MM/yyyy  hh:mm a').format(time!),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: save,
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}