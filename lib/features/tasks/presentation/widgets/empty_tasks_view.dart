import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/core/theme/app_colors.dart';

class EmptyTasksView extends StatelessWidget {
  const EmptyTasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.checklist, size: 80, color: AppColors.primary),
          SizedBox(height: 16),
          Text(
            'No tasks yet',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Tap + to add your first task',
            style: TextStyle(color: AppColors.secondaryText),
          ),
        ],
      ),
    );
  }
}