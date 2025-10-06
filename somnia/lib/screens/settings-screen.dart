import 'package:flutter/material.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/theme.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const SettingsScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedFont = 'Inter';
  String _selectedColorScheme = 'Default';
  bool _notificationsEnabled = true;
  bool _analyticsEnabled = true;
  bool _cloudSyncEnabled = false;
  bool _dailyReminders = true;
  bool _dreamAnalysis = true;

  final List<String> _fontOptions = ['Inter', 'Serif', 'Dream', 'Simple'];
  final List<String> _colorSchemes = ['Default', 'Pastel', 'Vibrant', 'Monochrome'];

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
                    const SizedBox(width: 8),
                    Text(
                      'Settings',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Text(
                        'Personalize Your\nDream Experience',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                          color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                          height: 1.2,
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Theme Section
                      _buildSectionHeader('Theme & Appearance', Icons.palette_rounded, isDarkMode),
                      const SizedBox(height: 16),
                      
                      // Theme mode card
                      _buildThemeCard(isDarkMode),
                      
                      const SizedBox(height: 20),
                      
                      // Font selection
                      _buildSettingCard(
                        title: 'Font Style',
                        icon: Icons.font_download_rounded,
                        description: 'Choose your preferred reading style',
                        child: _buildFontSelector(isDarkMode),
                        isDark: isDarkMode,
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Color scheme
                      _buildSettingCard(
                        title: 'Color Scheme',
                        icon: Icons.color_lens_rounded,
                        description: 'Select your preferred color palette',
                        child: _buildColorSchemeSelector(isDarkMode),
                        isDark: isDarkMode,
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Notifications Section
                      _buildSectionHeader('Notifications', Icons.notifications_rounded, isDarkMode),
                      const SizedBox(height: 16),
                      
                      // Daily reminders
                      _buildSettingCard(
                        title: 'Daily Reminders',
                        icon: Icons.alarm_rounded,
                        description: 'Remind me to record dreams daily',
                        child: Switch(
                          value: _dailyReminders,
                          onChanged: (value) => setState(() => _dailyReminders = value),
                          activeColor: SomniaTheme.softPink,
                        ),
                        isDark: isDarkMode,
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Dream analysis
                      _buildSettingCard(
                        title: 'Dream Analysis',
                        icon: Icons.psychology_rounded,
                        description: 'Get insights about your dream patterns',
                        child: Switch(
                          value: _dreamAnalysis,
                          onChanged: (value) => setState(() => _dreamAnalysis = value),
                          activeColor: SomniaTheme.softPink,
                        ),
                        isDark: isDarkMode,
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Privacy Section
                      _buildSectionHeader('Privacy & Data', Icons.security_rounded, isDarkMode),
                      const SizedBox(height: 16),
                      
                      // Analytics
                      _buildSettingCard(
                        title: 'Analytics',
                        icon: Icons.analytics_rounded,
                        description: 'Help improve Somnia with anonymous data',
                        child: Switch(
                          value: _analyticsEnabled,
                          onChanged: (value) => setState(() => _analyticsEnabled = value),
                          activeColor: SomniaTheme.softPink,
                        ),
                        isDark: isDarkMode,
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Cloud Sync
                      _buildSettingCard(
                        title: 'Cloud Sync',
                        icon: Icons.cloud_upload_rounded,
                        description: 'Backup your dreams to the cloud',
                        child: Switch(
                          value: _cloudSyncEnabled,
                          onChanged: (value) => setState(() => _cloudSyncEnabled = value),
                          activeColor: SomniaTheme.softPink,
                        ),
                        isDark: isDarkMode,
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Support Section
                      _buildSectionHeader('Support', Icons.help_rounded, isDarkMode),
                      const SizedBox(height: 16),
                      
                      _buildActionButton(
                        'Privacy Policy',
                        Icons.privacy_tip_rounded,
                        SomniaTheme.dreamyPurple,
                        isDarkMode,
                        () {},
                      ),
                      
                      const SizedBox(height: 12),
                      
                      _buildActionButton(
                        'Terms of Service',
                        Icons.description_rounded,
                        SomniaTheme.softPink,
                        isDarkMode,
                        () {},
                      ),
                      
                      const SizedBox(height: 12),
                      
                      _buildActionButton(
                        'Contact Support',
                        Icons.support_rounded,
                        SomniaTheme.starGold,
                        isDarkMode,
                        () {},
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Account Section
                      _buildSectionHeader('Account', Icons.person_rounded, isDarkMode),
                      const SizedBox(height: 16),
                      
                      _buildActionButton(
                        'Export Data',
                        Icons.backup_rounded,
                        Colors.green,
                        isDarkMode,
                        () {},
                      ),
                      
                      const SizedBox(height: 12),
                      
                      _buildActionButton(
                        'Log Out',
                        Icons.logout_rounded,
                        Colors.red,
                        isDarkMode,
                        () {
                          _showLogoutDialog(context, isDarkMode);
                        },
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // App version
                      Center(
                        child: Text(
                          'Somnia v1.0.0',
                          style: TextStyle(
                            color: isDarkMode ? Colors.white38 : SomniaTheme.dawnGray.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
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
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildThemeCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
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
              isDark ? Icons.nightlight_round : Icons.wb_sunny_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Theme Mode',
                  style: TextStyle(
                    color: isDark ? Colors.white : SomniaTheme.morningBlue,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isDark ? 'Dream Mode - Dark theme for night owls' : 'Light Mode - Clean theme for daytime',
                  style: TextStyle(
                    color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isDark,
            onChanged: (value) => widget.onThemeToggle(),
            activeColor: SomniaTheme.softPink,
            activeTrackColor: SomniaTheme.dreamyPurple.withOpacity(0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingCard({
    required String title,
    required IconData icon,
    required String description,
    required Widget child,
    required bool isDark,
  }) {
    return Container(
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
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: SomniaTheme.dreamyPurple.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: SomniaTheme.dreamyPurple,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isDark ? Colors.white : SomniaTheme.morningBlue,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildFontSelector(bool isDark) {
    return DropdownButton<String>(
      value: _selectedFont,
      onChanged: (value) => setState(() => _selectedFont = value!),
      items: _fontOptions.map((font) {
        return DropdownMenuItem(
          value: font,
          child: Text(
            font,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white : SomniaTheme.morningBlue,
            ),
          ),
        );
      }).toList(),
      underline: Container(),
      icon: Icon(
        Icons.arrow_drop_down_rounded, 
        color: SomniaTheme.dreamyPurple
      ),
      dropdownColor: isDark ? SomniaTheme.spaceNavy : Colors.white,
    );
  }

  Widget _buildColorSchemeSelector(bool isDark) {
    return DropdownButton<String>(
      value: _selectedColorScheme,
      onChanged: (value) => setState(() => _selectedColorScheme = value!),
      items: _colorSchemes.map((scheme) {
        return DropdownMenuItem(
          value: scheme,
          child: Text(
            scheme,
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white : SomniaTheme.morningBlue,
            ),
          ),
        );
      }).toList(),
      underline: Container(),
      icon: Icon(
        Icons.arrow_drop_down_rounded, 
        color: SomniaTheme.dreamyPurple
      ),
      dropdownColor: isDark ? SomniaTheme.spaceNavy : Colors.white,
    );
  }

  Widget _buildActionButton(String text, IconData icon, Color color, bool isDark, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: color.withOpacity(0.1),
        highlightColor: color.withOpacity(0.05),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? SomniaTheme.spaceNavy.withOpacity(0.4) : Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.2 : 0.1),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: isDark ? Colors.white : SomniaTheme.morningBlue,
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: isDark ? Colors.white54 : SomniaTheme.dawnGray,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, bool isDark) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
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
                  Icons.logout_rounded,
                  color: Colors.red,
                  size: 40,
                ),
                const SizedBox(height: 16),
                Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : SomniaTheme.morningBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Are you sure you want to log out? Your dreams will be saved locally.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                    fontSize: 14,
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
                          // TODO: Implement logout logic
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Log Out'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}