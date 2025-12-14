import 'package:SliceCut/utils/assets.dart';
import 'package:flutter/material.dart';

class Onboard extends StatelessWidget {
  const Onboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.onboardImg),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Text("Welcome", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
