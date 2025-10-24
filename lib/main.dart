import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled/projects_section.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'about_section.dart';
import 'contact_section.dart';
import 'experience_section.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF0EA5E9), brightness: Brightness.light);
    return MaterialApp(
      title: 'B. Thomas | Android & Flutter Dev',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});
  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final _scrollController = ScrollController();

  final aboutKey = GlobalKey();
  final projectsKey = GlobalKey();
  final experienceKey = GlobalKey();
  final contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
      alignment: 0.1,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<_NavItem> get _navItems => [
    _NavItem('About', () => _scrollTo(aboutKey)),
    _NavItem('Projects', () => _scrollTo(projectsKey)),
    _NavItem('Experience', () => _scrollTo(experienceKey)),
    _NavItem('Contact', () => _scrollTo(contactKey)),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;

    return Scaffold(
      appBar: AppBar(
        title: const Text('B. Thomas'),
        centerTitle: false,
        actions: isMobile
            ? null
            : [
          ..._navItems.map(
                (e) => TextButton(
              onPressed: e.onTap,
              child: Text(e.label),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton.tonal(
              onPressed: () => launchUrl(
                Uri.parse('https://example.com/Thomas_Resume.pdf'),
              ),
              child: const Text('Download Resume'),
            ),
          ),
        ],

      ),
      drawer: isMobile
          ? Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              const ListTile(
                title: Text('B. Thomas'),
                subtitle: Text('Android • Flutter • UI/UX'),
              ),
              const Divider(),
              ..._navItems.map((e) => ListTile(
                title: Text(e.label),
                onTap: () {
                  Navigator.pop(context);
                  e.onTap();
                },
              )),
              ListTile(
                title: const Text('Download Resume'),
                onTap: () => launchUrl(Uri.parse('https://example.com/Thomas_Resume.pdf')),
              ),
            ],
          ),
        ),
      )
          : null,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            SectionContainer(key: aboutKey, child: const AboutSection()),
            SectionContainer(key: projectsKey, child: const ProjectsSection()),
            SectionContainer(key: experienceKey, child: const ExperienceSection()),
            SectionContainer(key: contactKey, child: const ContactSection()),
            const Footer(),
          ],
        ),
      ),
    );
  }
}

class SectionContainer extends StatelessWidget {
  final Widget child;
  const SectionContainer({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final max = width > 1200 ? 1100.0 : (width > 900 ? 860.0 : width * 0.92);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 16),
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: max),
        child: child,
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Text(
        '© ${DateTime.now().year} B. Thomas — Built with Flutter Web',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.outline),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final VoidCallback onTap;
  _NavItem(this.label, this.onTap);
}

