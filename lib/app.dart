import 'package:classwork_three/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Classwork 3",
      debugShowCheckedModeBanner: false,
      home: DashboardPage(),
    );
  }
}
