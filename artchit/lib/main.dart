import 'package:flutter/material.dart';
import 'core/storage/local_storage.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';
import 'views/home/home_view.dart';
import 'views/auth/login_view.dart';
import 'views/splash/splash_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MVC App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashView(),
        AppRoutes.home: (_) => const HomeView(),
        AppRoutes.login: (_) => const LoginView(),
      },
    );
  }
}
