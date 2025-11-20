import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flame2/bloc/game/cubit/game_cubit.dart';
import 'package:flame2/splash_screen.dart';
import 'package:flame2/widgets/audio_helper.dart';
import 'package:flame2/widgets/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  await Firebase.initializeApp();

  await FirebaseAnalytics.instance.setConsent(
    adStorageConsentGranted: true,
    analyticsStorageConsentGranted: true,
  );

  await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GameCubit(getIt<AudioHelper>())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flappy Game',
        navigatorObservers: [
          FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
        ],
        home: SplashScreen(),
      ),
    );
  }
}
