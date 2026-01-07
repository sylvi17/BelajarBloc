import 'package:belajarbloc_app/bloc/persegipanjang_bloc.dart';
import 'package:belajarbloc_app/pages/persegipanjang_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() {
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => PersegiPanjangBloc())
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hitung Persegi Panjang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: PersegiPanjangPage(),
    );
  }
}
