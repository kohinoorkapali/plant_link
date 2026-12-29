import 'package:material_ui/material_ui.dart';
import 'package:plant_link/pages/seller_dashboard_page.dart';
import 'package:plant_link/pages/splash_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlantLink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColorsWidget.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColorsWidget.primary),
      ),
      home: const SellerDashboardPage(),
    );
  }
}
