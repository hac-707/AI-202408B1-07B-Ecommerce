import 'package:ai_202408b1_ecommerce/controllers/auth_controller.dart';
import 'package:ai_202408b1_ecommerce/screens/authentication/login_screen.dart';
import 'package:ai_202408b1_ecommerce/screens/authentication/splash_screen.dart';
import 'package:ai_202408b1_ecommerce/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main()async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>AuthController()),
      ],
      child: MaterialApp(
        title: 'My Ecommerce',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: LoginScreen()
      ),
    );
  }
}
