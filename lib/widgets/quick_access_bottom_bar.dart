import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class QuickAccessDestination {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const QuickAccessDestination({
    required this.label,
    required this.icon,
    required this.onTap,
  });
}

class QuickAccessBottomBar extends StatelessWidget {
  final List<QuickAccessDestination> destinations;

  const QuickAccessBottomBar({
    super.key,
    required this.destinations,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: destinations.map((destination) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: destination.onTap,
                    borderRadius: BorderRadius.circular(14),
                    child: SizedBox(
                      width: 78,
                      height: 60,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(destination.icon,
                              color: AppTheme.maroon, size: 22),
                          const SizedBox(height: 4),
                          Text(
                            destination.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.maroon,
                              fontSize: 10,
                              letterSpacing: 0.1,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
