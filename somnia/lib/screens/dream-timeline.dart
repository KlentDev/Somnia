import 'package:flutter/material.dart';
import 'package:somnia/screens/dream-details.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/theme.dart';

class DreamTimelineScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const DreamTimelineScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<DreamTimelineScreen> createState() => _DreamTimelineScreenState();
}

class _DreamTimelineScreenState extends State<DreamTimelineScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _starsController;
  late ScrollController _scrollController;
  final List<Map<String, dynamic>> _dreams = [];
  int? _selectedDreamIndex;
  String _filter = 'all'; // 'all', 'recent', 'lucid', 'vivid'

  @override
  void initState() {
    super.initState();
    _starsController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _scrollController = ScrollController();
    _initializeDreams();
  }

  void _initializeDreams() {
    _dreams.addAll([
      {
        'id': '1',
        'title': 'Flying Over Ocean',
        'date': 'Last night',
        'time': '2:30 AM',
        'mood': '😊',
        'moodColor': Colors.green,
        'description': 'I was flying over a beautiful turquoise ocean, feeling completely free and weightless.',
        'tags': ['flying', 'ocean', 'freedom', 'lucid'],
        'illustration': '🦅🌊',
        'intensity': 5,
        'lucid': true,
      },
      {
        'id': '2',
        'title': 'School Adventure',
        'date': '2 days ago',
        'time': '4:15 AM',
        'mood': '😐',
        'moodColor': Colors.orange,
        'description': 'I was back in high school but everything was different. The hallways kept changing.',
        'tags': ['school', 'confusion', 'nostalgia'],
        'illustration': '🏫🌀',
        'intensity': 3,
        'lucid': false,
      },
      {
        'id': '3',
        'title': 'Mountain Climbing',
        'date': '3 days ago',
        'time': '1:45 AM',
        'mood': '😄',
        'moodColor': Colors.blue,
        'description': 'Climbing a majestic mountain with friends. The view from the top was breathtaking.',
        'tags': ['mountain', 'friends', 'achievement', 'vivid'],
        'illustration': '⛰️👥',
        'intensity': 4,
        'lucid': false,
      },
      {
        'id': '4',
        'title': 'Forest Exploration',
        'date': '5 days ago',
        'time': '3:20 AM',
        'mood': '😴',
        'moodColor': Colors.purple,
        'description': 'Walking through an enchanted forest with glowing mushrooms and talking animals.',
        'tags': ['forest', 'magic', 'animals', 'vivid'],
        'illustration': '🌲🍄',
        'intensity': 5,
        'lucid': true,
      },
      {
        'id': '5',
        'title': 'City of Dreams',
        'date': '1 week ago',
        'time': '5:10 AM',
        'mood': '😰',
        'moodColor': Colors.red,
        'description': 'A futuristic city where buildings moved and roads shifted constantly.',
        'tags': ['city', 'future', 'anxiety'],
        'illustration': '🏙️🌀',
        'intensity': 4,
        'lucid': false,
      },
    ]);
  }

  List<Map<String, dynamic>> get _filteredDreams {
    switch (_filter) {
      case 'recent':
        return _dreams.take(3).toList();
      case 'lucid':
        return _dreams.where((dream) => dream['lucid'] == true).toList();
      case 'vivid':
        return _dreams.where((dream) => dream['intensity'] >= 4).toList();
      default:
        return _dreams;
    }
  }

  void _openDreamDetails(int index) {
    final dreamIndex = _dreams.indexWhere((dream) => dream['id'] == _filteredDreams[index]['id']);
    
    setState(() {
      _selectedDreamIndex = dreamIndex;
    });

    // Animate scroll to position
    final position = index * 180.0;
    _scrollController.animateTo(
      position.clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );

    // Navigate to details after animation
    Future.delayed(const Duration(milliseconds: 400), () {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => DreamDetailsScreen(
            dream: _filteredDreams[index],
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
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      ).then((_) {
        setState(() {
          _selectedDreamIndex = null;
        });
      });
    });
  }

  @override
  void dispose() {
    _starsController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return DreamScaffold(
      backgroundVariant: isDarkMode ? 'galaxy' : 'calm',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              // App bar
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: isDarkMode ? Colors.white70 : SomniaTheme.morningBlue,
                        size: 20,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Dream Timeline',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 10),
              
              // Header section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Dream Galaxy',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontSize: 32,
                        fontWeight: FontWeight.w300,
                        color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                        height: 1.1,
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      'Each star represents a dream memory in your cosmic journey',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 25),
              
              // Filter chips
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _buildFilterChip('All Dreams', 'all', isDarkMode),
                    _buildFilterChip('Recent', 'recent', isDarkMode),
                    _buildFilterChip('Lucid', 'lucid', isDarkMode),
                    _buildFilterChip('Vivid', 'vivid', isDarkMode),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Timeline with stars
              Expanded(
                child: _filteredDreams.isEmpty
                    ? _buildEmptyState(isDarkMode)
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        itemCount: _filteredDreams.length,
                        itemBuilder: (context, index) {
                          final dream = _filteredDreams[index];
                          final originalIndex = _dreams.indexWhere((d) => d['id'] == dream['id']);
                          final isSelected = _selectedDreamIndex == originalIndex;
                          
                          return _DreamStarCard(
                            dream: dream,
                            index: index,
                            isSelected: isSelected,
                            isDark: isDarkMode,
                            onTap: () => _openDreamDetails(index),
                            starsController: _starsController,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value, bool isDark) {
    final isSelected = _filter == value;
    return GestureDetector(
      onTap: () => setState(() => _filter = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    SomniaTheme.dreamyPurple,
                    SomniaTheme.softPink,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : (isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05)),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? Colors.transparent : (isDark ? Colors.white24 : Colors.black12),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: SomniaTheme.dreamyPurple.withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : (isDark ? Colors.white70 : SomniaTheme.dawnGray),
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.nightlight_round,
            size: 60,
            color: isDark ? Colors.white38 : SomniaTheme.dawnGray.withOpacity(0.5),
          ),
          const SizedBox(height: 20),
          Text(
            'No dreams found',
            style: TextStyle(
              color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try changing your filter or record a new dream',
            style: TextStyle(
              color: isDark ? Colors.white54 : SomniaTheme.dawnGray.withOpacity(0.7),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DreamStarCard extends StatelessWidget {
  final Map<String, dynamic> dream;
  final int index;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;
  final AnimationController starsController;

  const _DreamStarCard({
    required this.dream,
    required this.index,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
    required this.starsController,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: EdgeInsets.symmetric(vertical: isSelected ? 16 : 8),
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // Timeline line
            if (index != 0)
              Positioned(
                left: 35,
                top: -50,
                bottom: 130,
                child: Container(
                  width: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        (dream['moodColor'] as Color).withOpacity(0.4),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
            
            // Star and card
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date column
                SizedBox(
                  width: 70,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        dream['date'] as String,
                        style: TextStyle(
                          color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        dream['time'] as String,
                        style: TextStyle(
                          color: isDark ? Colors.white54 : SomniaTheme.dawnGray.withOpacity(0.7),
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                
                // Animated star
                AnimatedBuilder(
                  animation: starsController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: isSelected ? 1.3 : 0.9 + (starsController.value * 0.2),
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [
                              (dream['moodColor'] as Color).withOpacity(0.9),
                              (dream['moodColor'] as Color).withOpacity(0.4),
                              Colors.transparent,
                            ],
                            stops: const [0.1, 0.6, 1.0],
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: (dream['moodColor'] as Color),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: (dream['moodColor'] as Color).withOpacity(0.8),
                                  blurRadius: isSelected ? 25 : 15,
                                  spreadRadius: isSelected ? 8 : 5,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                dream['mood'] as String,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                
                const SizedBox(width: 16),
                
                // Dream card
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.6) : Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: (isSelected ? dream['moodColor'] as Color : Colors.black)
                              .withOpacity(isSelected ? 0.4 : (isDark ? 0.2 : 0.1)),
                          blurRadius: isSelected ? 25 : 12,
                          spreadRadius: isSelected ? 3 : 1,
                        ),
                      ],
                      border: Border.all(
                        color: (dream['moodColor'] as Color).withOpacity(isSelected ? 0.6 : 0.3),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    dream['title'] as String,
                                    style: TextStyle(
                                      color: isDark ? Colors.white : SomniaTheme.morningBlue,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      height: 1.2,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  
                                  // Dream type badges
                                  Row(
                                    children: [
                                      if (dream['lucid'] == true)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.green.withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: Colors.green.withOpacity(0.3)),
                                          ),
                                          child: Text(
                                            'LUCID',
                                            style: TextStyle(
                                              color: Colors.green,
                                              fontSize: 8,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ),
                                      if (dream['intensity'] >= 4)
                                        Padding(
                                          padding: const EdgeInsets.only(left: 6),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: Colors.orange.withOpacity(0.2),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.orange.withOpacity(0.3)),
                                            ),
                                            child: Text(
                                              'VIVID',
                                              style: TextStyle(
                                                color: Colors.orange,
                                                fontSize: 8,
                                                fontWeight: FontWeight.w700,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: (dream['moodColor'] as Color),
                              size: 16,
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Tags
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: (dream['tags'] as List<String>).take(3).map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: (dream['moodColor'] as Color).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '#$tag',
                                style: TextStyle(
                                  color: dream['moodColor'] as Color,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Intensity indicator
                        Row(
                          children: [
                            Text(
                              'Intensity: ',
                              style: TextStyle(
                                color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                                fontSize: 11,
                              ),
                            ),
                            ...List.generate(5, (starIndex) {
                              return Icon(
                                starIndex < (dream['intensity'] as int)
                                    ? Icons.star_rounded
                                    : Icons.star_border_rounded,
                                color: (dream['moodColor'] as Color),
                                size: 14,
                              );
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}