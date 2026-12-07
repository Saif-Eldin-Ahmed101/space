import 'package:flutter/material.dart';
import '../models/planet.dart';
import '../widgets/planet_art.dart';
import '../widgets/space_background.dart';

class PlanetDetailsScreen extends StatefulWidget {
  const PlanetDetailsScreen({super.key, required this.initialIndex});
  final int initialIndex;

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {
  late int _index;
  Planet get planet => Planet.all[_index];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  void _changePlanet(int direction) {
    setState(() => _index = (_index + direction).clamp(0, Planet.all.length - 1).toInt());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SpaceBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                        child: Stack(
                          children: [
                            Container(
                              height: 205,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [planet.colors[2], const Color(0xFF080B13), const Color(0xFF101B2B)],
                                ),
                              ),
                            ),
                            Positioned.fill(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(25),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(
                                      'assets/images/Rectangle 4.png',
                                      fit: BoxFit.cover,
                                      opacity: const AlwaysStoppedAnimation(.20),
                                    ),
                                    CustomPaint(painter: _HeaderStarsPainter()),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 14, left: 14,
                              child: _BackButton(onTap: () => Navigator.pop(context)),
                            ),
                            Positioned(
                              top: 20, left: 0, right: 0,
                              child: Text(planet.name, textAlign: TextAlign.center,
                                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                            ),
                            Positioned(
                              left: 22, bottom: 25,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(planet.name, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                                  const SizedBox(height: 4),
                                  Text(planet.subtitle, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(.7))),
                                ],
                              ),
                            ),
                            Positioned(right: -10, bottom: -30, child: Opacity(
                              opacity: .55,
                              child: PlanetArt(planet: planet, size: 155),
                            )),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: SizedBox(
                          height: 265,
                          child: Center(child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 350),
                            child: PlanetArt(key: ValueKey(planet.name), planet: planet, size: 225),
                          )),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(25, 4, 25, 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('About', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
                            const SizedBox(height: 12),
                            Text(planet.about, style: TextStyle(fontSize: 14, height: 1.65, color: Colors.white.withOpacity(.72))),
                            const SizedBox(height: 18),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(.06),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.white.withOpacity(.08)),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.auto_awesome, color: Color(0xFFE9434B), size: 20),
                                  const SizedBox(width: 11),
                                  Expanded(child: Text(planet.fact, style: const TextStyle(fontSize: 13, height: 1.45, fontWeight: FontWeight.w600))),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 18),
                decoration: BoxDecoration(
                  color: const Color(0xFF070A12).withOpacity(.92),
                  border: Border(top: BorderSide(color: Colors.white.withOpacity(.08))),
                ),
                child: Row(
                  children: [
                    _NavButton(icon: Icons.chevron_left_rounded, label: 'Previous', enabled: _index > 0, onTap: () => _changePlanet(-1)),
                    const Spacer(),
                    Text('${_index + 1} / ${Planet.all.length}', style: TextStyle(color: Colors.white.withOpacity(.55), fontSize: 12)),
                    const Spacer(),
                    _NavButton(icon: Icons.chevron_right_rounded, label: 'Next', enabled: _index < Planet.all.length - 1, onTap: () => _changePlanet(1), reverse: true),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFFE9434B),
    shape: const CircleBorder(),
    child: InkWell(onTap: onTap, customBorder: const CircleBorder(),
      child: const SizedBox(width: 34, height: 34, child: Icon(Icons.arrow_back_rounded, size: 18))),
  );
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.icon, required this.label, required this.enabled, required this.onTap, this.reverse = false});
  final IconData icon;
  final String label;
  final bool enabled;
  final VoidCallback onTap;
  final bool reverse;
  @override
  Widget build(BuildContext context) {
    final arrow = Icon(icon, size: 20);
    return TextButton(
      onPressed: enabled ? onTap : null,
      style: TextButton.styleFrom(foregroundColor: enabled ? Colors.white : Colors.white24),
      child: Row(children: reverse ? [Text(label), const SizedBox(width: 5), arrow] : [arrow, const SizedBox(width: 5), Text(label)]),
    );
  }
}

class _HeaderStarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white.withOpacity(.5);
    for (var i = 0; i < 30; i++) {
      final x = ((i * 47) % 97) / 97 * size.width;
      final y = ((i * 31) % 89) / 89 * size.height;
      canvas.drawCircle(Offset(x, y), i % 5 == 0 ? 1.2 : .6, p);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
