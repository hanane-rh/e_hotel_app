import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _pulseController;

  late Animation<double> _logoFade;
  late Animation<double> _logoScale;
  late Animation<Offset> _taglineSlide;
  late Animation<double> _taglineFade;
  late Animation<Offset> _buttonsSlide;
  late Animation<double> _buttonsFade;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _logoFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController,
          curve: const Interval(0.0, 0.5, curve: Curves.easeOut)),
    );
    _logoScale = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController,
          curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack)),
    );
    _taglineFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController,
          curve: const Interval(0.4, 0.75, curve: Curves.easeOut)),
    );
    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.4), end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeController,
        curve: const Interval(0.4, 0.75, curve: Curves.easeOut)));
    _buttonsFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController,
          curve: const Interval(0.65, 1.0, curve: Curves.easeOut)),
    );
    _buttonsSlide = Tween<Offset>(
      begin: const Offset(0, 0.5), end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeController,
        curve: const Interval(0.65, 1.0, curve: Curves.easeOut)));
    _pulse = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: Stack(
        children: [
          // Glowing circle top-right
          Positioned(
            top: -80, right: -80,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (_, __) => Transform.scale(
                scale: _pulse.value,
                child: Container(
                  width: 280, height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [
                      const Color(0xFFC9A84C).withOpacity(0.10),
                      Colors.transparent,
                    ]),
                  ),
                ),
              ),
            ),
          ),

          // Glowing circle bottom-left
          Positioned(
            bottom: size.height * 0.25, left: -60,
            child: Container(
              width: 200, height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  const Color(0xFFC9A84C).withOpacity(0.06),
                  Colors.transparent,
                ]),
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  // ── Logo block — uses flex so it shrinks on small screens ──
                  Expanded(
                    flex: 5,
                    child: FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 120, height: 120,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFC9A84C).withOpacity(0.20),
                                      blurRadius: 70,
                                      spreadRadius: 25,
                                    ),
                                  ],
                                ),
                              ),
                              Image.asset(
                                'assets/images/logo.png',
                                // responsive: % of screen height
                                width: size.height * 0.30,
                                height: size.height * 0.25,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => Container(
                                  width: size.height * 0.30,
                                  height: size.height * 0.25,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFC9A84C).withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(28),
                                    border: Border.all(color: const Color(0xFFC9A84C)),
                                  ),
                                  child: const Icon(Icons.hotel,
                                      color: Color(0xFFC9A84C), size: 50),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ── Tagline block ──────────────────────────────────────────
                  Expanded(
                    flex: 4,
                    child: SlideTransition(
                      position: _taglineSlide,
                      child: FadeTransition(
                        opacity: _taglineFade,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Decorative dots
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(3, (i) => Container(
                                margin: const EdgeInsets.symmetric(horizontal: 3),
                                width: i == 1 ? 22 : 5,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: i == 1
                                      ? const Color(0xFFC9A84C)
                                      : const Color(0xFFC9A84C).withOpacity(0.30),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              )),
                            ),
                            const SizedBox(height: 18),
                            const Text(
                              'Your cozy getaway\nawaits.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFFF0E6D3),
                                fontSize: 28,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 0.2,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Discover Algeria\'s finest hotels,\nfrom the Sahara to the sea.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF8899AA).withOpacity(0.80),
                                fontSize: 13.5,
                                height: 1.7,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ── Buttons block ──────────────────────────────────────────
                  Expanded(
                    flex: 3,
                    child: SlideTransition(
                      position: _buttonsSlide,
                      child: FadeTransition(
                        opacity: _buttonsFade,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: ElevatedButton(
                                onPressed: () => Navigator.push(context,
                                    MaterialPageRoute(builder: (_) => const LoginScreen())),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFC9A84C),
                                  foregroundColor: const Color(0xFF0D1B2A),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                                child: const Text('Sign In',
                                  style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: OutlinedButton(
                                onPressed: () => Navigator.push(context,
                                    MaterialPageRoute(builder: (_) => const SignupScreen())),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFFF0E6D3),
                                  side: const BorderSide(color: Color(0xFF2A3F55), width: 1.5),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                                child: const Text('Create Account',
                                  style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '✦   Algeria\'s premium hotel finder   ✦',
                              style: TextStyle(
                                color: const Color(0xFF8899AA).withOpacity(0.45),
                                fontSize: 11,
                                letterSpacing: 1.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}