import 'package:flutter/material.dart';

class Planet {
  const Planet({
    required this.name,
    required this.subtitle,
    required this.about,
    required this.colors,
    required this.accent,
    required this.fact,
    required this.imageAsset,
  });

  final String name;
  final String subtitle;
  final String about;
  final List<Color> colors;
  final Color accent;
  final String fact;
  final String imageAsset;

  static const List<Planet> all = [
    Planet(
      name: 'Mercury',
      imageAsset: 'assets/images/mercury.png',
      subtitle: 'The Swiftest Planet',
      about: 'Mercury is the smallest planet in our solar system and the closest to the Sun. Its surface is covered with craters, much like our Moon. Because it has almost no atmosphere to retain heat, temperatures change dramatically between day and night.',
      colors: [Color(0xFFB7B3AD), Color(0xFF65636A), Color(0xFF282A32)],
      accent: Color(0xFFB9B5AF),
      fact: 'A year on Mercury lasts just 88 Earth days.',
    ),
    Planet(
      name: 'Venus',
      imageAsset: 'assets/images/venus.png',
      subtitle: 'The Hottest Planet',
      about: 'Venus is wrapped in a thick atmosphere made mostly of carbon dioxide, with clouds of sulfuric acid. This atmosphere traps heat in a powerful greenhouse effect, making Venus the hottest planet in our solar system.',
      colors: [Color(0xFFF5D29A), Color(0xFFC47B3C), Color(0xFF673A2D)],
      accent: Color(0xFFE6A65F),
      fact: 'Venus rotates in the opposite direction to most planets.',
    ),
    Planet(
      name: 'Earth',
      imageAsset: 'assets/images/earth.png',
      subtitle: 'Our Blue Marble',
      about: 'Earth is the third planet from the Sun and the only world known to support life. Its surface is covered mostly by liquid water, while a protective atmosphere helps regulate temperature and shields living things. Earth has one natural satellite: the Moon.',
      colors: [Color(0xFF71D4F2), Color(0xFF2477B9), Color(0xFF12345E)],
      accent: Color(0xFF49B8E8),
      fact: 'About 71% of Earth’s surface is covered by water.',
    ),
    Planet(
      name: 'Mars',
      imageAsset: 'assets/images/mars.png',
      subtitle: 'The Red Planet',
      about: 'Mars is a cold desert world with a thin atmosphere. Its reddish appearance comes from iron minerals in the soil that have rusted. Scientists study Mars because ancient river valleys and minerals suggest that liquid water once flowed across its surface.',
      colors: [Color(0xFFFFB07B), Color(0xFFC44F32), Color(0xFF64291F)],
      accent: Color(0xFFEF6545),
      fact: 'Mars is home to Olympus Mons, the tallest volcano known in the solar system.',
    ),
    Planet(
      name: 'Jupiter',
      imageAsset: 'assets/images/jupiter.png',
      subtitle: 'King of the Planets',
      about: 'Jupiter is the largest planet in our solar system. It is a gas giant with colorful cloud bands and enormous storms. Its famous Great Red Spot is a giant storm that has been observed for hundreds of years.',
      colors: [Color(0xFFFFD7A0), Color(0xFFB9784F), Color(0xFF654236)],
      accent: Color(0xFFD89A67),
      fact: 'Jupiter has a giant storm called the Great Red Spot.',
    ),
    Planet(
      name: 'Saturn',
      imageAsset: 'assets/images/saturn.png',
      subtitle: 'The Ringed Planet',
      about: 'Saturn is a gas giant best known for its spectacular rings, made of countless pieces of ice and rock. It is less dense than water and has a large family of moons, including Titan, which has lakes of liquid methane.',
      colors: [Color(0xFFF7E0A8), Color(0xFFC5A16B), Color(0xFF66513B)],
      accent: Color(0xFFD7B77E),
      fact: 'Saturn’s rings are wide but remarkably thin.',
    ),
    Planet(
      name: 'Uranus',
      imageAsset: 'assets/images/uranus.png',
      subtitle: 'The Sideways Planet',
      about: 'Uranus is an ice giant with a blue-green color caused by methane in its atmosphere. It rotates on its side, likely because of a major collision early in its history. Its atmosphere is extremely cold.',
      colors: [Color(0xFFB2F3EE), Color(0xFF4EAAA9), Color(0xFF205A71)],
      accent: Color(0xFF69C9C6),
      fact: 'Uranus has an extreme axial tilt of about 98 degrees.',
    ),
    Planet(
      name: 'Neptune',
      imageAsset: 'assets/images/neptune.png',
      subtitle: 'The Windy Planet',
      about: 'Neptune is the most distant major planet from the Sun. This deep-blue ice giant has a dynamic atmosphere with some of the fastest winds measured in the solar system. It takes a very long time to complete one orbit around the Sun.',
      colors: [Color(0xFF80B7FF), Color(0xFF3156C8), Color(0xFF171E65)],
      accent: Color(0xFF557EF0),
      fact: 'One orbit around the Sun takes about 165 Earth years.',
    ),
  ];
}
