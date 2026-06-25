import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/subject_card.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subjectProvider = context.watch<SubjectProvider>();
    final subjects = subjectProvider.subjects;

    if (subjects.isEmpty) {
      return const EmptyState();
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 16.0, bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Subject List',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    'Swipe left on a card to delete a subject.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: subjects.length,
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                itemBuilder: (context, index) {
                  final subject = subjects[index];

                  return Dismissible(
                    key: Key(subject.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 24.0),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Delete',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onError,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Icon(
                            Icons.delete_sweep,
                            color: theme.colorScheme.onError,
                            size: 28.0,
                          ),
                        ],
                      ),
                    ),
                    onDismissed: (direction) {
                      subjectProvider.removeSubject(subject.id);

                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${subject.name} has been removed.'),
                          behavior: SnackBarBehavior.floating,
                          action: SnackBarAction(
                            label: 'Undo',
                            textColor: theme.colorScheme.primaryContainer,
                            onPressed: () {
                              Provider.of<SubjectProvider>(context, listen: false)
                                  .addSubject(subject.name, subject.mark);
                            },
                          ),
                        ),
                      );
                    },
                    child: SubjectCard(subject: subject),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
