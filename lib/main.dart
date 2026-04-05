import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/data_provider.dart';
import 'providers/dashboard_provider.dart';
import 'providers/detection_provider.dart';
import 'providers/gallery_provider.dart';
import 'providers/profile_provider.dart';
import 'providers/rover_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const AgroSprayApp());
}

class AgroSprayApp extends StatelessWidget {
  const AgroSprayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..initialize()),
        ChangeNotifierProvider(
          create: (_) => DashboardProvider()..loadDemoData(),
        ),
        ChangeNotifierProvider(
          create: (_) => DetectionProvider()..loadRecentHistory(),
        ),
        ChangeNotifierProvider(
          create: (_) => RoverProvider()..loadRecentLogs(),
        ),
        ChangeNotifierProvider(
          create: (_) => DataProvider()..loadDashboardData(),
        ),
        ChangeNotifierProvider(create: (_) => ProfileProvider()..loadProfile()),
        ChangeNotifierProvider(
          create: (_) => GalleryProvider()..loadGalleryItems(),
        ),
      ],
      child: const AgroSprayAppRoot(),
    );
  }
}
