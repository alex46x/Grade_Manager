import 'package:flutter/material.dart';
import '../models/subject.dart';

class SubjectCard extends StatelessWidget {
  final Subject subject;

  const SubjectCard({Key? key, required this.subject}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color getGradeColor(String grade) {
      switch (grade) {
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

    final gradeColor = getGradeColor(subject.grade);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6.0),
                  Row(
                    children: [
                      Icon(
                        Icons.assessment_outlined,
                        size: 16.0,
                        color: colorScheme.onSurfaceVariant.withAlpha(180),
                      ),
                      const SizedBox(width: 6.0),
                      Text(
                        'Mark: ${subject.mark.toStringAsFixed(1)}%',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 52.0,
              height: 52.0,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: gradeColor.withAlpha(35),
                shape: BoxShape.circle,
                border: Border.all(
                  color: gradeColor.withAlpha(200),
                  width: 2.0,
                ),
              ),
              child: Text(
                subject.grade,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: gradeColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 18.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
