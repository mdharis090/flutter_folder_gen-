import 'package:flutter/material.dart';
import '../../core/storage/local_storage.dart';
import '../../core/constants/app_constants.dart';
import '../../routes/app_routes.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    final token = LocalStorage.getString(AppConstants.tokenKey);
    Navigator.pushReplacementNamed(
      context,
      token != null ? AppRoutes.home : AppRoutes.login,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: FlutterLogo(size: 80)),
    );
  }
}
