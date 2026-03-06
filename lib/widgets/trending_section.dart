import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';

class TrendingSection extends StatelessWidget {
  final List<Recipe> recipes;
  final ValueChanged<Recipe>? onRecipeTap;

  const TrendingSection({super.key, required this.recipes, this.onRecipeTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: 'Trending Today 🔥',
          subtitle: 'What everyone is cooking right now',
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 170,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 0),
            itemCount: recipes.length,
            separatorBuilder: (context2, index2) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              return TrendingCard(
                recipe: recipes[index],
                rank: index + 1,
                onTap: () => onRecipeTap?.call(recipes[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class TrendingCard extends StatefulWidget {
  final Recipe recipe;
  final int rank;
  final VoidCallback? onTap;

  const TrendingCard({
    super.key,
    required this.recipe,
    required this.rank,
    this.onTap,
  });

  @override
  State<TrendingCard> createState() => _TrendingCardState();
}

class _TrendingCardState extends State<TrendingCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 290,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _hovered ? AppColors.deepShadow : AppColors.shadowColor,
                blurRadius: _hovered ? 20 : 8,
                offset: Offset(0, _hovered ? 8 : 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Image
                CachedNetworkImage(
                  imageUrl: widget.recipe.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Container(color: AppColors.tagBg),
                  errorWidget: (context, url, error) =>
                      Container(color: const Color(0xFF1A0A05)),
                ),

                // Gradient
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x00000000), Color(0xEE000000)],
                      stops: [0.2, 1.0],
                    ),
                  ),
                ),

                // Rank badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      gradient: widget.rank <= 3
                          ? AppColors.accentGradient
                          : const LinearGradient(
                              colors: [Color(0x99000000), Color(0x99000000)],
                            ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '#${widget.rank}',
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),

                // Bottom content
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.recipe.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            color: Colors.white70,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            widget.recipe.cookTimeDisplay,
                            style: GoogleFonts.nunito(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Icon(
                            Icons.star_rounded,
                            color: AppColors.star,
                            size: 12,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            widget.recipe.rating.toString(),
                            style: GoogleFonts.nunito(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${(widget.recipe.reviewCount / 1000).toStringAsFixed(1)}k',
                            style: GoogleFonts.nunito(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SectionHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ],
    );
  }
}
