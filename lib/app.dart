import 'package:youtub_mvvm_mvc/res/app_translations/app_translations.dart';
import 'package:youtub_mvvm_mvc/res/routes/routes.dart';
import 'export.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(    
      translations: AppTranslations(),
      locale: const Locale('bn', 'BD'),
      fallbackLocale: const Locale('en', 'US'),
      title: title,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      // home: const SplashScreen(),
      initialRoute: RoutesName.splash,
      getPages: AppRoutes.appRoutes(),
    );
  }
}
