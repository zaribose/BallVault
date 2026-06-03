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
      backgroundColor: const Color(0xFF0A0A0C),
      body: AnimatedBuilder(
        animation: _masterController,
        builder: (context, child) {
          return Stack(
            children: [
              // Premium gradient background with smooth transitions
              _buildGradientBackground(),

              // Animated mesh gradient overlay
              _buildMeshGradientOverlay(),

              // Floating particles
              ..._buildFloatingParticles(size),

              // Ripple effect from center
              _buildRippleEffect(size),

              // Main content
              _buildMainContent(size),

              // Fade out overlay
              if (_fadeOut.value > 0)
                IgnorePointer(
                  child: Container(
                    color: Colors.black.withOpacity(_fadeOut.value),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGradientBackground() {
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.2,
              colors: [
                Color.lerp(
                  const Color(0xFF1A1412),
                  const Color(0xFF2D1810),
                  _glowController.value * 0.4,
                )!,
                const Color(0xFF0F0E0D),
                const Color(0xFF0A0A0C),
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMeshGradientOverlay() {
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: SweepGradient(
              center: Alignment.center,
              colors: [
                Colors.amber.withOpacity(0.03 + _glowController.value * 0.02),
                Colors.orange.withOpacity(0.02),
                Colors.deepOrange
                    .withOpacity(0.03 + _glowController.value * 0.02),
                Colors.amber.withOpacity(0.02),
                Colors.amber.withOpacity(0.03 + _glowController.value * 0.02),
              ],
              stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
              transform: GradientRotation(_glowController.value * math.pi * 2),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildFloatingParticles(Size size) {
    return List.generate(12, (index) {
      final random = math.Random(index * 100);
      final startX = random.nextDouble() * size.width;
      final startY = random.nextDouble() * size.height;
      final particleSize = 4.0 + random.nextDouble() * 12;

      return AnimatedBuilder(
        animation: _particleController,
        builder: (context, child) {
          final progress = (_particleController.value + index * 0.1) % 1.0;
          final yOffset = math.sin(progress * math.pi * 2 + index) * 40;
          final xOffset = math.cos(progress * math.pi * 2 + index) * 30;
          final opacity = (math.sin(progress * math.pi) * 0.4).abs();
          final scale = 0.6 + math.sin(progress * math.pi) * 0.4;

          return Positioned(
            left: startX + xOffset,
            top: startY + yOffset,
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: particleSize,
                height: particleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.amber.shade400.withOpacity(opacity),
                      Colors.orange.shade600.withOpacity(opacity * 0.5),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withOpacity(opacity * 0.5),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildRippleEffect(Size size) {
    return AnimatedBuilder(
      animation: _rippleController,
      builder: (context, child) {
        if (_rippleController.value == 0) return const SizedBox.shrink();

        return Center(
          child: Stack(
            alignment: Alignment.center,
            children: List.generate(3, (index) {
              final delay = index * 0.15;
              final progress =
                  (_rippleController.value - delay).clamp(0.0, 1.0);
              final rippleSize = progress * size.width * 1.5;
              final opacity = (1 - progress) * 0.3;

              return Container(
                width: rippleSize,
                height: rippleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.amber.shade400.withOpacity(opacity),
                    width: 2,
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  Widget _buildMainContent(Size size) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),

          // Logo with vault reveal animation
          _buildLogoSection(size),

          const Spacer(flex: 1),

          // Ball emergence
          _buildBallSection(size),

          const Spacer(flex: 2),

          // Text and branding
          _buildTextSection(),

          const SizedBox(height: 60),
        ],
      ),
    );
  }

  Widget _buildLogoSection(Size size) {
    return AnimatedBuilder(
      animation: _logoAppear,
      builder: (context, child) {
        final scale = Tween<double>(begin: 0.0, end: 1.0).evaluate(_logoAppear);
        final opacity = _logoAppear.value;

        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: opacity,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow ring
                AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    final glowIntensity = 0.6 + _glowController.value * 0.4;
                    return Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.shade600
                                .withOpacity(glowIntensity * 0.4),
                            blurRadius: 60,
                            spreadRadius: 20,
                          ),
                          BoxShadow(
                            color: Colors.orange.shade700
                                .withOpacity(glowIntensity * 0.3),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                    );
                  },
                ),

                // Vault door effect
                _buildVaultDoors(size),

                // Logo
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.amber.shade300,
                        Colors.amber.shade600,
                        Colors.amber.shade800,
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withOpacity(0.6),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: BackdropFilter(
                      filter: ui.ImageFilter.blur(sigmaX: 0.5, sigmaY: 0.5),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.amber.shade200,
                            width: 3,
                          ),
                        ),
                        child: NetworkOrAssetImage(
                          remoteUrl: '',
                          assetPath: 'assets/ballvaultlogo.png',
                          fit: BoxFit.cover,
                          placeholder: Container(
                            color: Colors.amber.shade700,
                            child: const Icon(
                              Icons.sports_soccer,
                              size: 60,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVaultDoors(Size size) {
    return AnimatedBuilder(
      animation: _vaultOpen,
      builder: (context, child) {
        final doorAngle = _vaultOpen.value * math.pi / 2.2;

        return Stack(
          alignment: Alignment.center,
          children: [
            // Left door
            Transform(
              alignment: Alignment.centerRight,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002)
                ..rotateY(-doorAngle),
              child: Container(
                width: 60,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(60),
                    bottomLeft: Radius.circular(60),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF3A3A3E)
                          .withOpacity(1 - _vaultOpen.value * 0.5),
                      const Color(0xFF2A2A2E)
                          .withOpacity(1 - _vaultOpen.value * 0.5),
                      const Color(0xFF1A1A1E)
                          .withOpacity(1 - _vaultOpen.value * 0.5),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  border: Border.all(
                    color: Colors.amber.shade700
                        .withOpacity(1 - _vaultOpen.value * 0.7),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 15,
                      offset: const Offset(-5, 5),
                    ),
                  ],
                ),
              ),
            ),

            // Right door
            Transform(
              alignment: Alignment.centerLeft,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002)
                ..rotateY(doorAngle),
              child: Container(
                width: 60,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(60),
                    bottomRight: Radius.circular(60),
                  ),
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF1A1A1E)
                          .withOpacity(1 - _vaultOpen.value * 0.5),
                      const Color(0xFF2A2A2E)
                          .withOpacity(1 - _vaultOpen.value * 0.5),
                      const Color(0xFF3A3A3E)
                          .withOpacity(1 - _vaultOpen.value * 0.5),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  border: Border.all(
                    color: Colors.amber.shade700
                        .withOpacity(1 - _vaultOpen.value * 0.7),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 15,
                      offset: const Offset(5, 5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBallSection(Size size) {
    return AnimatedBuilder(
      animation: _ballEmerge,
      builder: (context, child) {
        final translateY =
            Tween<double>(begin: 100.0, end: 0.0).evaluate(_ballEmerge);
        final scale = Tween<double>(begin: 0.3, end: 1.0).evaluate(_ballEmerge);
        final opacity = _ballEmerge.value;
        final rotation = _ballEmerge.value * math.pi * 3;

        return Transform.translate(
          offset: Offset(0, translateY),
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity,
              child: Transform.rotate(
                angle: rotation,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Glow effect
                    AnimatedBuilder(
                      animation: _glowController,
                      builder: (context, child) {
                        return Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                Colors.amber.shade400.withOpacity(
                                    (0.3 + _glowController.value * 0.2) *
                                        opacity),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    // Football
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: NetworkOrAssetImage(
                          remoteUrl: '',
                          assetPath: 'assets/football.jpg',
                          fit: BoxFit.cover,
                          placeholder: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  Colors.white,
                                  Colors.grey.shade300,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextSection() {
    return AnimatedBuilder(
      animation: _textReveal,
      builder: (context, child) {
        final translateY =
            Tween<double>(begin: 30.0, end: 0.0).evaluate(_textReveal);
        final opacity = _textReveal.value;

        return Transform.translate(
          offset: Offset(0, translateY),
          child: Opacity(
            opacity: opacity,
            child: Column(
              children: [
                // BallVault title
                AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    return ShaderMask(
                      shaderCallback: (bounds) {
                        final glowPos = 0.3 + _glowController.value * 0.4;
                        return LinearGradient(
                          colors: [
                            Colors.amber.shade200,
                            Colors.amber.shade400,
                            Colors.orange.shade600,
                            Colors.amber.shade400,
                            Colors.amber.shade200,
                          ],
                          stops: [
                            0.0,
                            (glowPos - 0.2).clamp(0.0, 1.0),
                            glowPos,
                            (glowPos + 0.2).clamp(0.0, 1.0),
                            1.0,
                          ],
                        ).createShader(bounds);
                      },
                      child: const Text(
                        'BallVault',
                        style: TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 4,
                          height: 1.0,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              blurRadius: 20,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 16),

                // Tagline
                AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    return ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [
                          Colors.amber.shade300.withOpacity(0.9),
                          Colors.orange.shade400.withOpacity(0.9),
                          Colors.amber.shade300.withOpacity(0.9),
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ).createShader(bounds),
                      child: const Text(
                        'Unlock the World of Football',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          letterSpacing: 2.5,
                          height: 1.0,
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 32),

                // Icon row
                _buildIconRow(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildIconRow() {
    final icons = [
      Icons.emoji_events,
      Icons.sports_soccer,
      Icons.stadium,
      Icons.stars,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(icons.length, (index) {
        return AnimatedBuilder(
          animation: _textReveal,
          builder: (context, child) {
            final delay = index * 0.1;
            final iconProgress = (_textReveal.value - delay).clamp(0.0, 1.0);
            final scale =
                Tween<double>(begin: 0.0, end: 1.0).evaluate(CurvedAnimation(
              parent: AlwaysStoppedAnimation(iconProgress),
              curve: Curves.elasticOut,
            ));

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Transform.scale(
                scale: scale,
                child: AnimatedBuilder(
                  animation: _glowController,
                  builder: (context, child) {
                    return Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.amber.shade500,
                            Colors.orange.shade700,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.shade600
                                .withOpacity(0.4 + _glowController.value * 0.3),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(
                        icons[index],
                        color: Colors.white,
                        size: 24,
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
