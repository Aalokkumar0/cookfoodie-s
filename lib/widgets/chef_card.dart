import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';

class ChefCard extends StatefulWidget {
  final Chef chef;
  final VoidCallback? onTap;

  const ChefCard({super.key, required this.chef, this.onTap});

  @override
  State<ChefCard> createState() => _ChefCardState();
}

class _ChefCardState extends State<ChefCard> {
  bool _hovered = false;
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.surface : AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _hovered
                  ? AppColors.accent.withValues(alpha: 0.3)
                  : AppColors.cardBorder,
            ),
            boxShadow: [
              BoxShadow(
                color: _hovered
                    ? AppColors.accent.withValues(alpha: 0.12)
                    : AppColors.shadowColor,
                blurRadius: _hovered ? 20 : 6,
                offset: Offset(0, _hovered ? 8 : 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Avatar
              Stack(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: _hovered
                          ? AppColors.accentGradient
                          : const LinearGradient(
                              colors: [
                                AppColors.cardBorder,
                                AppColors.cardBorder,
                              ],
                            ),
                    ),
                    child: CircleAvatar(
                      radius: 38,
                      backgroundImage: CachedNetworkImageProvider(
                        widget.chef.avatarUrl,
                      ),
                      backgroundColor: AppColors.tagBg,
                    ),
                  ),
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: const Color(0xFF22C55E),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Name
              Text(
                widget.chef.name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.nunito(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 3),

              // Specialty
              Text(
                widget.chef.specialty,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 10),

              // Stats row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _MiniStat(
                    label: _formatCount(widget.chef.followers),
                    icon: Icons.people_outline,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    width: 1,
                    height: 14,
                    color: AppColors.cardBorder,
                  ),
                  _MiniStat(
                    label: '${widget.chef.recipeCount}',
                    icon: Icons.menu_book_outlined,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Follow button
              GestureDetector(
                onTap: () => setState(() => _following = !_following),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: _following ? AppColors.tagBg : AppColors.accent,
                    borderRadius: BorderRadius.circular(50),
                    border: _following
                        ? Border.all(color: AppColors.cardBorder)
                        : null,
                  ),
                  child: Text(
                    _following ? 'Following' : 'Follow',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      color: _following
                          ? AppColors.textSecondary
                          : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(0)}K';
    }
    return count.toString();
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final IconData icon;
  const _MiniStat({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 11, color: AppColors.textMuted),
        const SizedBox(width: 3),
        Text(
          label,
          style: GoogleFonts.nunito(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
