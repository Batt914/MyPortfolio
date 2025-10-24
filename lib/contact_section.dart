import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Contact', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Text('Let’s build something great together.'),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _ActionChip(
              icon: Icons.mail,
              label: 'bthomas.dev@example.com', // REPLACE
              onTap: () => launchUrl(Uri.parse('mailto:bthomas.dev@example.com')),
            ),
            _ActionChip(
              icon: Icons.phone,
              label: '+91-90000-00000', // REPLACE
              onTap: () => launchUrl(Uri.parse('tel:+919000000000')),
            ),
            _IconBtn(FontAwesomeIcons.github, 'https://github.com/yourname'),
            _IconBtn(FontAwesomeIcons.linkedin, 'https://www.linkedin.com/in/yourname'),
            _IconBtn(FontAwesomeIcons.xTwitter, 'https://twitter.com/yourname'),
            _IconBtn(FontAwesomeIcons.instagram, 'https://instagram.com/yourname'),
          ],
        ),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionChip({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final String url;
  const _IconBtn(this.icon, this.url, {super.key});
  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      icon: Icon(icon),
      style: IconButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
    );
  }
}
