import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/cubit/zeker_cubit.dart';
import 'package:projecrt1/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // توفير الـCubit لكل الشاشات حتى يظل متاحًا بعد الانتقال لشاشة الذكر.
    return BlocProvider(
      create: (_) => ZekerCubit(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()),
    );
  }
}
