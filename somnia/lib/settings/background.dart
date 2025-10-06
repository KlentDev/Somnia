import 'dart:math';

import 'package:flutter/material.dart';
import 'package:somnia/settings/theme.dart';

class AnimatedDreamBackground extends StatefulWidget {
  final Widget child;
  final bool? forceDarkMode;
  final bool showBackgroundElements;
  final String? backgroundVariant;

  const AnimatedDreamBackground({
    Key? key,
    required this.child,
    this.forceDarkMode,
    this.showBackgroundElements = true,
    this.backgroundVariant,
  }) : super(key: key);

  @override
  State<AnimatedDreamBackground> createState() => _AnimatedDreamBackgroundState();
}

class _AnimatedDreamBackgroundState extends State<AnimatedDreamBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _twinkleAnimation;
  late Animation<double> _shootingStarAnimation;
  late Animation<double> _moonGlowAnimation;
  late Animation<double> _cloudMovementAnimation;

  bool get _isDarkMode {
    // Auto-detect from theme context if available, otherwise use forced value
    final context = this.context;
    if (context != null) {
      final theme = Theme.of(context);
      return widget.forceDarkMode ?? (theme.brightness == Brightness.dark);
    }
    return widget.forceDarkMode ?? true; // Default to dark if no context
  }

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    _twinkleAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _moonGlowAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _shootingStarAnimation = Tween<double>(
      begin: -0.2,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.decelerate,
    ));

    _cloudMovementAnimation = Tween<double>(
      begin: -0.1,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background gradient
          _AnimatedGradientBackground(
            isDarkMode: _isDarkMode, 
            controller: _controller,
            variant: widget.backgroundVariant,
          ),

          // Animated elements (only if enabled)
          if (widget.showBackgroundElements) ..._buildAnimatedElements(),

          // Main content - wrapped in Positioned.fill to avoid ParentData issues
          Positioned.fill(
            child: widget.child,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAnimatedElements() {
    if (_isDarkMode) {
      return _buildDarkModeElements();
    } else {
      return _buildLightModeElements();
    }
  }

  List<Widget> _buildDarkModeElements() {
    final variant = widget.backgroundVariant;
    
    // Minimal variant for performance/clean look
    if (variant == 'minimal') {
      return [
        // Just a few subtle stars
        ...List.generate(8, (index) {
          return Positioned(
            left: (index * 150) % MediaQuery.of(context).size.width,
            top: (index * 120) % MediaQuery.of(context).size.height,
            child: _TwinklingStar(
              size: (index % 3 + 1) * 1.0,
              delay: index * 200,
              controller: _controller,
              animation: _twinkleAnimation,
              color: _getStarColor(index).withOpacity(0.6),
              twinkleSpeed: 1.5 + (index % 2) * 1.0,
            ),
          );
        }),
      ];
    }

    // Galaxy variant - more intense
    if (variant == 'galaxy') {
      return [
        // Beautiful Full Moon
        Positioned(
          top: 80,
          right: 30,
          child: _EnhancedFullMoon(glowAnimation: _moonGlowAnimation),
        ),

        // Gentle floating dream orbs
        _FloatingDreamOrb(
          color: SomniaTheme.dreamyPurple.withOpacity(0.6),
          size: 40,
          delay: 0,
          startLeft: MediaQuery.of(context).size.width * 0.2,
          startTop: MediaQuery.of(context).size.height * 0.4,
        ),
        _FloatingDreamOrb(
          color: SomniaTheme.softPink.withOpacity(0.4),
          size: 30,
          delay: 2000,
          startLeft: MediaQuery.of(context).size.width * 0.7,
          startTop: MediaQuery.of(context).size.height * 0.6,
        ),
        _FloatingDreamOrb(
          color: SomniaTheme.starGold.withOpacity(0.3),
          size: 25,
          delay: 4000,
          startLeft: MediaQuery.of(context).size.width * 0.3,
          startTop: MediaQuery.of(context).size.height * 0.7,
        ),

        // More stars for galaxy feel
        ...List.generate(40, (index) {
          final random = (index * 137) % 100 / 100;
          return Positioned(
            left: (index * 73) % MediaQuery.of(context).size.width,
            top: (index * 59) % MediaQuery.of(context).size.height,
            child: _TwinklingStar(
              size: (index % 8 + 1) * 1.5,
              delay: index * 100,
              controller: _controller,
              animation: _twinkleAnimation,
              color: _getStarColor(index),
              twinkleSpeed: 2.0 + random * 4.0,
            ),
          );
        }),

        // Multiple Nebula Clouds
        ...List.generate(2, (index) {
          return Positioned(
            top: 150 + (index * 100),
            left: -50 + (index * 100),
            child: _NebulaCloud(
              color: [
                SomniaTheme.dreamyPurple.withOpacity(0.4),
                SomniaTheme.softPink.withOpacity(0.3),
              ][index % 2],
              size: 180 + (index * 40),
              delay: index * 2000,
              movementAnimation: _cloudMovementAnimation,
            ),
          );
        }),

        // More frequent shooting stars
        if (_controller.value > 0.4 && _controller.value < 0.9)
          _ShootingStarWithTrail(
            animation: _shootingStarAnimation,
            top: 120 + (Random().nextDouble() * 200),
          ),
      ];
    }

    // Default dark mode (your original)
    return [
      // Beautiful Full Moon
      Positioned(
        top: 80,
        right: 30,
        child: _EnhancedFullMoon(glowAnimation: _moonGlowAnimation),
      ),

      // Gentle floating dream orbs
      _FloatingDreamOrb(
        color: SomniaTheme.dreamyPurple.withOpacity(0.6),
        size: 40,
        delay: 0,
        startLeft: MediaQuery.of(context).size.width * 0.2,
        startTop: MediaQuery.of(context).size.height * 0.4,
      ),
      _FloatingDreamOrb(
        color: SomniaTheme.softPink.withOpacity(0.4),
        size: 30,
        delay: 2000,
        startLeft: MediaQuery.of(context).size.width * 0.7,
        startTop: MediaQuery.of(context).size.height * 0.6,
      ),

      // Twinkling Stars with more variation
      ...List.generate(30, (index) {
        final random = (index * 137) % 100 / 100;
        return Positioned(
          left: (index * 73) % MediaQuery.of(context).size.width,
          top: (index * 59) % MediaQuery.of(context).size.height,
          child: _TwinklingStar(
            size: (index % 6 + 1) * 1.2,
            delay: index * 120,
            controller: _controller,
            animation: _twinkleAnimation,
            color: _getStarColor(index),
            twinkleSpeed: 2.0 + random * 3.0,
          ),
        );
      }),

      // Multiple Nebula Clouds
      Positioned(
        top: 150,
        left: -50,
        child: _NebulaCloud(
          color: SomniaTheme.dreamyPurple.withOpacity(0.4),
          size: 200,
          delay: 0,
          movementAnimation: _cloudMovementAnimation,
        ),
      ),

      // Shooting Stars with trails
      if (_controller.value > 0.6 && _controller.value < 0.8)
        _ShootingStarWithTrail(
          animation: _shootingStarAnimation,
          top: 120,
        ),
    ];
  }

  List<Widget> _buildLightModeElements() {
    final variant = widget.backgroundVariant;
    
    if (variant == 'minimal') {
      return [
        // Just a couple of subtle clouds
        ...List.generate(2, (index) {
          return Positioned(
            top: 100 + (index * 120),
            left: _cloudMovementAnimation.value * MediaQuery.of(context).size.width * 0.3,
            child: _FloatingCloud(
              delay: index * 2000,
              size: 0.5 + (index * 0.2),
              movementAnimation: _cloudMovementAnimation,
            ),
          );
        }),
      ];
    }

    // Default light mode (your original)
    return [
      // Enhanced Animated Sun
      Positioned(
        top: 60,
        right: 40,
        child: _EnhancedAnimatedSun(),
      ),

      // Multiple Floating Clouds with better movement
      ...List.generate(3, (index) {
        return Positioned(
          top: 80 + (index * 80),
          left: _cloudMovementAnimation.value * MediaQuery.of(context).size.width * 0.5,
          child: _FloatingCloud(
            delay: index * 1500,
            size: 0.6 + (index * 0.1),
            movementAnimation: _cloudMovementAnimation,
          ),
        );
      }),

      // Gentle Stars with subtle twinkling
      ...List.generate(15, (index) {
        return Positioned(
          left: (index * 97) % MediaQuery.of(context).size.width,
          top: (index * 83) % MediaQuery.of(context).size.height,
          child: _TwinklingStar(
            size: (index % 4 + 1) * 0.8,
            delay: index * 200,
            controller: _controller,
            animation: _twinkleAnimation,
            color: SomniaTheme.starGold.withOpacity(0.3),
            twinkleSpeed: 1.5 + (index % 3) * 0.5,
          ),
        );
      }),
    ];
  }

  Color _getStarColor(int index) {
    final colors = [
      Colors.white.withOpacity(0.9),
      Color(0xFFF0F8FF).withOpacity(0.8),
      Color(0xFFFFF8E1).withOpacity(0.7),
      SomniaTheme.softPink.withOpacity(0.6), // Added theme color
    ];
    return colors[index % colors.length];
  }
}

class _AnimatedGradientBackground extends StatelessWidget {
  final bool isDarkMode;
  final AnimationController controller;
  final String? variant;

  const _AnimatedGradientBackground({
    required this.isDarkMode,
    required this.controller,
    this.variant,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: _getGradientColors(),
            ),
          ),
        );
      },
    );
  }

  List<Color> _getGradientColors() {
    // Use theme helper for default gradients
    if (variant == null) {
      return isDarkMode
          ? [
              SomniaTheme.cosmicBlack,
              SomniaTheme.midnightBlue,
              Color(0xFF1C2541),
            ]
          : [
              SomniaTheme.skyBlue,
              Color(0xFFE0F7FF),
              SomniaTheme.cottonCandy,
            ];
    }

    // Custom variants
    switch (variant) {
      case 'minimal':
        return isDarkMode
            ? [SomniaTheme.cosmicBlack, SomniaTheme.midnightBlue]
            : [SomniaTheme.cloudWhite, SomniaTheme.pearlWhite];
      
      case 'galaxy':
        return isDarkMode
            ? [
                Color(0xFF050518),
                SomniaTheme.midnightBlue,
                SomniaTheme.dreamyPurple.withOpacity(0.8),
                SomniaTheme.softPink.withOpacity(0.4),
              ]
            : [
                Color(0xFF87CEEB),
                Color(0xFFE0F7FF),
                SomniaTheme.cottonCandy,
                SomniaTheme.lavenderMist,
              ];
      
      case 'calm':
        return isDarkMode
            ? [
                Color(0xFF0A0F2D),
                SomniaTheme.midnightBlue,
                Color(0xFF2D1B69),
              ]
            : [
                Color(0xFFE6E6FA),
                Color(0xFFF0E6FF),
                Color(0xFFFFF0F5),
              ];
      
      default:
        return isDarkMode
            ? [
                SomniaTheme.cosmicBlack,
                SomniaTheme.midnightBlue,
                Color(0xFF1C2541),
              ]
            : [
                SomniaTheme.skyBlue,
                Color(0xFFE0F7FF),
                SomniaTheme.cottonCandy,
            ];
    }
  }
}

class _EnhancedFullMoon extends StatelessWidget {
  final Animation<double> glowAnimation;

  const _EnhancedFullMoon({required this.glowAnimation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: glowAnimation,
      builder: (context, child) {
        return Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0xFFFFF8E1).withOpacity(0.8 * glowAnimation.value),
                blurRadius: 30,
                spreadRadius: 10,
              ),
              BoxShadow(
                color: Color(0xFFFFF8E1).withOpacity(0.4 * glowAnimation.value),
                blurRadius: 50,
                spreadRadius: 20,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Main moon with soft gradient
              Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Color(0xFFFFF8E1), // Soft warm white
                      Color(0xFFFFF0C9), // Warmer center
                      Color(0xFFF5E6B3), // Soft golden edges
                    ],
                    stops: [0.0, 0.7, 1.0],
                  ),
                  shape: BoxShape.circle,
                ),
              ),
              
              // Subtle moon texture/craters
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Colors.white.withOpacity(0.05),
                    ],
                    stops: [0.0, 0.8, 1.0],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EnhancedAnimatedSun extends StatefulWidget {
  @override
  State<_EnhancedAnimatedSun> createState() => _EnhancedAnimatedSunState();
}

class _EnhancedAnimatedSunState extends State<_EnhancedAnimatedSun>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  SomniaTheme.sunOrange,
                  Color(0xFFFFD700),
                ],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: SomniaTheme.sunOrange.withOpacity(0.6),
                  blurRadius: 30,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TwinklingStar extends StatelessWidget {
  final double size;
  final int delay;
  final AnimationController controller;
  final Animation<double> animation;
  final Color color;
  final double twinkleSpeed;

  const _TwinklingStar({
    required this.size,
    required this.delay,
    required this.controller,
    required this.animation,
    required this.color,
    required this.twinkleSpeed,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(Duration(milliseconds: delay)),
      builder: (context, snapshot) {
        return AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final twinkle = sin(controller.value * twinkleSpeed * pi).abs();
            return Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: color.withOpacity(twinkle * 0.8 + 0.2),
                shape: BoxShape.circle,
              ),
            );
          },
        );
      },
    );
  }
}

class _ShootingStarWithTrail extends StatelessWidget {
  final Animation<double> animation;
  final double top;
  final Color color;

  const _ShootingStarWithTrail({
    required this.animation,
    required this.top,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: animation.value * MediaQuery.of(context).size.width,
      child: Transform.rotate(
        angle: -0.4,
        child: Container(
          width: 80,
          height: 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.8),
                color.withOpacity(0.0),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ),
    );
  }
}

class _NebulaCloud extends StatefulWidget {
  final Color color;
  final double size;
  final int delay;
  final Animation<double> movementAnimation;

  const _NebulaCloud({
    required this.color,
    required this.size,
    required this.delay,
    required this.movementAnimation,
  });

  @override
  State<_NebulaCloud> createState() => _NebulaCloudState();
}

class _NebulaCloudState extends State<_NebulaCloud>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: 0.1 + (_controller.value * 0.2),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  widget.color,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FloatingCloud extends StatefulWidget {
  final int delay;
  final double size;
  final Animation<double> movementAnimation;

  const _FloatingCloud({
    required this.delay,
    this.size = 1.0,
    required this.movementAnimation,
  });

  @override
  State<_FloatingCloud> createState() => _FloatingCloudState();
}

class _FloatingCloudState extends State<_FloatingCloud>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 6000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            widget.movementAnimation.value * 50,
            _controller.value * 20 - 10,
          ),
          child: Opacity(
            opacity: 0.6,
            child: Icon(
              Icons.cloud,
              size: 60 * widget.size,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        );
      },
    );
  }
}

class _FloatingDreamOrb extends StatefulWidget {
  final Color color;
  final double size;
  final int delay;
  final double startLeft;
  final double startTop;

  const _FloatingDreamOrb({
    required this.color,
    required this.size,
    required this.delay,
    required this.startLeft,
    required this.startTop,
  });

  @override
  State<_FloatingDreamOrb> createState() => _FloatingDreamOrbState();
}

class _FloatingDreamOrbState extends State<_FloatingDreamOrb>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 8000 + widget.delay),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          left: widget.startLeft + (_controller.value * 20 - 10),
          top: widget.startTop + (sin(_controller.value * 2 * pi) * 15),
          child: Opacity(
            opacity: 0.3 + (_controller.value * 0.4),
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    widget.color.withOpacity(0.8),
                    widget.color.withOpacity(0.3),
                    Colors.transparent,
                  ],
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }
}