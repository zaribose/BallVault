import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;
import '../../widgets/network_or_asset_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _masterController;
  late AnimationController _glowController;
  late AnimationController _particleController;
  late AnimationController _rippleController;
  @override
  void initState() {
    super.initState();
    
    // Master timeline animation (0.0 to 1.0 over 4 seconds)
    _masterController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..forward();
    
    // Continuous glow pulse
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
    
    // Floating particles
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 8000),
    )..repeat();
    
    // Ripple effect
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    
    // Start ripple after logo appears
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _rippleController.forward();
    });
    
    // Navigate to home
    Future.delayed(const Duration(milliseconds: 4000), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    });
  }

  @override
  void dispose() {
    _masterController.dispose();
    _glowController.dispose();
    _particleController.dispose();
    _rippleController.dispose();
    super.dispose();
  }

  // Animation intervals from master timeline
  Animation<double> get _logoAppear => CurvedAnimation(
    parent: _masterController,
    curve: const Interval(0.0, 0.3, curve: Curves.easeOutCubic),
  );
  
  Animation<double> get _vaultOpen => CurvedAnimation(
    parent: _masterController,
    curve: const Interval(0.15, 0.5, curve: Curves.easeInOutCubic),
  );
  
  Animation<double> get _ballEmerge => CurvedAnimation(
    parent: _masterController,
    curve: const Interval(0.4, 0.7, curve: Curves.easeOutBack),
  );
  
  Animation<double> get _textReveal => CurvedAnimation(
    parent: _masterController,
    curve: const Interval(0.5, 0.8, curve: Curves.easeOut),
  );
  
  Animation<double> get _fadeOut => CurvedAnimation(
    parent: _masterController,
    curve: const Interval(0.85, 1.0, curve: Curves.easeIn),
  );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0D),
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedBuilder(
            animation: _glowController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF0B0B0D),
                      Color.lerp(const Color(0xFF1E1E22),
                          const Color(0xFF2A1810), _glowController.value)!,
                      const Color(0xFF0B0B0D),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              );
            },
          ),

          // Floating particles/footballs background
          ...List.generate(8, (index) => _buildFloatingParticle(index, size)),

          // Trophy icons corners
          _buildCornerTrophy(Alignment.topLeft, size, 0),
          _buildCornerTrophy(Alignment.topRight, size, math.pi / 4),
          _buildCornerTrophy(Alignment.bottomLeft, size, math.pi / 2),
          _buildCornerTrophy(Alignment.bottomRight, size, math.pi / 3),

          // Main vault animation center
          Center(
            child: AnimatedBuilder(
              animation: _doorController,
              builder: (context, child) {
                final leftDoorAngle = Tween(begin: 0.0, end: -math.pi / 1.6)
                    .evaluate(CurvedAnimation(
                        parent: _doorController, curve: Curves.easeInOutCubic));
                final rightDoorAngle = Tween(begin: 0.0, end: math.pi / 1.6)
                    .evaluate(CurvedAnimation(
                        parent: _doorController, curve: Curves.easeInOutCubic));

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Enhanced glow effect behind vault
                    AnimatedBuilder(
                      animation: _glowController,
                      builder: (context, child) {
                        return Container(
                          height: size.width * 0.55,
                          width: size.width * 0.55,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                Colors.amber.shade300.withOpacity(
                                    0.6 + _glowController.value * 0.2),
                                Colors.orange.shade600.withOpacity(0.4),
                                Colors.deepOrange.shade900.withOpacity(0.2),
                                Colors.transparent,
                              ],
                              stops: const [0.0, 0.3, 0.6, 1.0],
                            ),
                          ),
                        );
                      },
                    ),

                    // Outer ring decoration
                    Container(
                      height: size.width * 0.52,
                      width: size.width * 0.52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.amber.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                    ),

                    // Inner glow
                    Container(
                      height: size.width * 0.45,
                      width: size.width * 0.45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.amber.shade400,
                            Colors.orange.shade700,
                            Colors.deepOrange.shade900,
                            const Color(0xFF1E1E22),
                          ],
                          stops: const [0.0, 0.3, 0.6, 1.0],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.withOpacity(0.5),
                            blurRadius: 40,
                            spreadRadius: 5,
                          ),
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.3),
                            blurRadius: 60,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                    ),

                    // Left vault door with texture
                    Transform(
                      alignment: Alignment.centerRight,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(leftDoorAngle),
                      child: Container(
                        width: size.width * 0.22,
                        height: size.width * 0.45,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF2A2A2E),
                              const Color(0xFF1A1A1C),
                              const Color(0xFF2A2A2E),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(200),
                              bottomLeft: Radius.circular(200)),
                          border: Border.all(
                            color: Colors.amber.shade600,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                            const BoxShadow(
                              color: Colors.black54,
                              blurRadius: 15,
                              offset: Offset(-5, 5),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Lock detail on door
                            Positioned(
                              right: 15,
                              top: size.width * 0.45 / 2 - 15,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.amber.shade700,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.amber.withOpacity(0.6),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.lock,
                                  size: 16,
                                  color: Color(0xFF1A1A1C),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Right vault door with texture
                    Transform(
                      alignment: Alignment.centerLeft,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(rightDoorAngle),
                      child: Container(
                        width: size.width * 0.22,
                        height: size.width * 0.45,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF2A2A2E),
                              const Color(0xFF1A1A1C),
                              const Color(0xFF2A2A2E),
                            ],
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                          ),
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(200),
                              bottomRight: Radius.circular(200)),
                          border: Border.all(
                            color: Colors.amber.shade600,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.withOpacity(0.4),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                            const BoxShadow(
                              color: Colors.black54,
                              blurRadius: 15,
                              offset: Offset(5, 5),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Lock detail on door
                            Positioned(
                              left: 15,
                              top: size.width * 0.45 / 2 - 15,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.amber.shade700,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.amber.withOpacity(0.6),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.lock,
                                  size: 16,
                                  color: Color(0xFF1A1A1C),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Animated football coming from vault
                    AnimatedBuilder(
                      animation: _ballController,
                      builder: (context, child) {
                        final ballOffset = Tween<Offset>(
                                begin: const Offset(0, 0),
                                end: const Offset(0, -0.3))
                            .animate(CurvedAnimation(
                                parent: _ballController,
                                curve: Curves.easeOutBack))
                            .value;

                        final ballScale = Tween<double>(begin: 0.5, end: 1.0)
                            .animate(CurvedAnimation(
                                parent: _ballController,
                                curve: Curves.easeOutBack))
                            .value;

                        return FractionalTranslation(
                          translation: ballOffset,
                          child: Transform.scale(
                            scale: ballScale,
                            child: RotationTransition(
                              turns: Tween(begin: 0.0, end: 2.0)
                                  .animate(_ballController),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.amber.withOpacity(0.4),
                                      blurRadius: 25,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: NetworkOrAssetImage(
                                  remoteUrl: '',
                                  assetPath: 'assets/football.jpg',
                                  height: size.width * 0.24,
                                  fit: BoxFit.contain,
                                  placeholder: const SizedBox.shrink(),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),

          // BallVault Logo at top
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _logoController,
              builder: (context, child) {
                final logoOpacity = Tween<double>(begin: 0.0, end: 1.0)
                    .animate(CurvedAnimation(
                        parent: _logoController, curve: Curves.easeOut))
                    .value;
                final logoSlide = Tween<double>(begin: -50.0, end: 0.0)
                    .animate(CurvedAnimation(
                        parent: _logoController, curve: Curves.easeOutCubic))
                    .value;

                return Opacity(
                  opacity: logoOpacity,
                  child: Transform.translate(
                    offset: Offset(0, logoSlide),
                    child: Center(
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.amber.withOpacity(0.5),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: NetworkOrAssetImage(
                                remoteUrl: '',
                                assetPath: 'assets/ballvaultlogo.png',
                                fit: BoxFit.cover,
                                placeholder: Container(
                                  color: Colors.amber.shade700,
                                  child: const Icon(
                                    Icons.sports_soccer,
                                    size: 40,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                Colors.amber.shade300,
                                Colors.orange.shade600,
                                Colors.amber.shade300,
                              ],
                              stops: const [0.0, 0.5, 1.0],
                            ).createShader(bounds),
                            child: const Text(
                              "BallVault",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 3,
                                shadows: [
                                  Shadow(
                                    color: Colors.black45,
                                    blurRadius: 8,
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Bottom text with enhanced animation
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedBuilder(
              animation: _textController,
              builder: (context, child) {
                final textOpacity = Tween<double>(begin: 0.0, end: 1.0)
                    .animate(CurvedAnimation(
                        parent: _textController, curve: Curves.easeIn))
                    .value;
                final slideUp = Tween<double>(begin: 30.0, end: 0.0)
                    .animate(CurvedAnimation(
                        parent: _textController, curve: Curves.easeOut))
                    .value;

                return Opacity(
                  opacity: textOpacity,
                  child: Transform.translate(
                    offset: Offset(0, slideUp),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 80),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedBuilder(
                            animation: _glowController,
                            builder: (context, child) {
                              return ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  colors: [
                                    Colors.amber.shade200,
                                    Colors.orange.shade500,
                                    Colors.amber.shade200,
                                  ],
                                  stops: [
                                    0.0,
                                    0.5 + _glowController.value * 0.3,
                                    1.0,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ).createShader(bounds),
                                child: const Text(
                                  "Unlock the World of Football",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    letterSpacing: 1.5,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black54,
                                        blurRadius: 10,
                                        offset: Offset(2, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildMiniIcon(Icons.emoji_events, 0),
                              const SizedBox(width: 15),
                              _buildMiniIcon(Icons.sports_soccer, 100),
                              const SizedBox(width: 15),
                              _buildMiniIcon(Icons.stadium, 200),
                              const SizedBox(width: 15),
                              _buildMiniIcon(Icons.star, 300),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Fade out transition
          FadeTransition(
            opacity: _fadeController,
            child: Container(color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingParticle(int index, Size size) {
    final random = math.Random(index);
    final startX = random.nextDouble() * size.width;
    final startY = random.nextDouble() * size.height;
    final delay = index * 0.5;

    return AnimatedBuilder(
      animation: _particleController,
      builder: (context, child) {
        final progress = (_particleController.value + delay / 4) % 1.0;
        final opacity = (math.sin(progress * math.pi) * 0.3).clamp(0.0, 0.3);
        final yOffset = math.sin(progress * math.pi * 2) * 30;
        final xOffset = math.cos(progress * math.pi * 2) * 20;

        return Positioned(
          left: startX + xOffset,
          top: startY + yOffset,
          child: Opacity(
            opacity: opacity,
            child: Icon(
              index.isEven ? Icons.sports_soccer : Icons.circle,
              size: index.isEven ? 20 : 8,
              color: Colors.amber.shade600,
            ),
          ),
        );
      },
    );
  }

  Widget _buildCornerTrophy(Alignment alignment, Size size, double rotation) {
    return AnimatedBuilder(
      animation: _logoController,
      builder: (context, child) {
        final opacity = Tween<double>(begin: 0.0, end: 0.15)
            .animate(
                CurvedAnimation(parent: _logoController, curve: Curves.easeOut))
            .value;

        return Align(
          alignment: alignment,
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Opacity(
              opacity: opacity,
              child: Transform.rotate(
                angle: rotation,
                child: Icon(
                  Icons.emoji_events,
                  size: 60,
                  color: Colors.amber.shade700,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMiniIcon(IconData icon, int delay) {
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        final delayedProgress =
            (_textController.value - delay / 1000).clamp(0.0, 1.0);
        final scale = Tween<double>(begin: 0.0, end: 1.0)
            .animate(CurvedAnimation(
                parent: AlwaysStoppedAnimation(delayedProgress),
                curve: Curves.elasticOut))
            .value;

        return Transform.scale(
          scale: scale,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.amber.shade600,
                  Colors.orange.shade800,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 16,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}
