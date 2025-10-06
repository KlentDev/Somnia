import 'dart:math';
import 'package:flutter/material.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/theme.dart';

class DreamDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> dream;
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const DreamDetailsScreen({
    Key? key,
    required this.dream,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<DreamDetailsScreen> createState() => _DreamDetailsScreenState();
}

class _DreamDetailsScreenState extends State<DreamDetailsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
    ));

    _slideAnimation = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.3, 0.8, curve: Curves.easeOutCubic),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _shareDream() {
    // Share dream functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Dream shared successfully!'),
        backgroundColor: SomniaTheme.dreamyPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _editDream() {
    // Edit dream functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Opening dream editor...'),
        backgroundColor: SomniaTheme.softPink,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _deleteDream() {
    showDialog(
      context: context,
      builder: (context) => _DeleteDreamDialog(
        isDark: widget.isDarkMode,
        dreamTitle: widget.dream['title'] as String,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final moodColor = widget.dream['moodColor'] as Color;
    
    return DreamScaffold(
      backgroundVariant: 'minimal',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnimatedBuilder(
          animation: _animationController,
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
                      const Spacer(),
                      // More options menu
                      PopupMenuButton<String>(
                        icon: Icon(
                          Icons.more_vert_rounded,
                          color: isDarkMode ? Colors.white70 : SomniaTheme.morningBlue,
                        ),
                        onSelected: (value) {
                          if (value == 'delete') {
                            _deleteDream();
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete_outline_rounded, color: Colors.red),
                                const SizedBox(width: 8),
                                Text('Delete Dream'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with mood and illustration
                        _buildDreamHeader(moodColor, isDarkMode),
                        
                        const SizedBox(height: 30),
                        
                        // Dream content section
                        _buildDreamContent(moodColor, isDarkMode),
                        
                        const SizedBox(height: 30),
                        
                        // Tags section
                        _buildTagsSection(moodColor, isDarkMode),
                        
                        const SizedBox(height: 40),
                        
                        // Action buttons
                        _buildActionButtons(moodColor),
                        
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

  Widget _buildDreamHeader(Color moodColor, bool isDark) {
    return Column(
      children: [
        // Mood indicator
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                moodColor.withOpacity(0.4),
                moodColor.withOpacity(0.1),
                Colors.transparent,
              ],
              stops: const [0.1, 0.5, 1.0],
            ),
            shape: BoxShape.circle,
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: moodColor.withOpacity(0.3),
              shape: BoxShape.circle,
              border: Border.all(
                color: moodColor.withOpacity(0.6),
                width: 2,
              ),
            ),
            child: Text(
              widget.dream['mood'] as String,
              style: const TextStyle(fontSize: 32),
            ),
          ),
        ),
                        
                        const SizedBox(height: 20),
                        
                        // Illustration
                        Text(
                          widget.dream['illustration'] as String,
                          style: const TextStyle(fontSize: 48),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Title
                        Text(
                          widget.dream['title'] as String,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : SomniaTheme.morningBlue,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Date and additional info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                              size: 14,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.dream['date'] as String,
                              style: TextStyle(
                                color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                                fontSize: 14,
                              ),
                            ),
                            if (widget.dream['time'] != null) ...[
                              const SizedBox(width: 16),
                              Icon(
                                Icons.access_time_rounded,
                                color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                                size: 14,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                widget.dream['time'] as String,
                                style: TextStyle(
                                  color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ],
                        ),
                        
                        // Dream type badges
                        if (widget.dream['lucid'] == true || widget.dream['intensity'] != null) ...[
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            children: [
                              if (widget.dream['lucid'] == true)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.green.withOpacity(0.4)),
                                  ),
                                  child: Text(
                                    'LUCID DREAM',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              if (widget.dream['intensity'] != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.orange.withOpacity(0.4)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'INTENSITY ',
                                        style: TextStyle(
                                          color: Colors.orange,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      ...List.generate(5, (index) {
                                        return Icon(
                                          index < (widget.dream['intensity'] as int)
                                              ? Icons.star_rounded
                                              : Icons.star_border_rounded,
                                          color: Colors.orange,
                                          size: 10,
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ],
      ],
    );
  }

  Widget _buildDreamContent(Color moodColor, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dream Story',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : SomniaTheme.morningBlue,
          ),
        ),
        const SizedBox(height: 12),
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
                color: Colors.black.withOpacity(isDark ? 0.2 : 0.1),
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Text(
            widget.dream['description'] as String,
            style: TextStyle(
              color: isDark ? Colors.white : SomniaTheme.morningBlue,
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTagsSection(Color moodColor, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dream Themes',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : SomniaTheme.morningBlue,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: (widget.dream['tags'] as List<String>).map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    moodColor.withOpacity(0.3),
                    moodColor.withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: moodColor.withOpacity(0.5),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: moodColor.withOpacity(0.2),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Text(
                '#$tag',
                style: TextStyle(
                  color: moodColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildActionButtons(Color moodColor) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _shareDream,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              side: BorderSide(
                color: moodColor,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share_rounded, color: moodColor, size: 20),
                const SizedBox(width: 10),
                Text(
                  'Share',
                  style: TextStyle(
                    color: moodColor,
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
            onPressed: _editDream,
            style: ElevatedButton.styleFrom(
              backgroundColor: moodColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: moodColor.withOpacity(0.4),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.edit_rounded, size: 20),
                SizedBox(width: 10),
                Text(
                  'Edit',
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
    );
  }
}

class _DeleteDreamDialog extends StatelessWidget {
  final bool isDark;
  final String dreamTitle;

  const _DeleteDreamDialog({
    required this.isDark,
    required this.dreamTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: isDark ? SomniaTheme.spaceNavy : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 40,
            ),
            const SizedBox(height: 16),
            Text(
              'Delete Dream?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : SomniaTheme.morningBlue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Are you sure you want to delete "$dreamTitle"? This action cannot be undone.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                      side: BorderSide(
                        color: isDark ? Colors.white30 : Colors.grey.shade300,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // TODO: Implement delete functionality
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Delete'),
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