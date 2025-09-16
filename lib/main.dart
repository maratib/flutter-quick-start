import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_quick_start/glass_effect.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Flutter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: getContainer(),
    );
  }

  Container getContainer() {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1580895456895-cfdf02e4c23f',
          ),
          fit: BoxFit.cover,
        ),
      ),

      // child: Center(child: GlassEffect()),
      child: DefaultTextStyle(
        style: TextStyle(
          fontSize: 80,
          fontWeight: FontWeight.bold,
          color: Colors.white.withValues(alpha: 0.5),
          shadows: [
            Shadow(
              blurRadius: 10.0,
              color: Colors.black26,
              offset: Offset(2.0, 2.0),
            ),
          ],
        ),
        child: Center(child: GlassEffect()),
      ),
    );
  }
}
