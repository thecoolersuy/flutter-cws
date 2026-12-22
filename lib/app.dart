import 'package:classwork_three/pages/dashboard_page.dart';
import 'package:classwork_three/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Classwork 3",
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: DashboardPage(),
    );
  }
}
