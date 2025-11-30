
import 'package:flutter/material.dart';
import 'package:flutter_base/pages/main/index.dart';

Widget getRootWidget(){
  return MaterialApp(
    routes: getRootRoutes(),
  );
}
Map<String, Widget Function(BuildContext)> getRootRoutes(){
  return {
    '/': (context) => const MainPage(),
    '/login': (context) => Text('Login Page'),
  };
}
