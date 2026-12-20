import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/core/services/task_helper.dart';
import 'package:to_do_app/core/theme/app_colors.dart';
import 'package:to_do_app/features/tasks/presentation/pages/tasks_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TaskHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do App',
      theme: ThemeData(colorSchemeSeed: AppColors.primary),
      home: const TasksPage(),
    );
  }
}
