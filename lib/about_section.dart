import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Profile Photo
        CircleAvatar(
          radius: 50, // size of photo
          backgroundImage: AssetImage('assets/images/profile.jpg'),
        ),
        const SizedBox(width: 20),

        // 🔹 Text Section
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, I’m B. Thomas 👋',
                style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),

              Text(
                'Android Developer • Flutter Developer • UI/UX Designer',
                style: t.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Nenu oka Android & Flutter developer. Kotha innovative thoughts tho apps build cheyyadam, '
                    'already build chesina apps ni continuous ga update cheyyadam ante interest. Simple ga cheppali ante, '
                    'nenu oka UI/UX designer ni — user-friendly, clean interfaces create chestha.',
                style: t.bodyLarge,
              ),
              const SizedBox(height: 20),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: const [
                  _Chip('Android (2 yrs)'),
                  _Chip('Flutter (1.5 yrs)'),
                  _Chip('Dart'),
                  _Chip('Firebase'),
                  _Chip('Spotify API'),
                  _Chip('UI/UX'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  const _Chip(this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}


