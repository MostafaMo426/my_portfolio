import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_aware_widget.dart';

enum ProjectFilter { all, mobile, web }

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectFilter _filter = ProjectFilter.all;

  static const List<_ProjectData> _projects = [
    _ProjectData(
      title: 'Weave',
      subtitle: 'Off-Grid P2P Chat App',
      date: 'Nov 2025 – Dec 2025',
      description:
          'Fully offline P2P chat app with a serverless cluster topology and a 2-phase hybrid protocol: '
          'BLE for low-power discovery, auto-upgraded to Wi-Fi Direct (SoftAP) for high-speed transfer up to 80m range.',
      techStack: ['Flutter', 'Dart', 'Google Nearby Connections API', 'BLE', 'Wi-Fi Direct'],
      githubUrl: 'https://github.com/MostafaMo426/Weave',
      liveDemoUrl: null,
      gradientColors: [Color(0xFF6E40C9), Color(0xFFB067F5)],
      icon: Icons.hub_outlined,
      badge: null,
      filter: ProjectFilter.mobile,
    ),
    _ProjectData(
      title: 'Lanco',
      subtitle: 'LAN Offline Chat Application',
      date: 'Dec 2025 – Jan 2026',
      description:
          '100% offline LAN chat app using raw TCP Sockets with a Host/Client architecture, '
          'automatic IP discovery, and a UTF-8 serialization layer supporting bilingual EN/AR (RTL) messaging with live connection status.',
      techStack: ['Flutter', 'Dart', 'TCP Sockets', 'LAN', 'P2P', 'EN/AR (RTL)'],
      githubUrl: 'https://github.com/MostafaMo426/Lanco',
      liveDemoUrl: null,
      gradientColors: [Color(0xFF0175C2), Color(0xFF54C5F8)],
      icon: Icons.chat_bubble_outline_rounded,
      badge: null,
      filter: ProjectFilter.mobile,
    ),
    _ProjectData(
      title: 'EdgeVoice',
      subtitle: 'AI Smart Home App',
      date: 'Feb 2026 – May 2026',
      description:
          'Smart home controller connecting to an Arduino Nano 33 BLE Sense via secure BLE to toggle a 4-relay array '
          'with offline TinyML voice recognition, using JWT auth, Dio, and Provider. Graduation project, grade A+.',
      techStack: ['Flutter', 'Dart', 'BLE', '.NET REST API', 'Provider', 'TinyML', 'Dio'],
      githubUrl: 'https://github.com/MostafaMo426/EdgeVoice',
      liveDemoUrl: null,
      gradientColors: [Color(0xFF00B4AB), Color(0xFF0080FF)],
      icon: Icons.home_outlined,
      badge: 'A+',
      filter: ProjectFilter.mobile,
    ),
    _ProjectData(
      title: 'PetroProf',
      subtitle: 'B2B Rope Access Training & Manpower Platform',
      date: '2026',
      description:
          'B2B SaaS portal for IRATA rope-access training and manpower dispatch with Next.js 14, Tailwind CSS, '
          'Supabase auth and middleware, Google Gemini AI integration, Zod-validated forms, and Vercel deployment.',
      techStack: ['Next.js', 'TypeScript', 'Supabase', 'Tailwind CSS', 'Gemini AI', 'Zod', 'Vercel'],
      githubUrl: null,
      liveDemoUrl: 'https://petroprof.vercel.app',
      gradientColors: [Color(0xFFF57C00), Color(0xFFFFB74D)],
      icon: Icons.business_outlined,
      badge: null,
      filter: ProjectFilter.web,
    ),
    _ProjectData(
      title: 'RopeLink',
      subtitle: 'Industrial Manpower Marketplace',
      date: '2026',
      description:
          'Bilingual (AR/EN) B2B marketplace with a weighted matching engine, 7-stage mobilization state machine, '
          'real-time chat, and RLS/RBAC with audit triggers, verified by 62 automated tests.',
      techStack: ['Next.js 16', 'React 19', 'Supabase', 'PostgreSQL', 'TypeScript', 'RLS/RBAC'],
      githubUrl: null,
      liveDemoUrl: 'https://ropelink.vercel.app',
      gradientColors: [Color(0xFF059669), Color(0xFF10B981)],
      icon: Icons.handshake_outlined,
      badge: null,
      filter: ProjectFilter.web,
    ),
  ];

  List<_ProjectData> get _filteredProjects {
    if (_filter == ProjectFilter.all) return _projects;
    return _projects.where((p) => p.filter == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProjects;

    return SectionWrapper(
      child: ScrollAwareWidget(
        id: 'projects',
        builder: (context, visible) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionLabel(text: 'PROJECTS')
                  .animate(target: visible ? 1 : 0)
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 20),

              const SectionHeading(text: 'What I\'ve built')
                  .animate(target: visible ? 1 : 0)
                  .fadeIn(duration: 600.ms, delay: 100.ms)
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 12),

              Text(
                'A selection of projects showcasing cross-platform mobile apps, '
                'full-stack web platforms, and hardware integrations.',
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 15,
                  height: 1.7,
                ),
              ).animate(target: visible ? 1 : 0)
                  .fadeIn(duration: 600.ms, delay: 200.ms),

              const SizedBox(height: 36),

              // Filter row
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: [
                  _FilterButton(
                    label: 'All',
                    count: _projects.length,
                    isSelected: _filter == ProjectFilter.all,
                    onTap: () => setState(() => _filter = ProjectFilter.all),
                  ),
                  _FilterButton(
                    label: 'Mobile',
                    count: _projects.where((p) => p.filter == ProjectFilter.mobile).length,
                    isSelected: _filter == ProjectFilter.mobile,
                    onTap: () => setState(() => _filter = ProjectFilter.mobile),
                  ),
                  _FilterButton(
                    label: 'Web',
                    count: _projects.where((p) => p.filter == ProjectFilter.web).length,
                    isSelected: _filter == ProjectFilter.web,
                    onTap: () => setState(() => _filter = ProjectFilter.web),
                  ),
                ],
              ).animate(target: visible ? 1 : 0)
                  .fadeIn(duration: 500.ms, delay: 250.ms),

              const SizedBox(height: 36),

              LayoutBuilder(
                builder: (context, constraints) {
                  final maxWidth = constraints.maxWidth;
                  if (maxWidth < 600) {
                    // Mobile: 1 full-width card
                    return Column(
                      children: filtered.map((p) {
                        return Padding(
                          key: ValueKey(p.title),
                          padding: const EdgeInsets.only(bottom: 24),
                          child: _ProjectCard(
                            project: p,
                            visible: visible,
                            delay: const Duration(milliseconds: 150),
                          ),
                        );
                      }).toList(),
                    );
                  } else if (maxWidth < 1000) {
                    // Tablet: 2 cards per row
                    final cardWidth = (maxWidth - 24) / 2;
                    return Wrap(
                      spacing: 24,
                      runSpacing: 24,
                      children: filtered.map((p) {
                        return SizedBox(
                          key: ValueKey(p.title),
                          width: cardWidth,
                          child: _ProjectCard(
                            project: p,
                            visible: visible,
                            delay: const Duration(milliseconds: 150),
                          ),
                        );
                      }).toList(),
                    );
                  } else {
                    // Desktop: 3 cards per row
                    final cardWidth = (maxWidth - 48) / 3;
                    return Wrap(
                      spacing: 24,
                      runSpacing: 24,
                      children: filtered.map((p) {
                        return SizedBox(
                          key: ValueKey(p.title),
                          width: cardWidth,
                          child: _ProjectCard(
                            project: p,
                            visible: visible,
                            delay: const Duration(milliseconds: 150),
                          ),
                        );
                      }).toList(),
                    );
                  }
                },
              ),

              const SizedBox(height: 48),

              // ── View All Projects button ──────────────────────
              Center(
                child: _ViewAllProjectsButton(visible: visible),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FilterButton extends StatefulWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterButton({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_FilterButton> createState() => _FilterButtonState();
}

class _FilterButtonState extends State<_FilterButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isSelected = widget.isSelected;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.flutterBlueDark.withValues(alpha: 0.35)
                : (_hovered
                    ? AppTheme.flutterBlueDark.withValues(alpha: 0.15)
                    : AppTheme.surfaceElevated),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? AppTheme.flutterBlueLight
                  : (_hovered
                      ? AppTheme.flutterBlueLight.withValues(alpha: 0.6)
                      : AppTheme.border),
              width: isSelected ? 1.8 : 1.0,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppTheme.flutterBlueLight.withValues(alpha: 0.35),
                      blurRadius: 14,
                      spreadRadius: 1,
                    ),
                  ]
                : (_hovered ? AppTheme.blueGlow : []),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected) ...[
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.flutterBlueLight,
                  ),
                ),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  color: isSelected
                      ? AppTheme.flutterBlueLight
                      : (_hovered
                          ? AppTheme.flutterBlueLight
                          : AppTheme.textPrimary),
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.flutterBlueLight.withValues(alpha: 0.25)
                      : AppTheme.surface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${widget.count}',
                  style: TextStyle(
                    color: isSelected
                        ? AppTheme.flutterBlueLight
                        : AppTheme.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectData {
  final String title;
  final String subtitle;
  final String date;
  final String description;
  final List<String> techStack;
  final String? githubUrl;
  final String? liveDemoUrl;
  final List<Color> gradientColors;
  final IconData icon;
  final String? badge;
  final ProjectFilter filter;

  bool get isWeb => filter == ProjectFilter.web;

  const _ProjectData({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.description,
    required this.techStack,
    required this.githubUrl,
    required this.liveDemoUrl,
    required this.gradientColors,
    required this.icon,
    required this.badge,
    required this.filter,
  });
}

class _ProjectCard extends StatefulWidget {
  final _ProjectData project;
  final bool visible;
  final Duration delay;

  const _ProjectCard({
    required this.project,
    required this.visible,
    required this.delay,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  late AnimationController _hoverCtrl;
  late Animation<double> _elevation;

  @override
  void initState() {
    super.initState();
    _hoverCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 250));
    _elevation = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _hoverCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _hoverCtrl.dispose();
    super.dispose();
  }

  void _setHover(bool v) {
    setState(() => _hovered = v);
    if (v) {
      _hoverCtrl.forward();
    } else {
      _hoverCtrl.reverse();
    }
  }

  Future<void> _openGitHub() async {
    final url = widget.project.githubUrl;
    if (url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openLiveDemo() async {
    final url = widget.project.liveDemoUrl;
    if (url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return AnimatedBuilder(
      animation: _elevation,
      builder: (_, child) {
        return Transform.translate(
          offset: Offset(0, -6 * _elevation.value),
          child: child,
        );
      },
      child: MouseRegion(
        onEnter: (_) => _setHover(true),
        onExit: (_) => _setHover(false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: AppTheme.cardGradient,
            border: Border.all(
              color: _hovered
                  ? p.gradientColors[0].withValues(alpha: 0.6)
                  : AppTheme.border,
              width: 1.5,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: p.gradientColors[0].withValues(alpha: 0.3),
                      blurRadius: 32,
                      spreadRadius: 2,
                    ),
                  ]
                : AppTheme.cardShadow,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero image area
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: p.gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Background pattern
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.1,
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 8,
                            ),
                            itemBuilder: (_, __) => Container(
                              margin: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.white),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            itemCount: 64,
                          ),
                        ),
                      ),
                      Center(
                        child: AnimatedScale(
                          scale: _hovered ? 1.12 : 1.0,
                          duration: const Duration(milliseconds: 250),
                          child: Icon(
                            p.icon,
                            size: 64,
                            color: Colors.white.withValues(alpha: 0.92),
                          ),
                        ),
                      ),
                      if (p.badge != null)
                        Positioned(
                          top: 16,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5A623),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFF5A623)
                                      .withValues(alpha: 0.5),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star_rounded,
                                    size: 14, color: Colors.white),
                                const SizedBox(width: 4),
                                Text(
                                  'Grade: ${p.badge}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              p.title,
                              style: const TextStyle(
                                color: AppTheme.textPrimary,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceElevated,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: AppTheme.border),
                            ),
                            child: Text(
                              p.date,
                              style: const TextStyle(
                                color: AppTheme.textMuted,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        p.subtitle,
                        style: TextStyle(
                          color: p.gradientColors[0],
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        p.description,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 14,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: p.techStack.map((t) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: p.gradientColors[0].withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color:
                                    p.gradientColors[0].withValues(alpha: 0.3),
                              ),
                            ),
                            child: Text(
                              t,
                              style: TextStyle(
                                color: p.gradientColors[0],
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Card button: GitHub for Mobile, Live Demo for Web
                      if (p.isWeb) ...[
                        GestureDetector(
                          onTap: _openLiveDemo,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 10),
                            decoration: BoxDecoration(
                              gradient:
                                  LinearGradient(colors: p.gradientColors),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: p.gradientColors[0]
                                      .withValues(alpha: 0.35),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.launch_rounded,
                                    color: Colors.white, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  'Live Demo',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ] else ...[
                        GestureDetector(
                          onTap: _openGitHub,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 10),
                            decoration: BoxDecoration(
                              gradient:
                                  LinearGradient(colors: p.gradientColors),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: p.gradientColors[0]
                                      .withValues(alpha: 0.35),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.code_rounded,
                                    color: Colors.white, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  'GitHub',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate(target: widget.visible ? 1 : 0)
        .fadeIn(duration: 700.ms, delay: widget.delay)
        .slideY(begin: 0.15, end: 0);
  }
}

// ── View All Projects on GitHub button ─────────────────────────────────────

class _ViewAllProjectsButton extends StatefulWidget {
  final bool visible;
  const _ViewAllProjectsButton({required this.visible});

  @override
  State<_ViewAllProjectsButton> createState() => _ViewAllProjectsButtonState();
}

class _ViewAllProjectsButtonState extends State<_ViewAllProjectsButton> {
  bool _hovered = false;

  Future<void> _launch() async {
    final uri = Uri.parse('https://github.com/MostafaMo426');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _launch,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(
              color: _hovered
                  ? AppTheme.flutterBlueLight
                  : AppTheme.border,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(14),
            color: _hovered
                ? AppTheme.flutterBlueDark.withValues(alpha: 0.15)
                : AppTheme.surfaceElevated,
            boxShadow: _hovered ? AppTheme.blueGlow : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.code_rounded,
                size: 20,
                color: _hovered
                    ? AppTheme.flutterBlueLight
                    : AppTheme.textSecondary,
              ),
              const SizedBox(width: 10),
              Text(
                'View All Projects on GitHub',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _hovered
                      ? AppTheme.flutterBlueLight
                      : AppTheme.textSecondary,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(width: 8),
              AnimatedPadding(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.only(left: _hovered ? 4.0 : 0.0),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: _hovered
                      ? AppTheme.flutterBlueLight
                      : AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate(target: widget.visible ? 1 : 0)
        .fadeIn(duration: 600.ms, delay: 700.ms)
        .slideY(begin: 0.2, end: 0);
  }
}
