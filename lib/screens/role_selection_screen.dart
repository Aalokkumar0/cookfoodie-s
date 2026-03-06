import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../state/store_provider.dart';
import '../data/sample_data.dart';
import 'home_screen.dart';
import 'creator/creator_dashboard_screen.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen>
    with TickerProviderStateMixin {
  late AnimationController _entranceCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut));
    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    super.dispose();
  }

  void _goUser() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (ctx, a, b) => const HomeScreen(),
        transitionsBuilder: (ctx, a, b, child) =>
            FadeTransition(opacity: a, child: child),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _goCreator(int chefIndex) {
    final store = StoreProvider.read(context);
    store.setCurrentCreator(popularChefs[chefIndex]);
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (ctx, a, b) => const CreatorDashboardScreen(),
        transitionsBuilder: (ctx, a, b, child) =>
            FadeTransition(opacity: a, child: child),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 800;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0A08),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background food image
          Opacity(
            opacity: 0.18,
            child: Image.network(
              'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600&fit=crop',
              fit: BoxFit.cover,
            ),
          ),

          // Gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xAA0F0A08), Color(0xEE0F0A08)],
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isWide ? 80 : 24,
                      vertical: 40,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 32),

                        // Logo
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                gradient: AppColors.accentGradient,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(14),
                                ),
                              ),
                              child: const Icon(
                                Icons.restaurant_menu,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Text(
                              'cookfoodie',
                              style: GoogleFonts.nunito(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1.0,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Tagline
                        Text(
                          'Discover. Cook. Share.',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white60,
                            fontSize: 16,
                            letterSpacing: 1.5,
                          ),
                        ),

                        const SizedBox(height: 64),

                        // "How do you use Cookfoodie?"
                        Text(
                          'How do you use Cookfoodie?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            color: Colors.white,
                            fontSize: isWide ? 36 : 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Choose your experience to get started',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white54,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 52),

                        // Role cards
                        isWide
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _RoleCard(
                                    emoji: '🍳',
                                    title: 'Home Cook',
                                    subtitle:
                                        'Discover recipes, save favourites and find inspiration for your next meal.',
                                    tags: const [
                                      'Browse Recipes',
                                      'Save Favourites',
                                      'Search & Filter',
                                    ],
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFF1E293B),
                                        Color(0xFF0F172A),
                                      ],
                                    ),
                                    accentColor: const Color(0xFF38BDF8),
                                    onTap: _goUser,
                                  ),
                                  const SizedBox(width: 24),
                                  _RoleCard(
                                    emoji: '👨‍🍳',
                                    title: 'Creator',
                                    subtitle:
                                        'Share your recipes with the world. Build your following and track your impact.',
                                    tags: const [
                                      'Publish Recipes',
                                      'Manage Content',
                                      'Creator Analytics',
                                    ],
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFF2C1810),
                                        Color(0xFF1A0F08),
                                      ],
                                    ),
                                    accentColor: AppColors.accent,
                                    onTap: () => _goCreator(0),
                                    isPrimary: true,
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  _RoleCard(
                                    emoji: '🍳',
                                    title: 'Home Cook',
                                    subtitle:
                                        'Discover recipes, save favourites and find meal inspiration.',
                                    tags: const [
                                      'Browse Recipes',
                                      'Save Favourites',
                                      'Search & Filter',
                                    ],
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF1E293B),
                                        Color(0xFF0F172A),
                                      ],
                                    ),
                                    accentColor: const Color(0xFF38BDF8),
                                    onTap: _goUser,
                                  ),
                                  const SizedBox(height: 20),
                                  _RoleCard(
                                    emoji: '👨‍🍳',
                                    title: 'Creator',
                                    subtitle:
                                        'Share your recipes with the world and track your impact.',
                                    tags: const [
                                      'Publish Recipes',
                                      'Manage Content',
                                      'Analytics',
                                    ],
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF2C1810),
                                        Color(0xFF1A0F08),
                                      ],
                                    ),
                                    accentColor: AppColors.accent,
                                    onTap: () => _goCreator(0),
                                    isPrimary: true,
                                  ),
                                ],
                              ),

                        const SizedBox(height: 60),

                        // Bottom text
                        Text(
                          'You can switch modes anytime',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white30,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Role Card ────────────────────────────────────────────────────────────────

class _RoleCard extends StatefulWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final List<String> tags;
  final LinearGradient gradient;
  final Color accentColor;
  final VoidCallback onTap;
  final bool isPrimary;

  const _RoleCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.tags,
    required this.gradient,
    required this.accentColor,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: isWide ? 340 : double.infinity,
          padding: const EdgeInsets.all(32),
          transform: Matrix4.translationValues(0, _hovered ? -8 : 0, 0),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _hovered
                  ? widget.accentColor.withValues(alpha: 0.6)
                  : Colors.white.withValues(alpha: 0.08),
              width: 1.5,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: widget.accentColor.withValues(alpha: 0.25),
                      blurRadius: 32,
                      offset: const Offset(0, 16),
                    ),
                  ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Emoji badge
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: widget.accentColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: widget.accentColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Center(
                  child: Text(
                    widget.emoji,
                    style: const TextStyle(fontSize: 30),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Title
              Text(
                widget.title,
                style: GoogleFonts.nunito(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),

              // Subtitle
              Text(
                widget.subtitle,
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white60,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),

              // Tags
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: widget.accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        color: widget.accentColor.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.nunito(
                        color: widget.accentColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),

              // CTA button
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: _hovered
                      ? widget.accentColor
                      : widget.accentColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: widget.accentColor.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Continue as ${widget.title}',
                      style: GoogleFonts.nunito(
                        color: _hovered ? Colors.white : widget.accentColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: _hovered ? Colors.white : widget.accentColor,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
