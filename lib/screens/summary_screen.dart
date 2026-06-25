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
                        ? gradeColor.withAlpha(20) 
                        : colorScheme.surface,
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(
                      color: total > 0 
                          ? gradeColor.withAlpha(70) 
                          : colorScheme.outline.withAlpha(35),
                      width: 1.5,
                    ),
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
                      const SizedBox(height: 20.0),
                      Container(
                        width: 110.0,
                        height: 110.0,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: total > 0 
                              ? gradeColor.withAlpha(35) 
                              : colorScheme.outline.withAlpha(25),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: total > 0 
                                ? gradeColor.withAlpha(180) 
                                : colorScheme.outline.withAlpha(50),
                            width: 3.0,
                          ),
                        ),
                        child: Text(
                          total > 0 ? grade : '-',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: total > 0 ? gradeColor : colorScheme.onSurfaceVariant,
                            fontSize: 48.0,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24.0),
                      Text(
                        total > 0
                            ? 'Based on an average mark of ${avg.toStringAsFixed(1)}%'
                            : 'No subject data available',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (total > 0) ...[
                        const SizedBox(height: 18.0),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: LinearProgressIndicator(
                            value: avg / 100.0,
                            minHeight: 8.0,
                            backgroundColor: gradeColor.withAlpha(30),
                            valueColor: AlwaysStoppedAnimation<Color>(gradeColor),
                          ),
                        ),
                      ],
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
