import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:questionnaire/data/services/database_service.dart';
import 'package:questionnaire/app/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await DatabaseService().initDatabase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  String _getInitialRoute() {
    final storage = GetStorage();
    final email = storage.read('loggedInEmail');
    return (email != null && email.toString().isNotEmpty) 
        ? AppRoutes.home 
        : AppRoutes.login;
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Questionnaire App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: _getInitialRoute(),
      getPages: AppRoutes.routes,
    );
  }
}
