import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class PlacesSearchBar extends StatelessWidget {
  const PlacesSearchBar({
    super.key,
    this.readOnly = false,
    this.controller,
    this.onChanged,
    this.onTap,
    this.onFilterTap,
    this.onClear,
    this.showClear = false,
  });

  final bool readOnly;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onFilterTap;
  final VoidCallback? onClear;
  final bool showClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              readOnly: readOnly,
              controller: controller,
              onChanged: onChanged,
              onTap: onTap,
              decoration: InputDecoration(
                hintText: 'Поиск',
                prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
                suffixIcon: showClear
                    ? IconButton(
                        onPressed: onClear,
                        icon: const CircleAvatar(
                          radius: 11,
                          backgroundColor: AppColors.textBody,
                          child: Icon(Icons.close, size: 14, color: Colors.white),
                        ),
                      )
                    : null,
              ),
            ),
          ),
          if (onFilterTap != null) ...[
            const SizedBox(width: 8),
            IconButton(
              onPressed: onFilterTap,
              tooltip: 'Категории',
              icon: Icon(
                Icons.tune,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
