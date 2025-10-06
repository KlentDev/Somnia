import 'package:flutter/material.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/theme.dart';

class DreamEntryScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const DreamEntryScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<DreamEntryScreen> createState() => _DreamEntryScreenState();
}

class _DreamEntryScreenState extends State<DreamEntryScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedMood = '😊';
  final List<String> _selectedTags = [];
  bool _isGeneratingImage = false;
  int _dreamIntensity = 3;

  final List<Map<String, dynamic>> _moods = [
    {'emoji': '😊', 'label': 'Happy', 'color': Colors.green},
    {'emoji': '😢', 'label': 'Sad', 'color': Colors.blue},
    {'emoji': '😐', 'label': 'Neutral', 'color': Colors.orange},
    {'emoji': '😰', 'label': 'Anxious', 'color': Colors.red},
    {'emoji': '😡', 'label': 'Angry', 'color': Colors.deepOrange},
    {'emoji': '😴', 'label': 'Peaceful', 'color': Colors.purple},
    {'emoji': '🤩', 'label': 'Excited', 'color': Colors.yellow},
    {'emoji': '😵', 'label': 'Confused', 'color': Colors.purpleAccent},
  ];

  final List<String> _availableTags = [
    'flying', 'ocean', 'school', 'chase', 'falling', 
    'water', 'family', 'friends', 'work', 'nature',
    'city', 'fantasy', 'future', 'past', 'unknown',
    'lucid', 'recurring', 'nightmare', 'adventure', 'romantic'
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
    ));

    _slideAnimation = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3, 0.8, curve: Curves.easeOutCubic),
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveDream() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please add a title to your dream'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    // Show saving animation
    _showSavingAnimation();

    // Simulate saving process
    await Future.delayed(const Duration(seconds: 2));

    // Navigate back to home
    Navigator.pop(context);
  }

  void _showSavingAnimation() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _SavingAnimationDialog(isDark: widget.isDarkMode),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
    });
  }

  void _generateDreamImage() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Add a dream title first'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    setState(() => _isGeneratingImage = true);
    
    // Simulate AI image generation
    await Future.delayed(const Duration(seconds: 3));
    
    setState(() => _isGeneratingImage = false);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('✨ Dream mood image generated!'),
        backgroundColor: SomniaTheme.dreamyPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return DreamScaffold(
      backgroundVariant: 'minimal',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnimatedBuilder(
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
          child: SafeArea(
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
                        'Record Dream',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        
                        // Header
                        Text(
                          'Capture Your Dream',
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.w300,
                            color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                            height: 1.2,
                          ),
                        ),
                        
                        const SizedBox(height: 4),
                        
                        Text(
                          'Write down your dream while it\'s still fresh',
                          style: TextStyle(
                            color: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                            fontSize: 14,
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Title input
                        _buildSectionHeader('Dream Title', Icons.title_rounded, isDarkMode),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _titleController,
                          style: TextStyle(
                            color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            hintText: 'What was your dream about?',
                            hintStyle: TextStyle(
                              color: isDarkMode ? Colors.white54 : SomniaTheme.dawnGray,
                            ),
                            filled: true,
                            fillColor: isDarkMode ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Mood selector
                        _buildSectionHeader('How did you feel?', Icons.mood_rounded, isDarkMode),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 90,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _moods.length,
                            itemBuilder: (context, index) {
                              final mood = _moods[index];
                              final isSelected = _selectedMood == mood['emoji'];
                              return GestureDetector(
                                onTap: () {
                                  setState(() => _selectedMood = mood['emoji'] as String);
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.only(right: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? (mood['color'] as Color).withOpacity(0.3)
                                        : (isDarkMode ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7)),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSelected
                                          ? (mood['color'] as Color)
                                          : Colors.transparent,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.1),
                                        blurRadius: 10,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        mood['emoji'] as String,
                                        style: const TextStyle(fontSize: 22),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        mood['label'] as String,
                                        style: TextStyle(
                                          color: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Dream Intensity
                        _buildSectionHeader('Dream Intensity', Icons.auto_awesome_rounded, isDarkMode),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isDarkMode ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.1),
                                blurRadius: 10,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Vividness',
                                    style: TextStyle(
                                      color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${_dreamIntensity}/5',
                                    style: TextStyle(
                                      color: SomniaTheme.dreamyPurple,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Slider(
                                value: _dreamIntensity.toDouble(),
                                min: 1,
                                max: 5,
                                divisions: 4,
                                onChanged: (value) {
                                  setState(() {
                                    _dreamIntensity = value.toInt();
                                  });
                                },
                                activeColor: SomniaTheme.dreamyPurple,
                                inactiveColor: isDarkMode ? Colors.white24 : Colors.black12,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Faint',
                                    style: TextStyle(
                                      color: isDarkMode ? Colors.white60 : SomniaTheme.dawnGray,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    'Very Vivid',
                                    style: TextStyle(
                                      color: isDarkMode ? Colors.white60 : SomniaTheme.dawnGray,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Description
                        _buildSectionHeader('Dream Description', Icons.description_rounded, isDarkMode),
                        const SizedBox(height: 12),
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                            color: isDarkMode ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDarkMode ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.1),
                                blurRadius: 10,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: _descriptionController,
                            maxLines: null,
                            expands: true,
                            textAlignVertical: TextAlignVertical.top,
                            style: TextStyle(
                              color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                              fontSize: 16,
                              height: 1.4,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Describe your dream in detail...\n\n• What happened in the dream?\n• Who was there with you?\n• How did it make you feel?\n• Any significant symbols or themes?',
                              hintStyle: TextStyle(
                                color: isDarkMode ? Colors.white54 : SomniaTheme.dawnGray,
                                height: 1.4,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.all(16),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Tags
                        _buildSectionHeader('Dream Tags', Icons.local_offer_rounded, isDarkMode),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _availableTags.map((tag) {
                            final isSelected = _selectedTags.contains(tag);
                            return FilterChip(
                              label: Text(
                                '#$tag',
                                style: TextStyle(
                                  color: isSelected ? Colors.white : (isDarkMode ? Colors.white70 : SomniaTheme.morningBlue),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                              ),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  if (selected) {
                                    _selectedTags.add(tag);
                                  } else {
                                    _selectedTags.remove(tag);
                                  }
                                });
                              },
                              backgroundColor: isDarkMode ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
                              selectedColor: SomniaTheme.dreamyPurple,
                              checkmarkColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              side: BorderSide(
                                color: isDarkMode ? Colors.white24 : Colors.black12,
                              ),
                            );
                          }).toList(),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Action buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _generateDreamImage,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 18),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  side: BorderSide(
                                    color: SomniaTheme.dreamyPurple,
                                    width: 2,
                                  ),
                                ),
                                child: _isGeneratingImage
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor: AlwaysStoppedAnimation(SomniaTheme.dreamyPurple),
                                        ),
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.auto_awesome_rounded,
                                            color: SomniaTheme.dreamyPurple,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            'Generate Image',
                                            style: TextStyle(
                                              color: SomniaTheme.dreamyPurple,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _saveDream,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: SomniaTheme.dreamyPurple,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 18),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 4,
                                  shadowColor: SomniaTheme.dreamyPurple.withOpacity(0.4),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.save_alt_rounded, size: 20),
                                    SizedBox(width: 10),
                                    Text(
                                      'Save Dream',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, bool isDark) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                SomniaTheme.dreamyPurple.withOpacity(0.3),
                SomniaTheme.softPink.withOpacity(0.2),
              ],
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: SomniaTheme.dreamyPurple,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : SomniaTheme.morningBlue,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _SavingAnimationDialog extends StatelessWidget {
  final bool isDark;

  const _SavingAnimationDialog({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.9) : Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Animated dream floating to galaxy
            SizedBox(
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Galaxy timeline
                  Container(
                    width: 4,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          SomniaTheme.dreamyPurple,
                          SomniaTheme.softPink,
                          SomniaTheme.starGold,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  
                  // Floating dream
                  TweenAnimationBuilder(
                    duration: const Duration(seconds: 2),
                    tween: Tween<double>(begin: 1.0, end: 0.0),
                    builder: (context, value, child) {
                      return Transform.translate(
                        offset: Offset(0, -80 * value),
                        child: Opacity(
                          opacity: 1.0 - value,
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            SomniaTheme.dreamyPurple,
                            SomniaTheme.softPink,
                          ],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: SomniaTheme.dreamyPurple.withOpacity(0.6),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.nightlight_round,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              'Saving to Dream Journal...',
              style: TextStyle(
                color: isDark ? Colors.white : SomniaTheme.morningBlue,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              'Your dream is being added to your timeline',
              style: TextStyle(
                color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}