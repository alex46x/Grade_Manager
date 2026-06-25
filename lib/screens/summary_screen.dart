import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final subjectProvider = context.watch<SubjectProvider>();

    final total = subjectProvider.totalSubjects;
    final avg = subjectProvider.averageMark;
    final grade = subjectProvider.overallGrade;
    final passing = subjectProvider.passingSubjects.length;

    Color getGradeColor(String gradeLetter) {
      switch (gradeLetter) {
        case 'A':
          return colorScheme.secondary;
        case 'B':
          return colorScheme.primary;
        case 'C':
          return const Color(0xFFF59E0B);
        case 'F':
        default:
          return colorScheme.error;
      }
    }

    final gradeColor = getGradeColor(grade);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16.0),
                Text(
                  'Academic Summary',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  'Overview of your academic performance and grades.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 32.0),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28.0),
                  decoration: BoxDecoration(
                    color: total > 0 
                        ? gradeColor.withAlpha(12) 
                        : colorScheme.surface,
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(
                      color: total > 0 
                          ? gradeColor.withAlpha(60) 
                          : colorScheme.outline.withAlpha(35),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.shadow.withAlpha(5),
                        blurRadius: 20.0,
                        offset: const Offset(0, 10.0),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Overall Grade',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: total > 0 ? gradeColor : colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 28.0),
                      CustomPaint(
                        size: const Size(130.0, 130.0),
                        painter: RadialProgressPainter(
                          progress: total > 0 ? avg / 100.0 : 0.0,
                          progressColor: total > 0 ? gradeColor : colorScheme.outline.withAlpha(50),
                          backgroundColor: total > 0 ? gradeColor.withAlpha(30) : colorScheme.outline.withAlpha(20),
                        ),
                        child: SizedBox(
                          width: 130.0,
                          height: 130.0,
                          child: Center(
                            child: Text(
                              total > 0 ? grade : '-',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: total > 0 ? gradeColor : colorScheme.onSurfaceVariant,
                                fontSize: 44.0,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28.0),
                      Text(
                        total > 0
                            ? 'Based on an average mark of ${avg.toStringAsFixed(1)}%'
                            : 'No subject data available',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        theme: theme,
                        icon: Icons.menu_book_outlined,
                        iconColor: colorScheme.primary,
                        title: 'Total Subjects',
                        value: '$total',
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: _buildMetricCard(
                        theme: theme,
                        icon: Icons.percent_outlined,
                        iconColor: const Color(0xFFF59E0B),
                        title: 'Average Mark',
                        value: total > 0 ? '${avg.toStringAsFixed(1)}%' : '-',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricCard(
                        theme: theme,
                        icon: Icons.check_circle_outline_outlined,
                        iconColor: colorScheme.secondary,
                        title: 'Passing Subjects',
                        value: '$passing / $total',
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: _buildMetricCard(
                        theme: theme,
                        icon: Icons.school_outlined,
                        iconColor: const Color(0xFF8B5CF6),
                        title: 'Passing Rate',
                        value: total > 0 
                            ? '${((passing / total) * 100).toStringAsFixed(0)}%'
                            : '-',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required ThemeData theme,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    final colorScheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outline.withAlpha(35),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: iconColor.withAlpha(25),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20.0,
            ),
          ),
          const SizedBox(height: 14.0),
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4.0),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 22.0,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class RadialProgressPainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;

  RadialProgressPainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 10.0;

    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius - strokeWidth / 2, bgPaint);

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    final sweepAngle = 2 * 3.1415926535 * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -3.1415926535 / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant RadialProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}
