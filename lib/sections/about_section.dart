import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/scroll_aware_widget.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const List<_Skill> _skills = [
    _Skill('Flutter & Cross-Platform (iOS/Android)', 0.95, AppTheme.flutterBlueLight),
    _Skill('Dart & TypeScript', 0.93, AppTheme.flutterBlueDark),
    _Skill('Next.js, React & Tailwind CSS', 0.90, AppTheme.dartTeal),
    _Skill('Supabase, PostgreSQL & RLS/RBAC', 0.90, Color(0xFF2EA043)),
    _Skill('BLE, Nearby Connections & Wi-Fi Direct', 0.88, Color(0xFF6E40C9)),
    _Skill('TCP Sockets & Offline P2P Protocols', 0.88, Color(0xFF512BD4)),
    _Skill('REST APIs & .NET Backend', 0.86, Color(0xFFF57C00)),
    _Skill('AI-Assisted Dev & Modern Tools', 0.92, Color(0xFFF05133)),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobileOrTablet = width < 1025;

    return Container(
      color: AppTheme.surface,
      child: SectionWrapper(
        child: ScrollAwareWidget(
          id: 'about',
          builder: (context, visible) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Label
                const SectionLabel(text: 'ABOUT ME')
                    .animate(target: visible ? 1 : 0)
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.3, end: 0),

                const SizedBox(height: 20),

                // Heading
                const SectionHeading(text: 'Who am I?')
                    .animate(target: visible ? 1 : 0)
                    .fadeIn(duration: 600.ms, delay: 100.ms)
                    .slideY(begin: 0.3, end: 0),

                const SizedBox(height: 48),

                if (isMobileOrTablet)
                  _mobileLayout(visible)
                else
                  _desktopLayout(visible),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _desktopLayout(bool visible) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: _BioCard(visible: visible),
        ),
        const SizedBox(width: 56),
        Expanded(
          flex: 7,
          child: _SkillBars(skills: _skills, visible: visible),
        ),
      ],
    );
  }

  Widget _mobileLayout(bool visible) {
    return Column(
      children: [
        _BioCard(visible: visible),
        const SizedBox(height: 40),
        _SkillBars(skills: _skills, visible: visible),
      ],
    );
  }
}

class _BioCard extends StatelessWidget {
  final bool visible;
  const _BioCard({required this.visible});

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 600;
    return Container(
      padding: EdgeInsets.all(isSmall ? 20 : 32),
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile photo
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.flutterBlueLight.withValues(alpha: 0.35),
                    blurRadius: 24,
                    spreadRadius: 4,
                  ),
                ],
                border: Border.all(
                  color: AppTheme.flutterBlueLight.withValues(alpha: 0.6),
                  width: 3,
                ),
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/Me.jpeg',
                  fit: BoxFit.cover,
                  width: 120,
                  height: 120,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: const BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.flutter_dash,
                        size: 56,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),
            ),
          )
              .animate(target: visible ? 1 : 0)
              .fadeIn(duration: 600.ms, delay: 200.ms)
              .scale(begin: const Offset(0.7, 0.7), end: const Offset(1, 1)),

          const SizedBox(height: 24),

          Text(
            'Software Engineer and Computer Engineering graduate building cross-platform mobile apps with Flutter and full-stack web platforms with Next.js, TypeScript, and Supabase. Experienced in BLE and TCP/IP communication, offline peer-to-peer networking, secure database design (RLS, RBAC), and AI-assisted development, with strong communication skills.',
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 15,
              height: 1.75,
            ),
          )
              .animate(target: visible ? 1 : 0)
              .fadeIn(duration: 600.ms, delay: 300.ms),

          const SizedBox(height: 24),

          // Education & Certification card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.school_outlined,
                        size: 18, color: AppTheme.flutterBlueLight),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'B.Sc. Computer Engineering (2026)',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Bihira Higher Institute of Engineering and Technology (Graduation Project: A+)',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Divider(color: AppTheme.border, height: 1),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.workspace_premium_outlined,
                        size: 18, color: AppTheme.dartTeal),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Certification',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'The Complete Flutter Development Bootcamp with Dart (Udemy)',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
              .animate(target: visible ? 1 : 0)
              .fadeIn(duration: 600.ms, delay: 450.ms),

          const SizedBox(height: 20),

          // Detail chips
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _DetailChip(icon: Icons.location_on_outlined, label: 'Egypt'),
              _DetailChip(icon: Icons.code_rounded, label: 'Full-Stack & Mobile'),
              _DetailChip(icon: Icons.bluetooth, label: 'Specializing in BLE'),
              _DetailChip(icon: Icons.devices_other, label: 'IoT & Hardware'),
            ],
          )
              .animate(target: visible ? 1 : 0)
              .fadeIn(duration: 600.ms, delay: 500.ms),
        ],
      ),
    )
        .animate(target: visible ? 1 : 0)
        .fadeIn(duration: 700.ms, delay: 100.ms)
        .slideX(begin: -0.1, end: 0);
  }
}

class _DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _DetailChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.flutterBlueDark.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
            color: AppTheme.flutterBlueDark.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppTheme.flutterBlueLight),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.flutterBlueLight,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _Skill {
  final String name;
  final double level;
  final Color color;
  const _Skill(this.name, this.level, this.color);
}

class _SkillCategory {
  final String title;
  final IconData icon;
  final List<String> skills;
  const _SkillCategory(this.title, this.icon, this.skills);
}

class _SkillBars extends StatefulWidget {
  final List<_Skill> skills;
  final bool visible;

  const _SkillBars({
    required this.skills,
    required this.visible,
  });

  @override
  State<_SkillBars> createState() => _SkillBarsState();
}

class _SkillBarsState extends State<_SkillBars> {
  String? _selectedChip;

  static const List<_SkillCategory> _categories = [
    _SkillCategory('Languages', Icons.code_rounded, [
      'Dart', 'TypeScript', 'JavaScript', 'Python',
    ]),
    _SkillCategory('Mobile', Icons.phone_android_rounded, [
      'Flutter', 'Cross-Platform iOS & Android', 'Provider', 'Dio', 'Clean Architecture',
    ]),
    _SkillCategory('Web', Icons.web_rounded, [
      'Next.js', 'React', 'Tailwind CSS', 'shadcn/ui', 'Framer Motion', 'Zod', 'React Hook Form', 'i18n (AR/EN)',
    ]),
    _SkillCategory('Backend & Databases', Icons.storage_rounded, [
      'Supabase', 'PostgreSQL', 'Row-Level Security', 'Firebase', 'REST APIs', '.NET REST API', 'JWT', 'Docker',
    ]),
    _SkillCategory('Hardware & IoT', Icons.memory_rounded, [
      'BLE', 'Google Nearby Connections API', 'Wi-Fi Direct', 'TCP Sockets', 'Arduino', 'TinyML',
    ]),
    _SkillCategory('Tools & AI', Icons.psychology_outlined, [
      'Git', 'GitHub', 'Vercel', 'Google Gemini API', 'Claude Code', 'Windsurf', 'Antigravity', 'Android Studio Gemini',
    ]),
  ];

  bool _isSkillHighlighted(String skillName) {
    if (_selectedChip == null) return false;
    final chip = _selectedChip!.toLowerCase();
    final skill = skillName.toLowerCase();

    if (chip == 'dart' || chip == 'typescript' || chip == 'javascript' || chip == 'python') {
      return skill.contains('dart') || skill.contains('typescript');
    }
    if (chip == 'flutter' || chip.contains('cross-platform') || chip == 'provider' || chip == 'dio' || chip.contains('clean architecture')) {
      return skill.contains('flutter') || skill.contains('cross-platform');
    }
    if (chip.contains('next.js') || chip == 'react' || chip.contains('tailwind') || chip.contains('shadcn') || chip.contains('framer') || chip == 'zod' || chip.contains('hook form') || chip.contains('i18n')) {
      return skill.contains('next.js') || skill.contains('react');
    }
    if (chip.contains('supabase') || chip.contains('postgresql') || chip.contains('security') || chip == 'firebase' || chip.contains('rest') || chip == 'jwt' || chip == 'docker') {
      return skill.contains('supabase') || skill.contains('postgresql') || skill.contains('rest');
    }
    if (chip == 'ble' || chip.contains('nearby') || chip.contains('wi-fi') || chip.contains('arduino') || chip.contains('tinyml')) {
      return skill.contains('ble') || skill.contains('nearby');
    }
    if (chip.contains('tcp') || chip.contains('sockets')) {
      return skill.contains('tcp') || skill.contains('p2p');
    }
    if (chip == 'git' || chip == 'github' || chip == 'vercel' || chip.contains('gemini') || chip.contains('claude') || chip.contains('windsurf') || chip.contains('antigravity') || chip.contains('android studio')) {
      return skill.contains('tools') || skill.contains('ai');
    }

    return skill.contains(chip);
  }

  void _onChipTapped(String label) {
    setState(() {
      if (_selectedChip == label) {
        _selectedChip = null;
      } else {
        _selectedChip = label;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Technical Skills',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (_selectedChip != null)
              GestureDetector(
                onTap: () => setState(() => _selectedChip = null),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.flutterBlueDark.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.flutterBlueLight.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Highlighting: $_selectedChip',
                        style: const TextStyle(
                          color: AppTheme.flutterBlueLight,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.close_rounded,
                          size: 13, color: AppTheme.flutterBlueLight),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        ...List.generate(widget.skills.length, (i) {
          final s = widget.skills[i];
          final isHighlighted = _isSkillHighlighted(s.name);
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _AnimatedSkillBar(
              skill: s,
              visible: widget.visible,
              isHighlighted: isHighlighted,
              delay: Duration(milliseconds: 150 + i * 70),
            ),
          );
        }),
        const SizedBox(height: 28),
        Row(
          children: [
            const Text(
              'Skills & Technologies',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              '(tap to highlight)',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        ..._categories.asMap().entries.map((catEntry) {
          final cat = catEntry.value;
          final catIndex = catEntry.key;
          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(cat.icon, size: 14, color: AppTheme.flutterBlueLight),
                    const SizedBox(width: 8),
                    Text(
                      cat.title,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: cat.skills.asMap().entries.map((e) {
                    final isSelected = _selectedChip == e.value;
                    return _TechChip(
                      label: e.value,
                      isSelected: isSelected,
                      onTap: () => _onChipTapped(e.value),
                    )
                        .animate(target: widget.visible ? 1 : 0)
                        .fadeIn(
                          duration: 400.ms,
                          delay: Duration(
                              milliseconds: 500 + catIndex * 50 + e.key * 25),
                        )
                        .scale(
                          begin: const Offset(0.85, 0.85),
                          end: const Offset(1, 1),
                        );
                  }).toList(),
                ),
              ],
            ),
          );
        }),
      ],
    )
        .animate(target: widget.visible ? 1 : 0)
        .fadeIn(duration: 700.ms, delay: 100.ms)
        .slideX(begin: 0.1, end: 0);
  }
}

class _AnimatedSkillBar extends StatefulWidget {
  final _Skill skill;
  final bool visible;
  final bool isHighlighted;
  final Duration delay;

  const _AnimatedSkillBar({
    required this.skill,
    required this.visible,
    required this.isHighlighted,
    required this.delay,
  });

  @override
  State<_AnimatedSkillBar> createState() => _AnimatedSkillBarState();
}

class _AnimatedSkillBarState extends State<_AnimatedSkillBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
  }

  @override
  void didUpdateWidget(covariant _AnimatedSkillBar old) {
    super.didUpdateWidget(old);
    if (widget.visible && !old.visible) {
      Future.delayed(widget.delay, () {
        if (mounted) _ctrl.forward();
      });
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pct = (widget.skill.level * 100).toInt();
    final isHighlighted = widget.isHighlighted;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
      padding: EdgeInsets.symmetric(
        horizontal: isHighlighted ? 12 : 4,
        vertical: isHighlighted ? 8 : 2,
      ),
      decoration: BoxDecoration(
        color: isHighlighted
            ? widget.skill.color.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isHighlighted
              ? widget.skill.color.withValues(alpha: 0.6)
              : Colors.transparent,
          width: 1.5,
        ),
        boxShadow: isHighlighted
            ? [
                BoxShadow(
                  color: widget.skill.color.withValues(alpha: 0.28),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
              ]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isHighlighted) ...[
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.skill.color,
                        boxShadow: [
                          BoxShadow(
                            color: widget.skill.color,
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  ],
                  Text(
                    widget.skill.name,
                    style: TextStyle(
                      color: isHighlighted
                          ? Colors.white
                          : AppTheme.textPrimary,
                      fontSize: 13,
                      fontWeight: isHighlighted
                          ? FontWeight.w700
                          : FontWeight.w500,
                      letterSpacing: isHighlighted ? 0.2 : 0,
                    ),
                  ),
                ],
              ),
              Text(
                '$pct%',
                style: TextStyle(
                  color: widget.skill.color,
                  fontSize: isHighlighted ? 14 : 13,
                  fontWeight: isHighlighted
                      ? FontWeight.w800
                      : FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                height: isHighlighted ? 8 : 6,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.border,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: AnimatedBuilder(
                  animation: _anim,
                  builder: (_, __) {
                    final targetWidth =
                        constraints.maxWidth * _anim.value * widget.skill.level;
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: targetWidth.clamp(0.0, constraints.maxWidth),
                        height: isHighlighted ? 8 : 6,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              widget.skill.color,
                              widget.skill.color.withValues(
                                alpha: isHighlighted ? 0.9 : 0.6,
                              ),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: widget.skill.color.withValues(
                                alpha: isHighlighted ? 0.7 : 0.4,
                              ),
                              blurRadius: isHighlighted ? 12 : 6,
                              spreadRadius: isHighlighted ? 1 : 0,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TechChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TechChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.flutterBlueDark.withValues(alpha: 0.35)
                : (_hovered
                    ? AppTheme.flutterBlueDark.withValues(alpha: 0.2)
                    : AppTheme.surfaceElevated),
            borderRadius: BorderRadius.circular(10),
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
                      color: AppTheme.flutterBlueLight.withValues(alpha: 0.4),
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
                  margin: const EdgeInsets.only(right: 6),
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
                          : AppTheme.textSecondary),
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: isSelected ? 0.2 : 0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
