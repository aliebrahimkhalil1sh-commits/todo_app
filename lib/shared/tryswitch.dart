import 'package:flutter/material.dart';

class Tryswitch extends StatefulWidget {
  const Tryswitch({super.key});

  @override
  State<Tryswitch> createState() => _TryswitchState();
}

class _TryswitchState extends State<Tryswitch> {
   bool schvalue = false;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      activeColor: Colors.amber,
      activeThumbColor: Colors.blue,
      inactiveThumbColor: Colors.deepPurpleAccent,
      inactiveThumbImage: AssetImage("assets/splash.png"),
      inactiveTrackColor: Colors.green,
      activeTrackColor: Colors.red,


      value: schvalue,
      onChanged: (v) {
        setState(() {
          schvalue = v;
        });
      },
    );
  }
}
