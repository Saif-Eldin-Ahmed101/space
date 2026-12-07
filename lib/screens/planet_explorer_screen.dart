import 'package:flutter/material.dart';
import '../models/planet.dart';
import '../widgets/planet_art.dart';
import '../widgets/primary_button.dart';
import '../widgets/space_background.dart';
import 'planet_details_screen.dart';

class PlanetExplorerScreen extends StatefulWidget {
  const PlanetExplorerScreen({super.key});

  @override
  State<PlanetExplorerScreen> createState() => _PlanetExplorerScreenState();
}

class _PlanetExplorerScreenState extends State<PlanetExplorerScreen> {
  late final PageController _pageController;
  int _selectedIndex = 2;

  Planet get selectedPlanet => Planet.all[_selectedIndex];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex, viewportFraction: .78);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _move(int direction) {
    final next = (_selectedIndex + direction).clamp(0, Planet.all.length - 1).toInt();
    _pageController.animateToPage(next, duration: const Duration(milliseconds: 380), curve: Curves.easeOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SpaceBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  children: [
                    _RoundIconButton(icon: Icons.arrow_back_rounded, onTap: () => Navigator.pop(context)),
                    const Spacer(),
                    const Text('SOLAR SYSTEM', style: TextStyle(fontSize: 11, letterSpacing: 2.2, fontWeight: FontWeight.w700)),
                    const Spacer(),
                    const SizedBox(width: 42),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              const Text('Explore', style: TextStyle(color: Color(0xFFE9434B), fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 2.5)),
              const SizedBox(height: 8),
              const Text('Which planet would\nyou like to explore?', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 27, height: 1.2, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: Planet.all.length,
                  onPageChanged: (index) => setState(() => _selectedIndex = index),
                  itemBuilder: (context, index) {
                    final planet = Planet.all[index];
                    final active = index == _selectedIndex;
                    return AnimatedScale(
                      scale: active ? 1 : .78,
                      duration: const Duration(milliseconds: 250),
                      child: Center(child: PlanetArt(planet: planet, size: active ? 230 : 190)),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _RoundIconButton(icon: Icons.chevron_left_rounded, onTap: () => _move(-1), enabled: _selectedIndex > 0),
                    Column(
                      children: [
                        Text(selectedPlanet.name, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 5),
                        Text(selectedPlanet.subtitle, style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(.58))),
                      ],
                    ),
                    _RoundIconButton(icon: Icons.chevron_right_rounded, onTap: () => _move(1), enabled: _selectedIndex < Planet.all.length - 1),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(Planet.all.length, (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _selectedIndex ? 20 : 5,
                  height: 5,
                  decoration: BoxDecoration(color: i == _selectedIndex ? const Color(0xFFE9434B) : Colors.white24, borderRadius: BorderRadius.circular(8)),
                )),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 22, 28, 22),
                child: PrimaryButton(
                  label: 'Explore ${selectedPlanet.name}',
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => PlanetDetailsScreen(initialIndex: _selectedIndex),
                  )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap, this.enabled = true});
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white.withOpacity(enabled ? .10 : .035),
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: enabled ? onTap : null,
      child: SizedBox(width: 42, height: 42, child: Icon(icon, color: enabled ? Colors.white : Colors.white24)),
    ),
  );
}
