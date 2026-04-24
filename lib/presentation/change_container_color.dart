import 'package:change_container_colors/presentation/state/change_container_color_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangeContainerColor extends StatefulWidget {
  const ChangeContainerColor({super.key});

  @override
  State<ChangeContainerColor> createState() => _ChangeContainerColorState();
}

class _ChangeContainerColorState extends State<ChangeContainerColor> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ChangeContainerColorBloc>(context)
        .add(StartChangeingColor());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change container color'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 100,
            bottom: 100,
            left: 25,
            right: 25,
          ),
          child:
              BlocBuilder<ChangeContainerColorBloc, ChangeContainerColorState>(
            builder: (context, state) {
              return Container(color: state.changeColor);
            },
          ),
        ),
      ),
    );
  }
}
