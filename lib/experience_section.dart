import 'package:flutter/material.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Education & Experience', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          children: const [
            _Tile(
              title: 'B.Tech',
              subtitle: 'Graduate',
              body: 'Core CS/Engineering fundamentals. Projects & app development foundation.',
            ),
            _Tile(
              title: 'Android Developer — 2 years',
              subtitle: 'Kotlin/Java, Firebase, Play Store',
              body: 'Production Android apps, auth, realtime DB, storage, push notifications.',
            ),
            _Tile(
              title: 'Flutter Developer — 1.5 years',
              subtitle: 'Flutter Web & Mobile',
              body: 'Cross-platform apps, responsive UI, integrations (Spotify, payments, etc.).',
            ),
          ],
        ),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String body;
  const _Tile({required this.title, required this.subtitle, required this.body});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.primary)),
            const SizedBox(height: 12),
            Text(body),
          ]),
        ),
      ),
    );
  }
}
