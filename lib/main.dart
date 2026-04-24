import 'package:change_container_colors/presentation/change_container_color.dart';
import 'package:change_container_colors/presentation/state/change_container_color_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => ChangeContainerColorBloc(),
        child: ChangeContainerColor(),
      ),
    );
  }
}
