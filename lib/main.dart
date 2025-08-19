import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:store_app/core/services/provider_api.dart';
import 'package:store_app/core/services/provider_themes.dart';
import 'package:store_app/core/themes.dart';
import 'package:store_app/features/screens/view/home_screen.dart';
import 'package:store_app/features/screens/view/splash_screen.dart';

import 'core/services/provider_cart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (context) => ProviderAppTheme(),
            ),
            ChangeNotifierProvider(
              create: (context) => ProviderApi(),
            ),
            ChangeNotifierProvider(
              create: (context) => ProviderCart(),
            )
          ],
          builder: (context, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              darkTheme: ThemesApp.darkTheme(context),
              themeMode: Provider.of<ProviderAppTheme>(context).themeMode,
              theme: ThemesApp.lightTheme(context),
              home: const SplashScreen(),
            );
          },
        );
      },
    );
  }
}
