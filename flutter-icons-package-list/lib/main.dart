import 'package:flutter/material.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

void main() => runApp(const MaterialApp(home: IconsPage()));

class IconsPage extends StatelessWidget {
  const IconsPage({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Wrap(children: [
          Icon(Mdi.home),
          FaIcon(FontAwesomeIcons.github),
          Icon(TablerIcons.home),
        ]),
      );
}
