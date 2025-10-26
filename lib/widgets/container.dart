import 'package:flutter/material.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({super.key, required this.height, required this.widght, required this.color});
  final double height;
  final double widght;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widght,
      height: height,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text('Custom'),
      ),
    );
  }
}

class ContainerRectangle extends StatelessWidget {
  const ContainerRectangle({super.key, required this.widght, required this.height, required this.color});
  final double widght;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widght,
      height: height,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.rectangle,
      ),
      child: Center(
        child: Text('Custom'),
      ),
    );
  }
}