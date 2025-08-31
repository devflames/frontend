import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:pinksurfing/firebase_options.dart';
import 'package:pinksurfing/provider/auth_provider.dart';
import 'package:pinksurfing/provider/call_provider.dart';
import 'package:pinksurfing/provider/user_provider.dart';
import 'package:pinksurfing/screens/authentication/onboard.dart';
import 'package:pinksurfing/screens/authentication/splash_screen.dart';
import 'package:pinksurfing/utils/config/theme_config.dart';
import 'package:pinksurfing/utils/constants/app_routes.dart';
import 'package:pinksurfing/utils/global.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await dotenv.load();
  await SharedData.clearDataFetchedFlag();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  prefs = await SharedPreferences.getInstance();
  await getOnboard();

  if (isOnboard) {
    await updateOnboard();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CallProvider()),
      ],
      child: GetMaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'Pinksurfing',
        theme: AppTheme.brightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        routes: appRoutes,
        initialRoute:
            isOnboard ? OnBoardingScreen.routeName : SplashScreen.routeName,
      ),
    );
  }
}

class SharedData {
  static Future<void> clearDataFetchedFlag() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isHomeDataFetched');
    await prefs.remove('isPaychatDataFetched');
  }
}
