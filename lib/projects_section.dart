import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Projects', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 24),

        // Project 1: Chat App with Spotify Integration
        _ProjectCard(
          title: 'Chat Application with Spotify Integration',
          chips: const ['Flutter', 'Firebase', 'Spotify API'],
          description:
          'Users chat chestu Spotify button click chesi recent songs select chesi share cheyyachu. '
              'Shared songs chat UI lo preview avuthayi (songssender_layout). Authentication + Spotify integration + Firebase.',
          imagePaths: const ['assets/images/chat_spotify_1.png', 'assets/images/chat_spotify_2.png'],
          youtubeId: 'dQw4w9WgXcQ', // REPLACE with your demo video ID
          repoUrl: 'https://github.com/yourname/chat-spotify', // optional
          liveUrl: 'https://example.com/chat-spotify', // optional
        ),
        const SizedBox(height: 28),

        // Project 2: Salon Slot Booking
        _ProjectCard(
          title: 'Salon Shop Slot Booking (Client Project)',
          chips: const ['Flutter', 'Firebase', 'Calendar'],
          description:
          'Salon shop lo customers slots book cheskovadaniki complete flow: services list, slot availability, booking confirmation, '
              'admin side approvals. Client requirement prakaram deploy chesam.',
          imagePaths: const ['assets/images/im.jpg', 'assets/images/salon_2.png'],
          youtubeId: 'M7lc1UVf-VE', // REPLACE with your demo video ID
          repoUrl: null,
          liveUrl: null,
        ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final List<String> chips;
  final String description;
  final List<String> imagePaths;
  final String? repoUrl;
  final String? liveUrl;
  final String? youtubeId;

  const _ProjectCard({
    required this.title,
    required this.chips,
    required this.description,
    required this.imagePaths,
    this.repoUrl,
    this.liveUrl,
    this.youtubeId,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    final media = <Widget>[
      _ImageStrip(imagePaths: imagePaths),
      const SizedBox(height: 12),
      if (youtubeId != null) _YouTubeBox(videoId: youtubeId!),
    ];

    final textSide = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: chips.map((e) => Chip(label: Text(e))).toList(),
        ),
        const SizedBox(height: 12),
        Text(description),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          children: [
            if (repoUrl != null)
              OutlinedButton.icon(
                onPressed: () => launchUrl(Uri.parse(repoUrl!)),
                icon: const Icon(Icons.code),
                label: const Text('Repository'),
              ),
            if (liveUrl != null)
              FilledButton.icon(
                onPressed: () => launchUrl(Uri.parse(liveUrl!)),
                icon: const Icon(Icons.public),
                label: const Text('Live Demo'),
              ),
          ],
        ),
      ],
    );

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: isWide
            ? Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 7, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: media)),
            const SizedBox(width: 24),
            Expanded(flex: 5, child: textSide),
          ],
        )
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ...media,
          const SizedBox(height: 16),
          textSide,
        ]),
      ),
    );
  }
}

class _ImageStrip extends StatefulWidget {
  final List<String> imagePaths;
  const _ImageStrip({required this.imagePaths});

  @override
  State<_ImageStrip> createState() => _ImageStripState();
}

class _ImageStripState extends State<_ImageStrip> {
  int idx = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.asset(widget.imagePaths[idx], fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.imagePaths.length, (i) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text('${i + 1}'),
                selected: i == idx,
                onSelected: (_) => setState(() => idx = i),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _YouTubeBox extends StatelessWidget {
  final String videoId;
  const _YouTubeBox({required this.videoId});

  @override
  Widget build(BuildContext context) {
    final controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showFullscreenButton: true,
        enableCaption: true,
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: YoutubePlayerScaffold(
          controller: controller,
          builder: (context, player) => YoutubePlayer(
            controller: controller..loadVideoById(videoId: videoId),
          ),
        ),
      ),
    );
  }
}
