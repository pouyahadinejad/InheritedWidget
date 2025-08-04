import 'package:flutter/material.dart';

class StateModel {
  final int counter;
  final Color backgroundColor;
  StateModel({
    this.counter=0,
    this.backgroundColor=Colors.blueGrey,

  });
  StateModel copy({
    int? counter,
    Color? backgroundColor,
  }) =>
  StateModel(
    counter: counter ?? this.counter,
    backgroundColor: backgroundColor ?? this.backgroundColor
  );
}