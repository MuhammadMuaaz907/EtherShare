import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//Services
import './services/navigation_service.dart';

//pages
import './pages/splash_page.dart';
import './pages/login_page.dart';

void main() {
  runApp(
    SplashPage(
      key: UniqueKey(),
      oninitializationcomplete: () {
        runApp(MainApp());
      },
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Chatify",
      theme: ThemeData(
        scaffoldBackgroundColor: Color.fromRGBO(27, 27, 59, 1),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Color.fromRGBO(30, 29, 37, 1.0),
        ),
      ),
      navigatorKey: NavigationService.navigatorkey,
      initialRoute: '/login',
      routes: {'/login': (BuildContext _context) => LoginPage()},
    );
  }
}
