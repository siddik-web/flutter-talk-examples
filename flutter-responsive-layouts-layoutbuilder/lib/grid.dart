import 'package:flutter/material.dart';

Widget gridExample() => GridView.extent(
  maxCrossAxisExtent: 220,
  mainAxisSpacing: 12,
  crossAxisSpacing: 12,
  padding: const EdgeInsets.all(12),
  children: List.generate(12, (i) => Card(child: Center(child: Text('$i')))),
);
