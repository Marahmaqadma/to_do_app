import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:to_do_app/core/theme/app_colors.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String? description;
  final DateTime reminderTime;
  final bool isCompleted;
  final ValueChanged<bool?>? onToggle;
  final VoidCallback? onTap;      // ← جديد
  final VoidCallback? onDelete;   // ← جديد

  const TaskCard({
    super.key,
    required this.title,
    required this.reminderTime,
    required this.isCompleted,
    this.description,
    this.onToggle,
    this.onTap,                   // ← جديد
    this.onDelete,                // ← جديد
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(       // ← جديد: الضغط على الكارد بيفتح التعديل
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(value: isCompleted, onChanged: onToggle),
                Expanded(child: Text(title)),
                IconButton(               // ← جديد: زر الحذف
                  icon: const Icon(Icons.delete_outline, color: AppColors.error),
                  onPressed: onDelete,
                ),
              ],
            ),
            if (description != null && description!.isNotEmpty)   // ← تعديل
              Text(description!),
            Text(DateFormat('dd/MM/yyyy  hh:mm a').format(reminderTime)),
          ],
        ),
      ),
    );
  }
}