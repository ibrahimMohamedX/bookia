import 'package:bookia/core/route/routes.dart';
import 'package:bookia/core/services/api/dio_provider.dart';
import 'package:bookia/utils/colors.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioProvider.init();
  runApp(const Bookia());
}

class Bookia extends StatelessWidget {
  const Bookia({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: ColorsData.White,
        fontFamily: 'DM Serif Display',
      ),
      routerConfig: Routes.routes,
    );
  }
}
