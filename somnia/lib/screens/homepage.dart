import 'package:flutter/material.dart';
import 'package:somnia/screens/dream-entry.dart';
import 'package:somnia/screens/dream-insight.dart';
import 'package:somnia/screens/dream-timeline.dart';
import 'package:somnia/screens/settings-screen.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/theme.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const HomeScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _starsController;
  late Animation<double> _twinkleAnimation;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _starsController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _twinkleAnimation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _starsController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _starsController.dispose();
    super.dispose();
  }

  void _navigateToDreamEntry() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => DreamEntryScreen(
          isDarkMode: widget.isDarkMode,
          onThemeToggle: widget.onThemeToggle,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOutCubic;
          
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    if (hour < 21) return 'Good Evening';
    return 'Good Night';
  }

  String _getGreetingEmoji() {
    final hour = DateTime.now().hour;
    if (hour < 12) return '🌅';
    if (hour < 17) return '☀️';
    if (hour < 21) return '🌇';
    return '🌙';
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return DreamScaffold(
      backgroundVariant: isDarkMode ? 'galaxy' : 'calm',
      showBackgroundElements: true,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              // App bar only on home screen
              if (_currentIndex == 0) _buildAppBar(isDarkMode),
              
              Expanded(
                child: IndexedStack(
                  index: _currentIndex,
                  children: _buildScreens(isDarkMode),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavigationBar(isDarkMode),
      ),
    );
  }

  Widget _buildAppBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // App logo with icon
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      SomniaTheme.dreamyPurple,
                      SomniaTheme.softPink,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.nightlight_round,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Somnia',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : SomniaTheme.morningBlue,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          
          // User avatar/icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildScreens(bool isDarkMode) {
    return [
      _buildHomeContent(isDarkMode),
      DreamTimelineScreen(isDarkMode: widget.isDarkMode, onThemeToggle: widget.onThemeToggle),
      DreamInsightsScreen(isDarkMode: widget.isDarkMode, onThemeToggle: widget.onThemeToggle),
      SettingsScreen(isDarkMode: widget.isDarkMode, onThemeToggle: widget.onThemeToggle),
    ];
  }

  Widget _buildHomeContent(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          
          // Personalized greeting
          _buildGreetingSection(isDark),
          
          const SizedBox(height: 40),
          
          // Quick actions
          _buildQuickActions(isDark),
          
          const SizedBox(height: 40),
          
          // Recent dreams section
          _buildRecentDreams(isDark),
          
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildGreetingSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              _getGreetingEmoji(),
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '${_getGreeting()}, Dreamer!',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 32,
                  fontWeight: FontWeight.w300,
                  color: isDark ? Colors.white : SomniaTheme.morningBlue,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 8),
        
        Text(
          'How did you sleep last night?',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
            fontSize: 16,
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Dream stats
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black.withOpacity(0.3) : Colors.grey.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('12', 'Dreams', Icons.nightlight_round, isDark),
              _buildStatItem('8', 'Lucid', Icons.auto_awesome, isDark),
              _buildStatItem('4.2', 'Mood', Icons.sentiment_satisfied_alt, isDark),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, bool isDark) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                SomniaTheme.dreamyPurple.withOpacity(0.3),
                SomniaTheme.softPink.withOpacity(0.2),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isDark ? SomniaTheme.softPink : SomniaTheme.dreamyPurple,
            size: 20,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : SomniaTheme.morningBlue,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: isDark ? Colors.white : SomniaTheme.morningBlue,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 20),
        
        GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.4,
          ),
          children: [
            _buildActionCard(
              'Record Dream',
              Icons.add_circle_outline_rounded,
              SomniaTheme.softPink,
              _navigateToDreamEntry,
              isDark,
            ),
            _buildActionCard(
              'Dream Timeline',
              Icons.timeline_rounded,
              SomniaTheme.dreamyPurple,
              () => setState(() => _currentIndex = 1),
              isDark,
            ),
            _buildActionCard(
              'Insights',
              Icons.insights_rounded,
              SomniaTheme.starGold,
              () => setState(() => _currentIndex = 2),
              isDark,
            ),
            _buildActionCard(
              'Settings',
              Icons.settings_rounded,
              SomniaTheme.nebulaViolet,
              () => setState(() => _currentIndex = 3),
              isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, VoidCallback onTap, bool isDark) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        splashColor: color.withOpacity(0.2),
        highlightColor: color.withOpacity(0.1),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(isDark ? 0.25 : 0.15),
                color.withOpacity(isDark ? 0.1 : 0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(isDark ? 0.2 : 0.1),
                blurRadius: 15,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.3),
                      color.withOpacity(0.1),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  title,
                  style: TextStyle(
                    color: isDark ? Colors.white : SomniaTheme.morningBlue,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentDreams(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Dreams',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: isDark ? Colors.white : SomniaTheme.morningBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _currentIndex = 1),
              style: TextButton.styleFrom(
                foregroundColor: isDark ? SomniaTheme.softPink : SomniaTheme.dreamyPurple,
              ),
              child: const Text('See All'),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Sample recent dreams
        ..._buildDreamList(isDark),
      ],
    );
  }

  List<Widget> _buildDreamList(bool isDark) {
    final dreams = [
      {
        'title': 'Flying over Ocean', 
        'date': 'Last night', 
        'mood': '😊', 
        'color': Colors.green,
        'intensity': 4
      },
      {
        'title': 'School Adventure', 
        'date': '2 days ago', 
        'mood': '😐', 
        'color': Colors.orange,
        'intensity': 3
      },
      {
        'title': 'Mountain Climbing', 
        'date': '3 days ago', 
        'mood': '😄', 
        'color': Colors.blue,
        'intensity': 5
      },
    ];

    return dreams.map((dream) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
          ),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            // Mood indicator with intensity
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: (dream['color'] as Color).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                ),
                Text(
                  dream['mood'] as String,
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dream['title'] as String,
                    style: TextStyle(
                      color: isDark ? Colors.white : SomniaTheme.morningBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        dream['date'] as String,
                        style: TextStyle(
                          color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Intensity dots
                      ...List.generate(5, (index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 2),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: index < (dream['intensity'] as int)
                                ? (dream['color'] as Color)
                                : (isDark ? Colors.white30 : Colors.grey.shade300),
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: isDark ? Colors.white54 : SomniaTheme.dawnGray,
              size: 24,
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildBottomNavigationBar(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.8) : Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.4 : 0.1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home_rounded, 'Home', 0, isDark),
            _buildNavItem(Icons.timeline_rounded, 'Timeline', 1, isDark),
            _buildNavItem(Icons.insights_rounded, 'Insights', 2, isDark),
            _buildNavItem(Icons.settings_rounded, 'Settings', 3, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, bool isDark) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected 
              ? LinearGradient(
                  colors: [
                    SomniaTheme.dreamyPurple.withOpacity(0.3),
                    SomniaTheme.softPink.withOpacity(0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? SomniaTheme.softPink
                  : (isDark ? Colors.white54 : SomniaTheme.dawnGray),
              size: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isSelected
                    ? SomniaTheme.softPink
                    : (isDark ? Colors.white54 : SomniaTheme.dawnGray),
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}