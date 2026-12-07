import 'package:flutter/material.dart';
import '../models/planet.dart';

class PlanetArt extends StatelessWidget {
  const PlanetArt({
    super.key,
    required this.planet,
    this.size = 230,
    this.showRings = true,
  });

  final Planet planet;
  final double size;
  final bool showRings;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size * 1.25,
      height: size * 1.25,
      child: Image.asset(
        planet.imageAsset,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.public,
          size: size * .7,
          color: planet.accent,
        ),
      ),
    );
  }
}
