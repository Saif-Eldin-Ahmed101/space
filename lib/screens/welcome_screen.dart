import 'package:flutter/material.dart';
import '../widgets/space_background.dart';
import '../widgets/primary_button.dart';
import 'planet_explorer_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SpaceBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(26, 22, 26, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: const [
                  Icon(Icons.public, color: Color(0xFFE9434B), size: 25),
                  SizedBox(width: 9),
                  Text('SPACE EXPLORER', style: TextStyle(letterSpacing: 2.4, fontSize: 12, fontWeight: FontWeight.w800)),
                ]),
                const Spacer(),
                const Text('Explore\nThe Universe', style: TextStyle(fontSize: 43, height: 1.04, fontWeight: FontWeight.w900, letterSpacing: -.8)),
                const SizedBox(height: 14),
                Text('A journey through the wonders of our solar system.', style: TextStyle(fontSize: 15, height: 1.5, color: Colors.white.withOpacity(.68))),
                const Spacer(),
                Center(
                  child: SizedBox(
                    height: 260,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Frame 1.png',
                          height: 260,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                PrimaryButton(
                  label: 'Start Exploring',
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PlanetExplorerScreen())),
                ),
                const SizedBox(height: 12),
                Center(child: Text('DISCOVER • LEARN • EXPLORE', style: TextStyle(fontSize: 10, letterSpacing: 2, color: Colors.white.withOpacity(.42)))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
