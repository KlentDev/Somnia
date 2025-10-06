import 'package:flutter/material.dart';
import 'package:somnia/opening/login-screen.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/toggler.dart';
import 'package:somnia/settings/theme.dart';

class OnboardingScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const OnboardingScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: "Capture Your Dreams",
      description: "Write your dreams as soon as you wake up, while they're still vivid and fresh in your mind. Never lose a dream memory again.",
      icon: Icons.nightlight_round,
      color: SomniaTheme.dreamyPurple,
    ),
    OnboardingPage(
      title: "Discover Patterns",
      description: "See patterns in your dreams through beautiful visualizations and mood tracking. Understand your subconscious mind like never before.",
      icon: Icons.auto_awesome,
      color: SomniaTheme.softPink,
    ),
    OnboardingPage(
      title: "Reflect & Grow",
      description: "Journey through your dreams in a beautiful galaxy timeline. Reflect on your subconscious and grow through self-discovery.",
      icon: Icons.psychology,
      color: SomniaTheme.starGold,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    } else {
      // Navigate to login screen after onboarding
      _completeOnboarding();
    }
  }

  void _completeOnboarding() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(
          isDarkMode: widget.isDarkMode,
          onThemeToggle: widget.onThemeToggle,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 1000),
      ),
    );
  }

  void _onSkip() {
    _completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return DreamScaffold(
      backgroundVariant: 'calm', // Softer background for onboarding
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Column(
              children: [
                // Header with theme toggler
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // App name (only show on first page)
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: _currentPage == 0 ? 1.0 : 0.0,
                          child: Text(
                            'Somnia',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w300,
                              color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        
                        // Skip button
                        if (_currentPage < _pages.length - 1)
                          TextButton(
                            onPressed: _onSkip,
                            style: TextButton.styleFrom(
                              foregroundColor: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            ),
                            child: Text(
                              'Skip',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                            ),
                          )
                        else
                          const SizedBox(width: 60), // Spacer for alignment
                        
                        // Theme toggler
                        ThemeToggler(
                          isDarkMode: widget.isDarkMode,
                          onToggle: widget.onThemeToggle,
                        ),
                      ],
                    ),
                  ),
                ),
                
                const Spacer(),
                
                // Page content
                Expanded(
                  flex: 4,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _pages.length,
                    onPageChanged: (int page) {
                      setState(() {
                        _currentPage = page;
                      });
                    },
                    itemBuilder: (context, index) {
                      return _OnboardingPageContent(
                        page: _pages[index],
                        isDark: isDarkMode,
                      );
                    },
                  ),
                ),
                
                // Page indicator
                _buildPageIndicator(),
                
                // Next button
                Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: _AnimatedOnboardingButton(
                    currentPage: _currentPage,
                    totalPages: _pages.length,
                    onPressed: _onNext,
                    isDark: isDarkMode,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_pages.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: _currentPage == index ? 24 : 10,
            height: 10,
            decoration: BoxDecoration(
              color: _currentPage == index 
                  ? SomniaTheme.softPink 
                  : (isDarkMode 
                      ? Colors.white.withOpacity(0.3) 
                      : SomniaTheme.dawnGray.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(5),
              boxShadow: _currentPage == index
                  ? [
                      BoxShadow(
                        color: SomniaTheme.softPink.withOpacity(0.6),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
          );
        }),
      ),
    );
  }
}

class _OnboardingPageContent extends StatelessWidget {
  final OnboardingPage page;
  final bool isDark;

  const _OnboardingPageContent({
    required this.page,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated icon
          _AnimatedOnboardingIcon(
            icon: page.icon,
            color: page.color,
          ),
          
          const SizedBox(height: 40),
          
          // Title
          Text(
            page.title,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : SomniaTheme.morningBlue,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 20),
          
          // Description
          Text(
            page.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 16,
              color: isDark 
                  ? Colors.white70 
                  : SomniaTheme.dawnGray,
              height: 1.6,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _AnimatedOnboardingIcon extends StatefulWidget {
  final IconData icon;
  final Color color;

  const _AnimatedOnboardingIcon({
    required this.icon,
    required this.color,
  });

  @override
  State<_AnimatedOnboardingIcon> createState() => _AnimatedOnboardingIconState();
}

class _AnimatedOnboardingIconState extends State<_AnimatedOnboardingIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: -0.02,
      end: 0.02,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _floatAnimation = Tween<double>(
      begin: -10.0,
      end: 10.0,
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
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Transform.rotate(
            angle: _rotationAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: child,
            ),
          ),
        );
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              widget.color,
              widget.color.withOpacity(0.7),
              widget.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.0, 0.5, 1.0],
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 5,
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(-2, -2),
            ),
          ],
        ),
        child: Icon(
          widget.icon,
          color: Colors.white,
          size: 40,
        ),
      ),
    );
  }
}

class _AnimatedOnboardingButton extends StatefulWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onPressed;
  final bool isDark;

  const _AnimatedOnboardingButton({
    required this.currentPage,
    required this.totalPages,
    required this.onPressed,
    required this.isDark,
  });

  @override
  State<_AnimatedOnboardingButton> createState() => _AnimatedOnboardingButtonState();
}

class _AnimatedOnboardingButtonState extends State<_AnimatedOnboardingButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 0.98,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _glowAnimation = Tween<double>(
      begin: 0.6,
      end: 1.0,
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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  SomniaTheme.dreamyPurple,
                  SomniaTheme.softPink,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: SomniaTheme.dreamyPurple.withOpacity(_glowAnimation.value * 0.6),
                  blurRadius: 20,
                  spreadRadius: 3,
                ),
                BoxShadow(
                  color: SomniaTheme.softPink.withOpacity(_glowAnimation.value * 0.4),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onPressed,
          borderRadius: BorderRadius.circular(20),
          splashColor: Colors.white.withOpacity(0.2),
          highlightColor: Colors.white.withOpacity(0.1),
          child: Container(
            width: double.infinity,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.currentPage == widget.totalPages - 1 
                      ? "Begin Dream Journey" 
                      : "Continue",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(width: 12),
                Icon(
                  widget.currentPage < widget.totalPages - 1
                      ? Icons.arrow_forward_rounded
                      : Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}