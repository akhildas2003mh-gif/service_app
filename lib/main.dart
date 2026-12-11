import 'package:material_ui/material_ui.dart';
import 'package:service_app/views/registration/registration_view.dart';

import 'utils/app_colors.dart';
import 'views/home/home_view.dart';

void main() {
  runApp(const ServiceApp());
}

class ServiceApp extends StatelessWidget {
  const ServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flexible | Home Services',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
        ),
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
      ),
      home: RegistrationView(homeBuilder: (context) => const HomeView()),
    );
  }
}
