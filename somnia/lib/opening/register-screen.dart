import 'package:flutter/material.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/toggler.dart';
import 'package:somnia/settings/theme.dart';

class RegisterScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const RegisterScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeInOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() async {
    if (_isLoading) return;
    
    setState(() => _isLoading = true);

    // Simulate registration process
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      // TODO: Implement actual registration logic
    }
  }

  void _loginWithGoogle() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
    // TODO: Implement Google login
  }

  void _loginWithApple() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
    // TODO: Implement Apple login
  }

  void _continueAsGuest() {
    // Navigate directly to home as guest
    // TODO: Implement guest navigation
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return DreamScaffold(
      backgroundVariant: 'minimal',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              // Header with back button and theme toggler
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: isDarkMode ? Colors.white70 : SomniaTheme.morningBlue,
                        size: 20,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    ThemeToggler(
                      isDarkMode: widget.isDarkMode,
                      onToggle: widget.onThemeToggle,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _slideAnimation.value),
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // Create account
                        Text(
                          'Begin Your',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 36,
                            fontWeight: FontWeight.w300,
                            height: 1.2,
                            color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                          ),
                        ),
                        
                        Text(
                          'Dream Journey 🌙',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: 36,
                            fontWeight: FontWeight.w300,
                            height: 1.2,
                            color: isDarkMode ? SomniaTheme.softPink : SomniaTheme.dreamyPurple,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Create your dream journal account',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Name field
                        _DreamyTextField(
                          controller: _nameController,
                          hintText: 'Full Name',
                          prefixIcon: Icons.person_rounded,
                          isDark: isDarkMode,
                        ),

                        const SizedBox(height: 20),

                        // Email field
                        _DreamyTextField(
                          controller: _emailController,
                          hintText: 'Your Email',
                          prefixIcon: Icons.email_rounded,
                          isDark: isDarkMode,
                        ),

                        const SizedBox(height: 20),

                        // Password field
                        _DreamyTextField(
                          controller: _passwordController,
                          hintText: 'Create Password',
                          prefixIcon: Icons.lock_rounded,
                          isPassword: true,
                          isDark: isDarkMode,
                        ),

                        const SizedBox(height: 20),

                        // Confirm password field
                        _DreamyTextField(
                          controller: _confirmPasswordController,
                          hintText: 'Confirm Password',
                          prefixIcon: Icons.lock_outline_rounded,
                          isPassword: true,
                          isDark: isDarkMode,
                        ),

                        const SizedBox(height: 30),

                        // Register button
                        _AnimatedRegisterButton(
                          isLoading: _isLoading,
                          onPressed: _register,
                          isDark: isDarkMode,
                        ),

                        const SizedBox(height: 30),

                        // Divider
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: isDarkMode ? Colors.white38 : SomniaTheme.dawnGray.withOpacity(0.3),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                'or continue with',
                                style: TextStyle(
                                  color: isDarkMode ? Colors.white60 : SomniaTheme.dawnGray,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: isDarkMode ? Colors.white38 : SomniaTheme.dawnGray.withOpacity(0.3),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        // Social login buttons
                        Row(
                          children: [
                            Expanded(
                              child: _SocialLoginButton(
                                icon: Icons.g_mobiledata_rounded,
                                text: 'Google',
                                onPressed: _loginWithGoogle,
                                isDark: isDarkMode,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _SocialLoginButton(
                                icon: Icons.apple_rounded,
                                text: 'Apple',
                                onPressed: _loginWithApple,
                                isDark: isDarkMode,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Guest button
                        Center(
                          child: TextButton(
                            onPressed: _continueAsGuest,
                            style: TextButton.styleFrom(
                              foregroundColor: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.person_outline_rounded,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Continue as Guest',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Terms and privacy
                        Center(
                          child: Text(
                            'By creating an account, you agree to our\nTerms of Service and Privacy Policy',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isDarkMode ? Colors.white60 : SomniaTheme.dawnGray.withOpacity(0.7),
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DreamyTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final bool isDark;

  const _DreamyTextField({
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    required this.isDark,
  });

  @override
  State<_DreamyTextField> createState() => _DreamyTextFieldState();
}

class _DreamyTextFieldState extends State<_DreamyTextField> {
  bool _isObscured = true;
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (focused) {
        setState(() => _hasFocus = focused);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: _hasFocus
              ? [
                  BoxShadow(
                    color: widget.isDark
                        ? SomniaTheme.softPink.withOpacity(0.3)
                        : SomniaTheme.dreamyPurple.withOpacity(0.2),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(widget.isDark ? 0.1 : 0.05),
                    blurRadius: 4,
                    spreadRadius: 1,
                  ),
                ],
        ),
        child: TextField(
          controller: widget.controller,
          obscureText: widget.isPassword && _isObscured,
          style: TextStyle(
            color: widget.isDark ? Colors.white : SomniaTheme.morningBlue,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(
              color: widget.isDark ? Colors.white54 : SomniaTheme.dawnGray,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: Icon(
              widget.prefixIcon,
              color: _hasFocus
                  ? (widget.isDark ? SomniaTheme.softPink : SomniaTheme.dreamyPurple)
                  : (widget.isDark ? Colors.white54 : SomniaTheme.dawnGray),
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _isObscured ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                      color: widget.isDark ? Colors.white54 : SomniaTheme.dawnGray,
                    ),
                    onPressed: () {
                      setState(() => _isObscured = !_isObscured);
                    },
                  )
                : null,
            filled: true,
            fillColor: widget.isDark 
                ? Colors.white.withOpacity(0.08)
                : Colors.white.withOpacity(0.95),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: widget.isDark ? Colors.white24 : Colors.black12,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: widget.isDark ? SomniaTheme.softPink : SomniaTheme.dreamyPurple,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ),
    );
  }
}

class _AnimatedRegisterButton extends StatefulWidget {
  final bool isLoading;
  final VoidCallback onPressed;
  final bool isDark;

  const _AnimatedRegisterButton({
    required this.isLoading,
    required this.onPressed,
    required this.isDark,
  });

  @override
  State<_AnimatedRegisterButton> createState() => _AnimatedRegisterButtonState();
}

class _AnimatedRegisterButtonState extends State<_AnimatedRegisterButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isTapped = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 0.99,
      end: 1.01,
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
    return GestureDetector(
      onTapDown: (_) => setState(() => _isTapped = true),
      onTapUp: (_) => setState(() => _isTapped = false),
      onTapCancel: () => setState(() => _isTapped = false),
      onTap: widget.onPressed,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final scale = _isTapped ? 0.95 : _scaleAnimation.value;
          
          return Transform.scale(
            scale: scale,
            child: Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [SomniaTheme.dreamyPurple, SomniaTheme.softPink],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: SomniaTheme.dreamyPurple.withOpacity(0.4),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                  BoxShadow(
                    color: SomniaTheme.softPink.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: Stack(
                  children: [
                    // Button content - PROPERLY CENTERED
                    if (widget.isLoading)
                      const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(Colors.white),
                          ),
                        ),
                      )
                    else
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.nightlight_round,
                              color: Colors.white,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Start Dreaming',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SocialLoginButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final bool isDark;

  const _SocialLoginButton({
    required this.icon,
    required this.text,
    required this.onPressed,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: isDark ? Colors.white : SomniaTheme.morningBlue,
        backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white.withOpacity(0.8),
        side: BorderSide(
          color: isDark ? Colors.white24 : Colors.black12,
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 20,
            color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
            ),
          ),
        ],
      ),
    );
  }
}