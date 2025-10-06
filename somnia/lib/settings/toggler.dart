import 'package:flutter/material.dart';
import 'package:somnia/settings/theme.dart';

class ThemeToggler extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggle;

  const ThemeToggler({
    Key? key,
    required this.isDarkMode,
    required this.onToggle,
  }) : super(key: key);

  @override
  State<ThemeToggler> createState() => _ThemeTogglerState();
}

class _ThemeTogglerState extends State<ThemeToggler>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _knobAnimation;
  late Animation<Color?> _backgroundAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  bool _isHovered = false;
  bool _isTapped = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _knobAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack),
    );

    _backgroundAnimation = ColorTween(
      begin: SomniaTheme.lavenderMist,
      end: SomniaTheme.midnightBlue,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Set initial animation position based on theme
    _controller.value = widget.isDarkMode ? 1.0 : 0.0;
  }

  @override
  void didUpdateWidget(ThemeToggler oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDarkMode != widget.isDarkMode) {
      _animateToggle();
    }
  }

  void _animateToggle() {
    if (widget.isDarkMode) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  void _handleToggle() {
    setState(() => _isTapped = true);
    widget.onToggle();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _isTapped = false);
    });
  }

  void _onHoverChanged(bool isHovered) {
    setState(() => _isHovered = isHovered);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHoverChanged(true),
      onExit: (_) => _onHoverChanged(false),
      child: GestureDetector(
        onTap: _handleToggle,
        onTapDown: (_) => setState(() => _isTapped = true),
        onTapUp: (_) => setState(() => _isTapped = false),
        onTapCancel: () => setState(() => _isTapped = false),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final scale = _isTapped ? 0.95 : (_isHovered ? 1.05 : 1.0);
            final glowIntensity = _isHovered ? 0.8 : 0.4;

            return Transform.scale(
              scale: scale,
              child: Container(
                width: 70,
                height: 35,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _getBackgroundColors(),
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: _getBoxShadows(glowIntensity),
                ),
                child: Stack(
                  children: [
                    // ☀️ Sun icon
                    Positioned(
                      left: 8,
                      top: 0,
                      bottom: 0,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 400),
                        opacity: 1.0 - _controller.value,
                        child: Transform.scale(
                          scale: 1.0 + (1.0 - _controller.value) * 0.3,
                          child: Icon(
                            Icons.wb_sunny_rounded,
                            color: SomniaTheme.starGold,
                            size: 18,
                          ),
                        ),
                      ),
                    ),

                    // 🌙 Moon icon
                    Positioned(
                      right: 8,
                      top: 0,
                      bottom: 0,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 400),
                        opacity: _controller.value,
                        child: Transform.scale(
                          scale: 1.0 + _controller.value * 0.3,
                          child: Icon(
                            Icons.nightlight_round,
                            color: Colors.white.withOpacity(0.95),
                            size: 18,
                          ),
                        ),
                      ),
                    ),

                    // 🔘 Toggle knob
                    Align(
                      alignment: Alignment.lerp(
                        Alignment.centerLeft,
                        Alignment.centerRight,
                        _knobAnimation.value,
                      )!,
                      child: Transform.scale(
                        scale: _isTapped ? 0.9 : 1.0,
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          width: 27,
                          height: 27,
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              colors: _getKnobColors(),
                              center: Alignment.center,
                              radius: 1.0,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: _getKnobShadows(),
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 500),
                            switchInCurve: Curves.elasticOut,
                            switchOutCurve: Curves.elasticIn,
                            child: _controller.value > 0.5
                                ? Icon(
                                    Icons.star_rounded,
                                    color: SomniaTheme.starGold,
                                    size: 14,
                                    key: const ValueKey('star'),
                                  )
                                : Icon(
                                    Icons.cloud_rounded,
                                    color: SomniaTheme.dreamyPurple,
                                    size: 14,
                                    key: const ValueKey('cloud'),
                                  ),
                          ),
                        ),
                      ),
                    ),

                    // Ripple feedback
                    if (_isTapped)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Color> _getBackgroundColors() {
    return widget.isDarkMode
        ? [
            SomniaTheme.midnightBlue,
            SomniaTheme.dreamyPurple.withOpacity(0.8),
            SomniaTheme.spaceNavy,
          ]
        : [
            SomniaTheme.lavenderMist,
            SomniaTheme.softLavender,
            SomniaTheme.cottonCandy,
          ];
  }

  List<BoxShadow> _getBoxShadows(double glowIntensity) {
    final glowColor =
        widget.isDarkMode ? SomniaTheme.dreamyPurple : SomniaTheme.softPink;
    return [
      BoxShadow(
        color: glowColor.withOpacity(0.3 * glowIntensity),
        blurRadius: 15,
        spreadRadius: 2,
      ),
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 4,
        spreadRadius: 1,
      ),
    ];
  }

  List<Color> _getKnobColors() {
    return widget.isDarkMode
        ? [Colors.white, const Color(0xFFF0F0F0)]
        : [Colors.white, const Color(0xFFF8F8F8)];
  }

  List<BoxShadow> _getKnobShadows() {
    final glowColor =
        widget.isDarkMode ? SomniaTheme.dreamyPurple : SomniaTheme.softPink;
    return [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 8,
        spreadRadius: 1,
        offset: const Offset(0, 2),
      ),
      BoxShadow(
        color: glowColor.withOpacity(0.6),
        blurRadius: 10,
        spreadRadius: 1,
      ),
      if (_isHovered)
        BoxShadow(
          color: glowColor.withOpacity(0.8),
          blurRadius: 15,
          spreadRadius: 2,
        ),
    ];
  }
}
