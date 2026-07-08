import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../utils/app_style.dart';
import '../widgets/liquid_glass_card.dart';

class ChartPage extends StatefulWidget {
  const ChartPage({super.key});

  @override
  State<ChartPage> createState() => _ChartPageState();
}

class _ChartPageState extends State<ChartPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  final ValueNotifier<DateTime> _selectedDate = ValueNotifier(DateTime.now());
  
  final List<String> _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: languageNotifier,
      builder: (context, lang, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final textColor = isDark ? Colors.white : const Color(0xFF3E3229);

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppTranslations.get('statistics'),
                        style: AppStyle.font(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: textColor,
                          letterSpacing: -1.0,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          showCupertinoModalPopup(
                            context: context,
                            builder: (BuildContext context) {
                              return Container(
                                height: 300,
                                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                                child: SafeArea(
                                  top: false,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          CupertinoButton(
                                            child: Text('Done', style: AppStyle.font(fontWeight: FontWeight.w700)),
                                            onPressed: () => Navigator.of(context).pop(),
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: CupertinoDatePicker(
                                          mode: CupertinoDatePickerMode.date,
                                          initialDateTime: _selectedDate.value,
                                          onDateTimeChanged: (DateTime newDate) {
                                            _selectedDate.value = newDate;
                                            _animationController.reset();
                                            _animationController.forward();
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(CupertinoIcons.calendar, size: 16, color: textColor.withOpacity(0.6)),
                              const SizedBox(width: 6),
                              ValueListenableBuilder<DateTime>(
                                valueListenable: _selectedDate,
                                builder: (context, date, _) {
                                  return Text(
                                    '${_months[date.month - 1]} ${date.day}, ${date.year}',
                                    style: AppStyle.font(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: textColor,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 4),
                              Icon(CupertinoIcons.chevron_down, size: 14, color: textColor.withOpacity(0.6)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Pie Chart
                  Text(
                    AppTranslations.get('expenses_breakdown'),
                    style: AppStyle.font(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  LiquidGlassCard(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                      children: [
                        SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: AnimatedBuilder(
                            animation: _animation,
                            builder: (context, child) {
                              return CustomPaint(
                                painter: AnimatedPieChartPainter(
                                  progress: _animation.value,
                                  isDark: isDark,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildLegend(textColor),
                      ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Bar Chart
                  Text(
                    AppTranslations.get('weekly_spending'),
                    style: AppStyle.font(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  LiquidGlassCard(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: AnimatedBuilder(
                        animation: _animation,
                        builder: (context, child) {
                          return CustomPaint(
                            painter: AnimatedBarChartPainter(
                              progress: _animation.value,
                              textColor: textColor,
                            ),
                          );
                        },
                      ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // Bottom padding for navbar
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLegend(Color textColor) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        _legendItem(const Color(0xFFE57373), AppTranslations.get('food'), textColor),
        _legendItem(const Color(0xFF6B9F51), AppTranslations.get('transport'), textColor),
        _legendItem(const Color(0xFF64B5F6), AppTranslations.get('shopping'), textColor),
        _legendItem(const Color(0xFFFFB74D), AppTranslations.get('entertainment'), textColor),
        _legendItem(const Color(0xFFBA68C8), AppTranslations.get('bills'), textColor),
      ],
    );
  }

  Widget _legendItem(Color color, String label, Color textColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: AppStyle.font(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: textColor.withOpacity(0.8),
          ),
        ),
      ],
    );
  }
}

class AnimatedPieChartPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  AnimatedPieChartPainter({required this.progress, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;

    // Data: percentage values
    final data = [0.35, 0.20, 0.20, 0.15, 0.10];
    final colors = [
      const Color(0xFFE57373), // Food
      const Color(0xFF6B9F51), // Transport
      const Color(0xFF64B5F6), // Shopping
      const Color(0xFFFFB74D), // Entertainment
      const Color(0xFFBA68C8), // Bills
    ];

    double startAngle = -pi / 2;
    
    // Draw background circle
    final bgPaint = Paint()
      ..color = isDark ? const Color(0xFF333333) : const Color(0xFFE2E8F0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 30
      ..strokeCap = StrokeCap.round;
      
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 15),
      0,
      pi * 2,
      false,
      bgPaint,
    );

    // Draw slices
    for (int i = 0; i < data.length; i++) {
      final sweepAngle = (data[i] * 2 * pi) * progress;

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 30
        ..strokeCap = StrokeCap.round;

      // Only draw if there's an angle to prevent visual glitch on 0 progress
      if (sweepAngle > 0.01) {
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius - 15),
          startAngle,
          sweepAngle,
          false,
          paint,
        );
      }
      
      startAngle += (data[i] * 2 * pi); // Add full angle so segments stay in place as they grow
    }
  }

  @override
  bool shouldRepaint(covariant AnimatedPieChartPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDark != isDark;
  }
}

class AnimatedBarChartPainter extends CustomPainter {
  final double progress;
  final Color textColor;

  AnimatedBarChartPainter({required this.progress, required this.textColor});

  @override
  void paint(Canvas canvas, Size size) {
    // Weekly data
    final data = [40.0, 70.0, 30.0, 100.0, 50.0, 80.0, 60.0];
    final labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final maxData = 100.0;
    
    final barWidth = 16.0;
    final spacing = (size.width - (barWidth * data.length)) / (data.length - 1);
    
    // Draw axes & background grid
    final gridPaint = Paint()
      ..color = textColor.withOpacity(0.1)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final axisHeight = size.height - 24; // Leave 24px for labels

    for (int i = 0; i <= 4; i++) {
      final y = axisHeight - (axisHeight * (i / 4));
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final barPaint = Paint()
      ..color = const Color(0xFF6B9F51) // Main color for bars
      ..style = PaintingStyle.fill;
      
    final labelStyle = AppStyle.font(
      color: textColor.withOpacity(0.6),
      fontSize: 12,
      fontWeight: FontWeight.w700,
    );
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    for (int i = 0; i < data.length; i++) {
      final x = i * (barWidth + spacing);
      final barHeight = (data[i] / maxData) * axisHeight * progress;
      final y = axisHeight - barHeight;
      
      // Draw bar with rounded top corners
      final rrect = RRect.fromRectAndCorners(
        Rect.fromLTWH(x, y, barWidth, barHeight),
        topLeft: const Radius.circular(8),
        topRight: const Radius.circular(8),
        bottomLeft: const Radius.circular(2),
        bottomRight: const Radius.circular(2),
      );
      
      canvas.drawRRect(rrect, barPaint);
      
      // Draw Label
      textPainter.text = TextSpan(text: labels[i], style: labelStyle);
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x + (barWidth / 2) - (textPainter.width / 2), size.height - 18),
      );
    }
  }

  @override
  bool shouldRepaint(covariant AnimatedBarChartPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.textColor != textColor;
  }
}
