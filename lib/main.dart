import 'package:flutter/material.dart';
import 'homepage.dart';
import 'nextpage.dart';

void main() {
  runApp(const ComicApp());
}

class ComicApp extends StatelessWidget {
  const ComicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kumpulan Komik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        textTheme: Theme.of(context).textTheme.apply(bodyColor: const Color(0xFF111111)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/next': (context) => const NextPage(),
      },
    );
  }
}
