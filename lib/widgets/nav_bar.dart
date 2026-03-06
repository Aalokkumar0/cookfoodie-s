import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class NavBar extends StatefulWidget {
  final String currentTab;
  final ValueChanged<String> onTabChanged;
  final VoidCallback? onSearchTap;

  const NavBar({
    super.key,
    required this.currentTab,
    required this.onTabChanged,
    this.onSearchTap,
  });

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _mobileMenuOpen = false;

  final List<_NavItem> _navItems = const [
    _NavItem(label: 'Explore', icon: Icons.explore_outlined),
    _NavItem(label: 'Recipes', icon: Icons.menu_book_outlined),
    _NavItem(label: 'Categories', icon: Icons.category_outlined),
    _NavItem(label: 'Communities', icon: Icons.people_outline),
    _NavItem(label: 'Creators', icon: Icons.star_border_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 900;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.cardBorder.withValues(alpha: 0.8),
            blurRadius: 0,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 32 : 16,
            vertical: 0,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 66,
                child: Row(
                  children: [
                    // Logo
                    _Logo(),
                    const SizedBox(width: 32),

                    // Nav items (desktop)
                    if (isWide) ...[
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: _navItems.map((item) {
                            final isActive = widget.currentTab == item.label;
                            return _NavTabItem(
                              label: item.label,
                              isActive: isActive,
                              onTap: () => widget.onTabChanged(item.label),
                            );
                          }).toList(),
                        ),
                      ),
                    ] else ...[
                      const Spacer(),
                    ],

                    // Right actions
                    _SearchButton(onTap: widget.onSearchTap),
                    const SizedBox(width: 12),
                    _SavedButton(),
                    const SizedBox(width: 12),
                    _AvatarButton(),

                    // Hamburger (mobile)
                    if (!isWide) ...[
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(
                          _mobileMenuOpen ? Icons.close : Icons.menu_rounded,
                          color: AppColors.textPrimary,
                        ),
                        onPressed: () =>
                            setState(() => _mobileMenuOpen = !_mobileMenuOpen),
                      ),
                    ],
                  ],
                ),
              ),

              // Mobile dropdown
              if (!isWide && _mobileMenuOpen)
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      children: _navItems.map((item) {
                        final isActive = widget.currentTab == item.label;
                        return ListTile(
                          leading: Icon(
                            item.icon,
                            color: isActive
                                ? AppColors.accent
                                : AppColors.textSecondary,
                            size: 20,
                          ),
                          title: Text(
                            item.label,
                            style: GoogleFonts.nunito(
                              fontWeight: isActive
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isActive
                                  ? AppColors.accent
                                  : AppColors.textPrimary,
                              fontSize: 15,
                            ),
                          ),
                          onTap: () {
                            widget.onTabChanged(item.label);
                            setState(() => _mobileMenuOpen = false);
                          },
                        );
                      }).toList(),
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

class _NavItem {
  final String label;
  final IconData icon;
  const _NavItem({required this.label, required this.icon});
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            gradient: AppColors.accentGradient,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: const Icon(
            Icons.restaurant_menu,
            color: Colors.white,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'cookfoodie',
          style: GoogleFonts.nunito(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _NavTabItem extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavTabItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavTabItem> createState() => _NavTabItemState();
}

class _NavTabItemState extends State<_NavTabItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.accent.withValues(alpha: 0.1)
                : _hovered
                ? AppColors.tagBg
                : Colors.transparent,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w600,
              color: widget.isActive
                  ? AppColors.accent
                  : _hovered
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchButton extends StatefulWidget {
  final VoidCallback? onTap;
  const _SearchButton({this.onTap});

  @override
  State<_SearchButton> createState() => _SearchButtonState();
}

class _SearchButtonState extends State<_SearchButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.tagBg : Colors.transparent,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Icon(
            Icons.search_rounded,
            size: 22,
            color: _hovered ? AppColors.accent : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _SavedButton extends StatefulWidget {
  @override
  State<_SavedButton> createState() => _SavedButtonState();
}

class _SavedButtonState extends State<_SavedButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.tagBg : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Icon(
          Icons.bookmark_border_rounded,
          size: 22,
          color: _hovered ? AppColors.accent : AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _AvatarButton extends StatefulWidget {
  @override
  State<_AvatarButton> createState() => _AvatarButtonState();
}

class _AvatarButtonState extends State<_AvatarButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: _hovered ? AppColors.accent : Colors.transparent,
            width: 2,
          ),
        ),
        child: CircleAvatar(
          radius: 17,
          backgroundImage: const NetworkImage(
            'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=80&h=80&fit=crop&crop=face',
          ),
        ),
      ),
    );
  }
}
