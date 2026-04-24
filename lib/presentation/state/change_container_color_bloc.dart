import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'change_container_color_event.dart';
part 'change_container_color_state.dart';

class ChangeContainerColorBloc
    extends Bloc<ChangeContainerColorEvent, ChangeContainerColorState> {
  ChangeContainerColorBloc()
      : super(ChangeContainerColorState(changeColor: Colors.blue)) {
    on<ChangeContainerColorEvent>((event, emit) async {
      final colors = [
        Colors.red,
        Colors.amber,
        Colors.green,
        Colors.purple,
        Colors.black,
        Colors.grey,
        Colors.orange,
        Colors.brown,
        Colors.lightGreen,
      ];
      for (int i = 0; i < colors.length; ++i) {
        await Future.delayed(Duration(seconds: 2));
        emit(ChangeContainerColorState(changeColor: colors[i]));
      }
    });
  }
}
