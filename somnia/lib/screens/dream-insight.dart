import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:somnia/settings/dream_scaffold.dart';
import 'package:somnia/settings/theme.dart';

class DreamInsightsScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const DreamInsightsScreen({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<DreamInsightsScreen> createState() => _DreamInsightsScreenState();
}

class _DreamInsightsScreenState extends State<DreamInsightsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  int _activeChartIndex = 0;

  final List<Map<String, dynamic>> _moodData = [
    {'mood': '😊', 'count': 8, 'color': Colors.green, 'label': 'Happy'},
    {'mood': '😐', 'count': 5, 'color': Colors.orange, 'label': 'Neutral'},
    {'mood': '😢', 'count': 3, 'color': Colors.blue, 'label': 'Sad'},
    {'mood': '😰', 'count': 2, 'color': Colors.red, 'label': 'Anxious'},
    {'mood': '😴', 'count': 4, 'color': Colors.purple, 'label': 'Peaceful'},
  ];

  final List<Map<String, dynamic>> _frequencyData = [
    {'month': 'Jan', 'count': 12},
    {'month': 'Feb', 'count': 8},
    {'month': 'Mar', 'count': 15},
    {'month': 'Apr', 'count': 10},
    {'month': 'May', 'count': 18},
    {'month': 'Jun', 'count': 14},
  ];

  final List<Map<String, dynamic>> _tagData = [
    {'tag': 'flying', 'count': 8, 'size': 32.0},
    {'tag': 'water', 'count': 12, 'size': 40.0},
    {'tag': 'family', 'count': 6, 'size': 24.0},
    {'tag': 'school', 'count': 10, 'size': 36.0},
    {'tag': 'chase', 'count': 7, 'size': 28.0},
    {'tag': 'nature', 'count': 9, 'size': 30.0},
    {'tag': 'city', 'count': 5, 'size': 22.0},
    {'tag': 'fantasy', 'count': 11, 'size': 38.0},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return DreamScaffold(
      backgroundVariant: isDarkMode ? 'galaxy' : 'calm',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: child,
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
                        'Dream Insights',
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
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text(
                          'Your Dream Patterns',
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontSize: 32,
                            fontWeight: FontWeight.w300,
                            color: isDarkMode ? Colors.white : SomniaTheme.morningBlue,
                            height: 1.1,
                          ),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        Text(
                          'Discover insights and patterns from your dream journal',
                          style: TextStyle(
                            color: isDarkMode ? Colors.white70 : SomniaTheme.dawnGray,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Chart selector
                        _buildChartSelector(isDarkMode),
                        
                        const SizedBox(height: 30),
                        
                        // Active chart
                        _buildActiveChart(isDarkMode),
                        
                        const SizedBox(height: 30),
                        
                        // Mood legend (for pie chart)
                        if (_activeChartIndex == 0) _buildMoodLegend(isDarkMode),
                        
                        const SizedBox(height: 40),
                        
                        // Statistics grid
                        _buildStatisticsGrid(isDarkMode),
                        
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

  Widget _buildChartSelector(bool isDark) {
    final List<Map<String, dynamic>> chartTypes = [
      {'icon': Icons.pie_chart_rounded, 'label': 'Moods', 'index': 0},
      {'icon': Icons.bar_chart_rounded, 'label': 'Frequency', 'index': 1},
      {'icon': Icons.tag_rounded, 'label': 'Tags', 'index': 2},
    ];

    return Container(
      padding: const EdgeInsets.all(8),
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
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: chartTypes.map((chart) {
          final isActive = _activeChartIndex == chart['index'];
          return GestureDetector(
            onTap: () => setState(() => _activeChartIndex = chart['index'] as int),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                gradient: isActive 
                    ? LinearGradient(
                        colors: [
                          SomniaTheme.dreamyPurple.withOpacity(0.3),
                          SomniaTheme.softPink.withOpacity(0.2),
                        ],
                      )
                    : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    chart['icon'] as IconData,
                    color: isActive
                        ? SomniaTheme.softPink
                        : (isDark ? Colors.white54 : SomniaTheme.dawnGray),
                    size: 22,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    chart['label'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: isActive
                          ? SomniaTheme.softPink
                          : (isDark ? Colors.white54 : SomniaTheme.dawnGray),
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActiveChart(bool isDark) {
    switch (_activeChartIndex) {
      case 0:
        return _buildMoodPieChart(isDark);
      case 1:
        return _buildFrequencyChart(isDark);
      case 2:
        return _buildWordCloud(isDark);
      default:
        return _buildMoodPieChart(isDark);
    }
  }

  Widget _buildMoodPieChart(bool isDark) {
    final total = _moodData.fold(0, (sum, item) => sum + (item['count'] as int));
    
    return Container(
      height: 280,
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
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: PieChart(
              PieChartData(
                sections: _moodData.asMap().entries.map((entry) {
                  final data = entry.value;
                  final percentage = (data['count'] as int) / total;
                  
                  return PieChartSectionData(
                    color: data['color'] as Color,
                    value: data['count'].toDouble(),
                    title: '${(percentage * 100).round()}%',
                    radius: 50,
                    titleStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  );
                }).toList(),
                centerSpaceRadius: 35,
                sectionsSpace: 2,
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  Widget _buildMoodLegend(bool isDark) {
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
      child: Wrap(
        spacing: 16,
        runSpacing: 12,
        children: _moodData.map((mood) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: mood['color'] as Color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                mood['mood'] as String,
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.white : SomniaTheme.morningBlue,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '${mood['label']} (${mood['count']})',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFrequencyChart(bool isDark) {
    final maxCount = _frequencyData.map((e) => e['count'] as int).reduce((a, b) => a > b ? a : b);
    
    return Container(
      height: 280,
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
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: isDark ? Colors.white12 : Colors.black12,
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < _frequencyData.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              _frequencyData[index]['month'],
                              style: TextStyle(
                                fontSize: 10,
                                color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            fontSize: 10,
                            color: isDark ? Colors.white60 : SomniaTheme.dawnGray,
                          ),
                        );
                      },
                      reservedSize: 28,
                    ),
                  ),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: isDark ? Colors.white24 : Colors.black12,
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: _frequencyData.asMap().entries.map((entry) {
                      return FlSpot(entry.key.toDouble(), (entry.value['count'] as int).toDouble());
                    }).toList(),
                    isCurved: true,
                    color: SomniaTheme.softPink,
                    barWidth: 4,
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          SomniaTheme.softPink.withOpacity(0.4),
                          SomniaTheme.softPink.withOpacity(0.1),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: SomniaTheme.softPink,
                          strokeWidth: 2,
                          strokeColor: isDark ? SomniaTheme.spaceNavy : Colors.white,
                        );
                      },
                    ),
                  ),
                ],
                minY: 0,
                maxY: maxCount.toDouble() + 2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWordCloud(bool isDark) {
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
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 16,
        children: _tagData.map((tagData) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  SomniaTheme.dreamyPurple.withOpacity(0.3),
                  SomniaTheme.softPink.withOpacity(0.2),
                ],
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: SomniaTheme.dreamyPurple.withOpacity(0.5),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: SomniaTheme.dreamyPurple.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Text(
              '#${tagData['tag']}',
              style: TextStyle(
                color: SomniaTheme.dreamyPurple,
                fontSize: tagData['size'] as double,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatisticsGrid(bool isDark) {
    final stats = [
      {'value': '22', 'label': 'Total Dreams', 'icon': Icons.nightlight_round, 'color': SomniaTheme.dreamyPurple},
      {'value': '8', 'label': 'Lucid Dreams', 'icon': Icons.auto_awesome, 'color': SomniaTheme.softPink},
      {'value': '4.2', 'label': 'Avg. Mood', 'icon': Icons.sentiment_satisfied_alt, 'color': SomniaTheme.starGold},
      {'value': '15', 'label': 'Unique Tags', 'icon': Icons.tag, 'color': SomniaTheme.nebulaViolet},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dream Statistics',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : SomniaTheme.morningBlue,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.3,
          ),
          itemCount: stats.length,
          itemBuilder: (context, index) {
            final stat = stats[index];
            return Container(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          (stat['color'] as Color).withOpacity(0.3),
                          (stat['color'] as Color).withOpacity(0.1),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      stat['icon'] as IconData,
                      color: stat['color'] as Color,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    stat['value'] as String,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : SomniaTheme.morningBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stat['label'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white70 : SomniaTheme.dawnGray,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}