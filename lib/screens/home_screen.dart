import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/sample_data.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';
import '../widgets/nav_bar.dart';
import '../widgets/hero_banner.dart';
import '../widgets/category_chip.dart';
import '../widgets/recipe_card.dart';
import '../widgets/trending_section.dart';
import '../widgets/chef_card.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _currentTab = 'Explore';
  String _selectedCategoryId = 'all';
  final ScrollController _scrollController = ScrollController();
  bool _navElevated = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final elevated = _scrollController.offset > 20;
      if (elevated != _navElevated) {
        setState(() => _navElevated = elevated);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<Recipe> get _filteredRecipes => getByCategory(_selectedCategoryId);

  void _navigateToDetail(Recipe recipe) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            RecipeDetailScreen(recipe: recipe),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 1200;
    final isMedium = screenWidth > 700;
    final horizontalPad = isWide
        ? 64.0
        : isMedium
        ? 32.0
        : 16.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Sticky nav
          NavBar(
            currentTab: _currentTab,
            onTabChanged: (tab) => setState(() => _currentTab = tab),
          ),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero
                  HeroBanner(
                    recipe: featuredRecipes.first,
                    onCookNow: () => _navigateToDetail(featuredRecipes.first),
                  ),

                  const SizedBox(height: 40),

                  // Category chips
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: CategoryChipRow(
                      categories: allCategories,
                      selectedCategoryId: _selectedCategoryId,
                      onCategorySelected: (id) =>
                          setState(() => _selectedCategoryId = id),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Featured recipes grid
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: _SectionTitle(
                      title: 'Featured Recipes 🍽️',
                      subtitle: 'Handpicked by our culinary experts',
                      actionLabel: 'See All',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: _RecipeGrid(
                      recipes: _filteredRecipes,
                      columns: isWide
                          ? 3
                          : isMedium
                          ? 2
                          : 1,
                      onRecipeTap: _navigateToDetail,
                    ),
                  ),

                  const SizedBox(height: 52),

                  // Trending section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: TrendingSection(
                      recipes: trendingRecipes,
                      onRecipeTap: _navigateToDetail,
                    ),
                  ),

                  const SizedBox(height: 52),

                  // Popular Creators
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: _SectionTitle(
                      title: 'Popular Creators 👨‍🍳',
                      subtitle: 'Follow your favourite food artists',
                      actionLabel: 'View All',
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 260,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                      itemCount: popularChefs.length,
                      separatorBuilder: (ctx, idx) => const SizedBox(width: 14),
                      itemBuilder: (context, index) =>
                          ChefCard(chef: popularChefs[index]),
                    ),
                  ),

                  const SizedBox(height: 52),

                  // For You section
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: _SectionTitle(
                      title: 'For You ✨',
                      subtitle: 'Personalized picks based on your taste',
                      actionLabel: 'Refresh',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                    child: _RecipeGrid(
                      recipes: allRecipes.reversed.take(6).toList(),
                      columns: isWide
                          ? 3
                          : isMedium
                          ? 2
                          : 1,
                      onRecipeTap: _navigateToDetail,
                    ),
                  ),

                  const SizedBox(height: 52),

                  // Newsletter CTA
                  _NewsletterBanner(horizontalPad: horizontalPad),

                  const SizedBox(height: 60),

                  // Footer
                  _Footer(horizontalPad: horizontalPad),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Recipe Grid ─────────────────────────────────────────────────────────────

class _RecipeGrid extends StatelessWidget {
  final List<Recipe> recipes;
  final int columns;
  final ValueChanged<Recipe>? onRecipeTap;

  const _RecipeGrid({
    required this.recipes,
    required this.columns,
    this.onRecipeTap,
  });

  @override
  Widget build(BuildContext context) {
    if (recipes.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🍽️', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 12),
              Text(
                'No recipes in this category yet!',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - (columns - 1) * 16) / columns;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: recipes.map((recipe) {
            return SizedBox(
              width: itemWidth,
              child: RecipeCard(
                recipe: recipe,
                onTap: () => onRecipeTap?.call(recipe),
                isLarge: columns == 1,
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

// ─── Section Title ────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionLabel;

  const _SectionTitle({required this.title, this.subtitle, this.actionLabel});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ],
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: () {},
            child: Text(
              actionLabel!,
              style: GoogleFonts.nunito(
                color: AppColors.accent,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
      ],
    );
  }
}

// ─── Newsletter CTA ──────────────────────────────────────────────────────────

class _NewsletterBanner extends StatelessWidget {
  final double horizontalPad;
  const _NewsletterBanner({required this.horizontalPad});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 700;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalPad),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 56 : 28,
        vertical: isWide ? 52 : 36,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6B35), Color(0xFFE8441A), Color(0xFFD03010)],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: isWide
          ? Row(
              children: [
                Expanded(child: _NewsletterText()),
                const SizedBox(width: 40),
                _NewsletterInput(),
              ],
            )
          : Column(
              children: [
                _NewsletterText(),
                const SizedBox(height: 24),
                _NewsletterInput(),
              ],
            ),
    );
  }
}

class _NewsletterText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '🍳 Get Weekly Recipe Inspiration',
          style: GoogleFonts.nunito(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Join 500,000+ food lovers. No spam, just delicious recipes in your inbox every week.',
          style: GoogleFonts.plusJakartaSans(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _NewsletterInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontSize: 14,
              ),
              decoration: InputDecoration(
                hintText: 'your@email.com',
                hintStyle: GoogleFonts.plusJakartaSans(
                  color: Colors.white54,
                  fontSize: 14,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.accent,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            ),
            child: Text(
              'Subscribe',
              style: GoogleFonts.nunito(
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Footer ───────────────────────────────────────────────────────────────────

class _Footer extends StatelessWidget {
  final double horizontalPad;
  const _Footer({required this.horizontalPad});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: horizontalPad, vertical: 32),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'cookfoodie',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '© 2025 Cookfoodie. All rights reserved.',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            'Made with ❤️ and Flutter',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
