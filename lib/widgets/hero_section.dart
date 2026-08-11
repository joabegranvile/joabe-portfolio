import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/colors.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  const HeroSection({
    super.key,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
    _pulse = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;
    final primary = isDark ? AppColors.primary : LightColors.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 900;

        return Stack(
          children: [
            // Background glow blobs
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return Positioned.fill(
                  child: IgnorePointer(
                    child: Stack(
                      children: [
                        _GlowBlob(
                          color: isDark
                              ? const Color(0xFF1F6FEB)
                              : const Color(0xFF0969DA),
                          size: 420,
                          opacity: 0.12 * _pulse.value,
                          top: isDark ? -60 : 40,
                          left: isWide ? 200 : -160,
                        ),
                        _GlowBlob(
                          color: isDark
                              ? const Color(0xFF3FB950)
                              : const Color(0xFF1A7F37),
                          size: 340,
                          opacity: 0.08 * (2 - _pulse.value),
                          bottom: 20,
                          right: -100,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            // Grid pattern
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _GridPainter(
                    color: isDark ? AppColors.border : LightColors.border,
                    spacing: 44,
                  ),
                ),
              ),
            ),
            // Content
            if (isWide)
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: _buildContent(secondary, primary, isDark),
                    ),
                  ),
                  Expanded(flex: 2, child: _TerminalCard(isDark: isDark)),
                ],
              )
            else
              Padding(
                padding: const EdgeInsets.all(24),
                child: _buildContent(secondary, primary, isDark),
              ),
          ],
        );
      },
    );
  }

  Widget _buildContent(Color secondary, Color primary, bool isDark) {
    final height = MediaQuery.of(context).size.height;
    final compact = height < 640;
    final nameSize = compact ? 38.0 : 56.0;
    final subSize = compact ? 17.0 : 22.0;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: primary.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Disponível para oportunidades',
                  style: TextStyle(
                    fontSize: 13,
                    color: primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Olá, eu sou', style: TextStyle(fontSize: 20, color: secondary)),
          const SizedBox(height: 8),
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                primary,
                isDark ? const Color(0xFFA5D6FF) : const Color(0xFF54AEFF),
              ],
            ).createShader(bounds),
            child: Text(
              'Joabe Granvile',
              style: TextStyle(
                fontSize: nameSize,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Desenvolvedor Backend · Sistemas Distribuídos',
            style: TextStyle(
              fontSize: subSize,
              fontWeight: FontWeight.w500,
              color: secondary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Fintech · PIX · Boletos · Transferências\n'
            'Clean Architecture · SOLID · DDD',
            style: TextStyle(fontSize: 16, height: 1.6, color: secondary),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _GlowButton(
                onPressed: widget.onProjectsTap,
                icon: Icons.code,
                label: 'Ver Projetos',
                primary: primary,
              ),
              OutlinedButton.icon(
                onPressed: widget.onContactTap,
                icon: const Icon(Icons.mail_outline),
                label: const Text('Entrar em Contato'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  side: BorderSide(color: secondary.withValues(alpha: 0.4)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GlowButton extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final Color primary;

  const _GlowButton({
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.primary,
  });

  @override
  State<_GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<_GlowButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: widget.primary.withValues(alpha: 0.4),
                    blurRadius: 24,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: FilledButton.icon(
          onPressed: widget.onPressed,
          icon: const Icon(Icons.code),
          label: const Text('Ver Projetos'),
          style: FilledButton.styleFrom(
            backgroundColor: widget.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
        ),
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;
  final double opacity;
  final double? top, bottom, left, right;

  const _GlowBlob({
    required this.color,
    required this.size,
    required this.opacity,
    this.top,
    this.bottom,
    this.left,
    this.right,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: opacity),
              color.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final Color color;
  final double spacing;

  _GridPainter({required this.color, required this.spacing});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.06)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.spacing != spacing;
}

class _TerminalCard extends StatefulWidget {
  final bool isDark;

  const _TerminalCard({required this.isDark});

  @override
  State<_TerminalCard> createState() => _TerminalCardState();
}

class _TerminalCardState extends State<_TerminalCard>
    with SingleTickerProviderStateMixin {
  static const _demoCommands = <_TerminalCommand>[
    _TerminalCommand('whoami', ['joabe.granvile — backend engineer']),
    _TerminalCommand('cat stack.txt', [
      'TS · Node · NestJS · PostgreSQL · Redis',
      'Docker · K8s · GCP · Terraform',
    ]),
    _TerminalCommand('ls ~/projects', [
      'microsservices  nest-graphql  terraform-study',
    ]),
    _TerminalCommand('git status', ['✓ working on distributed systems']),
  ];

  static const _interactiveCommands = <_TerminalCommand>[
    _TerminalCommand('help', [
      'Comandos disponíveis:',
      '  help     — mostra esta ajuda',
      '  whoami   — quem sou eu',
      '  stack    — minhas tecnologias',
      '  projects — projetos no GitHub',
      '  contact  — formas de contato',
      '  clear    — limpa o terminal',
    ]),
    _TerminalCommand('whoami', ['joabe.granvile — backend engineer']),
    _TerminalCommand('stack', [
      'TypeScript · Node.js · NestJS',
      'PostgreSQL · Redis · Docker · K8s',
      'GCP · Terraform · Datadog',
    ]),
    _TerminalCommand('projects', [
      'github.com/joabegranvile',
      '  microsservices-template',
      '  Nest_GraphQL · Auth-Login-NestJs',
      '  encurtador-url · terraform-study',
    ]),
    _TerminalCommand('contact', [
      'email: joabesoaresgranvile.soares@gmail.com',
      'github: github.com/joabegranvile',
      'linkedin: linkedin.com/in/joabe-granvile',
    ]),
  ];

  late final AnimationController _blink;
  Timer? _timer;
  Timer? _pauseTimer;
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _inputFocus = FocusNode();

  int _commandIndex = 0;
  int _typedChars = 0;
  int _outputLines = 0;
  bool _waiting = false;
  bool _interactive = false;
  bool _showHint = false;
  final List<_TerminalEntry> _history = [];

  _TerminalCommand get _current => _demoCommands[_commandIndex];

  @override
  void initState() {
    super.initState();
    _blink = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    _timer = Timer.periodic(const Duration(milliseconds: 45), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pauseTimer?.cancel();
    _inputController.dispose();
    _inputFocus.dispose();
    _blink.dispose();
    super.dispose();
  }

  void _enableInteractive() {
    if (_interactive || !mounted) return;
    setState(() {
      _interactive = true;
      _timer?.cancel();
      _pauseTimer?.cancel();
      _waiting = false;
      if (_typedChars < _current.command.length) {
        _history.add(
          _TerminalEntry(_current.command, List.of(_current.output)),
        );
      }
      _showHint = true;
    });
  }

  void _runCommand(String raw) {
    final cmd = raw.trim().toLowerCase();
    _history.add(_TerminalEntry(cmd, const []));

    if (cmd == 'clear') {
      setState(() {
        _history.clear();
        _showHint = true;
      });
      return;
    }

    final match = _interactiveCommands.firstWhere(
      (c) => c.command == cmd,
      orElse: () => _TerminalCommand('', [
        'comando não encontrado: $cmd',
        'digite "help" para ver os comandos disponíveis.',
      ]),
    );
    setState(() {
      _history.last = _TerminalEntry(cmd, match.output);
      _showHint = false;
    });
  }

  void _tick() {
    if (!mounted || _interactive) return;
    setState(() {
      if (_waiting) return;

      if (_typedChars < _current.command.length) {
        _typedChars++;
        return;
      }

      if (_outputLines < _current.output.length) {
        _outputLines++;
        if (_outputLines == _current.output.length) {
          _history.add(
            _TerminalEntry(_current.command, List.of(_current.output)),
          );
          _commandIndex++;
          if (_commandIndex >= _demoCommands.length) {
            _waiting = true;
            _pauseTimer = Timer(const Duration(milliseconds: 3000), () {
              if (!mounted) return;
              setState(() {
                _history.clear();
                _commandIndex = 0;
                _typedChars = 0;
                _outputLines = 0;
                _waiting = false;
              });
            });
          } else {
            _typedChars = 0;
            _outputLines = 0;
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final border = widget.isDark ? AppColors.border : LightColors.border;
    final surface = widget.isDark ? AppColors.surface : LightColors.surface;
    final secondary = widget.isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;
    final accent = widget.isDark ? AppColors.accent : LightColors.accent;

    return Transform.rotate(
      angle: -0.02 * math.pi,
      child: GestureDetector(
        onTap: _enableInteractive,
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Dot(color: const Color(0xFFFF5F57)),
                  const SizedBox(width: 8),
                  _Dot(color: const Color(0xFFFEBC2E)),
                  const SizedBox(width: 8),
                  _Dot(color: const Color(0xFF28C840)),
                  const SizedBox(width: 16),
                  Text(
                    '~/joabe  zsh',
                    style: TextStyle(fontSize: 13, color: secondary),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              for (final entry in _history) ...[
                _PromptLine(
                  command: entry.command,
                  accent: accent,
                  blink: _blink,
                  showCursor: false,
                ),
                for (final line in entry.output)
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 6),
                    child: Text(
                      line,
                      style: TextStyle(fontSize: 14, color: secondary),
                    ),
                  ),
                const SizedBox(height: 6),
              ],
              if (_interactive) ...[
                if (_showHint)
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 8),
                    child: Text(
                      'clique e digite "help" para ver os comandos',
                      style: TextStyle(
                        fontSize: 13,
                        color: secondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                Row(
                  children: [
                    Text(
                      '➜ ',
                      style: TextStyle(
                        fontSize: 14,
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _inputController,
                        focusNode: _inputFocus,
                        style: const TextStyle(fontSize: 14),
                        decoration: const InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                        onSubmitted: (value) {
                          _runCommand(value);
                          _inputController.clear();
                        },
                      ),
                    ),
                    FadeTransition(
                      opacity: _blink,
                      child: Container(width: 9, height: 18, color: accent),
                    ),
                  ],
                ),
              ] else ...[
                _PromptLine(
                  command: _current.command.substring(0, _typedChars),
                  accent: accent,
                  blink: _blink,
                  showCursor: true,
                ),
                for (var i = 0; i < _outputLines; i++)
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 6),
                    child: Text(
                      _current.output[i],
                      style: TextStyle(fontSize: 14, color: secondary),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PromptLine extends StatelessWidget {
  final String command;
  final Color accent;
  final Animation<double> blink;
  final bool showCursor;

  const _PromptLine({
    required this.command,
    required this.accent,
    required this.blink,
    required this.showCursor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '➜ ',
            style: TextStyle(
              fontSize: 14,
              color: accent,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(command, style: const TextStyle(fontSize: 14)),
          if (showCursor) ...[
            const SizedBox(width: 2),
            FadeTransition(
              opacity: blink,
              child: Container(width: 9, height: 18, color: accent),
            ),
          ],
        ],
      ),
    );
  }
}

class _TerminalEntry {
  final String command;
  final List<String> output;

  const _TerminalEntry(this.command, this.output);
}

class _TerminalCommand {
  final String command;
  final List<String> output;

  const _TerminalCommand(this.command, this.output);
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
