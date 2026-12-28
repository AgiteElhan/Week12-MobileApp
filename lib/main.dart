import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pertemuan_12/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:pertemuan_12/notification_service.dart';
import 'package:pertemuan_12/screens/dashboard_screen.dart';
import 'package:pertemuan_12/screens/login_page.dart';
import 'package:pertemuan_12/screens/home_page.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(
     firebaseMessagingBackgroundHandler,
  );

  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Week9 agit',
      navigatorKey: navigatorKey,

      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (snapshot.hasData) {
            return DashboardScreen(
              key: ValueKey(snapshot.data!.uid),
              user: snapshot.data!,
            );
          }

          return LoginPage();
        },
      ),
    );
  }
}