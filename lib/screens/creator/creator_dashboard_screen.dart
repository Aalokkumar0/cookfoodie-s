import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/recipe.dart';
import '../../theme/app_theme.dart';
import '../../state/store_provider.dart';
import '../role_selection_screen.dart';
import 'add_recipe_screen.dart';

class CreatorDashboardScreen extends StatefulWidget {
  const CreatorDashboardScreen({super.key});

  @override
  State<CreatorDashboardScreen> createState() => _CreatorDashboardScreenState();
}

class _CreatorDashboardScreenState extends State<CreatorDashboardScreen> {
  int _selectedTab = 0; // 0=MyRecipes, 1=Analytics

  @override
  Widget build(BuildContext context) {
    final store = StoreProvider.of(context);
    final creator = store.currentCreator;
    if (creator == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final myRecipes = store.myRecipes(creator.id);
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 900;
    final hPad = isWide ? 48.0 : 20.0;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Column(
        children: [
          // Top bar
          _CreatorTopBar(creator: creator),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),

                  // Welcome
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome back, ${creator.name.split(' ')[0]}! 👋',
                                style: GoogleFonts.nunito(
                                  color: Colors.white,
                                  fontSize: isWide ? 32 : 24,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${creator.specialty} · ${myRecipes.length} recipes published',
                                style: GoogleFonts.plusJakartaSans(
                                  color: Colors.white54,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _AddRecipeButton(onTap: () => _openAddRecipe(context)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Stats
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: _StatsRow(creator: creator),
                  ),

                  const SizedBox(height: 36),

                  // Tabs
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    child: _TabRow(
                      selected: _selectedTab,
                      onChanged: (i) => setState(() => _selectedTab = i),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Content
                  if (_selectedTab == 0) ...[
                    if (myRecipes.isEmpty)
                      _EmptyRecipes(onAdd: () => _openAddRecipe(context))
                    else
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: _RecipesGrid(
                          recipes: myRecipes,
                          isWide: isWide,
                          onDelete: (id) => store.deleteRecipe(id),
                          onEdit: (recipe) =>
                              _openAddRecipe(context, existing: recipe),
                        ),
                      ),
                  ] else ...[
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad),
                      child: _AnalyticsTab(
                        creator: creator,
                        myRecipes: myRecipes,
                      ),
                    ),
                  ],

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openAddRecipe(BuildContext context, {Recipe? existing}) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (ctx, a, b) => AddRecipeScreen(existingRecipe: existing),
        transitionsBuilder: (ctx, a, b, child) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: a, curve: Curves.easeOut)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }
}

// ─── Top Bar ─────────────────────────────────────────────────────────────────

class _CreatorTopBar extends StatelessWidget {
  final Chef creator;
  const _CreatorTopBar({required this.creator});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
      decoration: const BoxDecoration(
        color: Color(0xFF141414),
        border: Border(bottom: BorderSide(color: Color(0xFF2A2A2A))),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              // Logo
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'cookfoodie',
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                        color: AppColors.accent.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Text(
                      'Creator Studio',
                      style: GoogleFonts.nunito(
                        color: AppColors.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),

              // Switch to user side
              _TopBarBtn(
                label: 'User View',
                icon: Icons.open_in_new_rounded,
                onTap: () => Navigator.of(context).pushReplacement(
                  PageRouteBuilder(
                    pageBuilder: (ctx, a, b) => const RoleSelectionScreen(),
                    transitionsBuilder: (ctx, a, b, child) =>
                        FadeTransition(opacity: a, child: child),
                    transitionDuration: const Duration(milliseconds: 300),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Avatar
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(creator.avatarUrl),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBarBtn extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _TopBarBtn({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_TopBarBtn> createState() => _TopBarBtnState();
}

class _TopBarBtnState extends State<_TopBarBtn> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _h ? const Color(0xFF2A2A2A) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF333333)),
          ),
          child: Row(
            children: [
              Icon(widget.icon, color: Colors.white60, size: 15),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: GoogleFonts.nunito(
                  color: Colors.white60,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Add Recipe Button ────────────────────────────────────────────────────────

class _AddRecipeButton extends StatefulWidget {
  final VoidCallback onTap;
  const _AddRecipeButton({required this.onTap});

  @override
  State<_AddRecipeButton> createState() => _AddRecipeButtonState();
}

class _AddRecipeButtonState extends State<_AddRecipeButton> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          decoration: BoxDecoration(
            color: _h ? AppColors.accentDark : AppColors.accent,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: 0.35),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add_rounded, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                'New Recipe',
                style: GoogleFonts.nunito(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Stats Row ────────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  final Chef creator;
  const _StatsRow({required this.creator});

  @override
  Widget build(BuildContext context) {
    final store = StoreProvider.of(context);
    final myRecipes = store.myRecipes(creator.id);
    final totalViews = store.totalViewsForChef(creator.id);
    final totalSaves = store.totalSavesForChef(creator.id);

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _StatCard(
          icon: Icons.menu_book_outlined,
          label: 'Recipes',
          value: myRecipes.length.toString(),
          color: const Color(0xFF38BDF8),
          bg: const Color(0xFF0C2233),
        ),
        _StatCard(
          icon: Icons.visibility_outlined,
          label: 'Total Views',
          value: _fmt(totalViews),
          color: const Color(0xFFA78BFA),
          bg: const Color(0xFF1A1230),
        ),
        _StatCard(
          icon: Icons.bookmark_border_rounded,
          label: 'Total Saves',
          value: _fmt(totalSaves),
          color: const Color(0xFF34D399),
          bg: const Color(0xFF0A2318),
        ),
        _StatCard(
          icon: Icons.people_outline,
          label: 'Followers',
          value: _fmt(creator.followers),
          color: AppColors.accent,
          bg: const Color(0xFF2A1008),
        ),
      ],
    );
  }

  static String _fmt(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color bg;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: GoogleFonts.nunito(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Tab Row ─────────────────────────────────────────────────────────────────

class _TabRow extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;
  const _TabRow({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Tab(
          label: 'My Recipes',
          icon: Icons.grid_view_rounded,
          isSelected: selected == 0,
          onTap: () => onChanged(0),
        ),
        const SizedBox(width: 4),
        _Tab(
          label: 'Analytics',
          icon: Icons.bar_chart_rounded,
          isSelected: selected == 1,
          onTap: () => onChanged(1),
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _Tab({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accent.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.accent.withValues(alpha: 0.4)
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.accent : Colors.white38,
              size: 16,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.nunito(
                color: isSelected ? AppColors.accent : Colors.white38,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Recipes Grid ─────────────────────────────────────────────────────────────

class _RecipesGrid extends StatelessWidget {
  final List<Recipe> recipes;
  final bool isWide;
  final ValueChanged<String> onDelete;
  final ValueChanged<Recipe> onEdit;

  const _RecipesGrid({
    required this.recipes,
    required this.isWide,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final cols = isWide ? 3 : 2;
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final w = (constraints.maxWidth - (cols - 1) * 16) / cols;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: recipes.map((r) {
            return SizedBox(
              width: w,
              child: _CreatorRecipeCard(
                recipe: r,
                onDelete: () => _confirmDelete(context, r, onDelete),
                onEdit: () => onEdit(r),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  static void _confirmDelete(
    BuildContext ctx,
    Recipe r,
    ValueChanged<String> onDelete,
  ) {
    showDialog(
      context: ctx,
      builder: (ctx2) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Delete recipe?',
          style: GoogleFonts.nunito(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'This will permanently remove "${r.title}" from the platform.',
          style: GoogleFonts.plusJakartaSans(
            color: Colors.white60,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx2),
            child: Text(
              'Cancel',
              style: GoogleFonts.nunito(color: Colors.white54),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx2);
              onDelete(r.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Delete',
              style: GoogleFonts.nunito(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CreatorRecipeCard extends StatefulWidget {
  final Recipe recipe;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const _CreatorRecipeCard({
    required this.recipe,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<_CreatorRecipeCard> createState() => _CreatorRecipeCardState();
}

class _CreatorRecipeCardState extends State<_CreatorRecipeCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hovered
                ? AppColors.accent.withValues(alpha: 0.4)
                : const Color(0xFF2A2A2A),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  widget.recipe.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, st) => Container(
                    color: const Color(0xFF2A1A10),
                    child: const Icon(
                      Icons.restaurant,
                      color: Colors.white24,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category + rating row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          widget.recipe.categoryName,
                          style: GoogleFonts.nunito(
                            color: AppColors.accent,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.star,
                        size: 14,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        widget.recipe.rating.toString(),
                        style: GoogleFonts.nunito(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Title
                  Text(
                    widget.recipe.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Actions
                  Row(
                    children: [
                      Text(
                        '${widget.recipe.cookTimeDisplay} · ${widget.recipe.difficulty}',
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white38,
                          fontSize: 11,
                        ),
                      ),
                      const Spacer(),
                      _IconBtn(
                        icon: Icons.edit_outlined,
                        color: const Color(0xFF60A5FA),
                        onTap: widget.onEdit,
                      ),
                      const SizedBox(width: 8),
                      _IconBtn(
                        icon: Icons.delete_outline,
                        color: Colors.red[300]!,
                        onTap: widget.onDelete,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatefulWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _IconBtn({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<_IconBtn> createState() => _IconBtnState();
}

class _IconBtnState extends State<_IconBtn> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: _h
                ? widget.color.withValues(alpha: 0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(widget.icon, color: widget.color, size: 16),
        ),
      ),
    );
  }
}

// ─── Empty State ─────────────────────────────────────────────────────────────

class _EmptyRecipes extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyRecipes({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      child: Center(
        child: Column(
          children: [
            const Text('🍳', style: TextStyle(fontSize: 64)),
            const SizedBox(height: 20),
            Text(
              'No recipes yet',
              style: GoogleFonts.nunito(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start sharing your culinary creations with the world.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white38,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: onAdd,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.add_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Add Your First Recipe',
                      style: GoogleFonts.nunito(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Analytics Tab ────────────────────────────────────────────────────────────

class _AnalyticsTab extends StatelessWidget {
  final Chef creator;
  final List<Recipe> myRecipes;
  const _AnalyticsTab({required this.creator, required this.myRecipes});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recipe Performance',
          style: GoogleFonts.nunito(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        ...myRecipes.map((r) => _RecipeAnalyticsRow(recipe: r)),
      ],
    );
  }
}

class _RecipeAnalyticsRow extends StatelessWidget {
  final Recipe recipe;
  const _RecipeAnalyticsRow({required this.recipe});

  @override
  Widget build(BuildContext context) {
    final views = recipe.reviewCount * 12;
    final saves = recipe.reviewCount ~/ 3;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Row(
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              recipe.imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (ctx, e, s) => Container(
                width: 60,
                height: 60,
                color: const Color(0xFF2A1A10),
                child: const Icon(
                  Icons.restaurant,
                  color: Colors.white24,
                  size: 24,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.nunito(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  recipe.categoryName,
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white38,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          _AnalyticsPill(
            icon: Icons.visibility_outlined,
            value: _fmt(views),
            color: const Color(0xFFA78BFA),
          ),
          const SizedBox(width: 10),
          _AnalyticsPill(
            icon: Icons.bookmark_border_rounded,
            value: _fmt(saves),
            color: const Color(0xFF34D399),
          ),
          const SizedBox(width: 10),
          _AnalyticsPill(
            icon: Icons.star_rounded,
            value: recipe.rating.toString(),
            color: AppColors.star,
          ),
        ],
      ),
    );
  }

  static String _fmt(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}

class _AnalyticsPill extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;
  const _AnalyticsPill({
    required this.icon,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 13),
          const SizedBox(width: 4),
          Text(
            value,
            style: GoogleFonts.nunito(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
