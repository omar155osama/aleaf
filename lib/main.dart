import 'package:aleaf/features/main%20layout/presentation/view/main_layout_view.dart';
import 'package:aleaf/features/splash/presentation/views/splash_view.dart';
import 'package:aleaf/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const AleafApp());
}

class AleafApp extends StatefulWidget {
  const AleafApp({super.key});

  @override
  State<AleafApp> createState() => AleafAppState();
}

class AleafAppState extends State<AleafApp> {
  @override
  void initState() {
    super.initState();
    initialization();
  }

  Future<void> initialization() async {
    await Future.delayed(const Duration(seconds: 1));
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashView(),
    );
  }
}
