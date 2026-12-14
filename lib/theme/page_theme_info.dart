import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class PageThemeInfo extends StatelessWidget {
  const PageThemeInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final colorSchemeItems = <_ColorItem>[
      // Primary
      _ColorItem('primary', cs.primary, onColor: cs.onPrimary),
      _ColorItem('onPrimary', cs.onPrimary, onColor: cs.primary),
      _ColorItem(
        'primaryContainer',
        cs.primaryContainer,
        onColor: cs.onPrimaryContainer,
      ),
      _ColorItem(
        'onPrimaryContainer',
        cs.onPrimaryContainer,
        onColor: cs.primaryContainer,
      ),
      _ColorItem('primaryFixed', cs.primaryFixed, onColor: cs.onPrimaryFixed),
      _ColorItem(
        'primaryFixedDim',
        cs.primaryFixedDim,
        onColor: cs.onPrimaryFixed,
      ),
      _ColorItem('onPrimaryFixed', cs.onPrimaryFixed, onColor: cs.primaryFixed),
      _ColorItem(
        'onPrimaryFixedVariant',
        cs.onPrimaryFixedVariant,
        onColor: cs.primaryFixed,
      ),

      // Secondary
      _ColorItem('secondary', cs.secondary, onColor: cs.onSecondary),
      _ColorItem('onSecondary', cs.onSecondary, onColor: cs.secondary),
      _ColorItem(
        'secondaryContainer',
        cs.secondaryContainer,
        onColor: cs.onSecondaryContainer,
      ),
      _ColorItem(
        'onSecondaryContainer',
        cs.onSecondaryContainer,
        onColor: cs.secondaryContainer,
      ),
      _ColorItem(
        'secondaryFixed',
        cs.secondaryFixed,
        onColor: cs.onSecondaryFixed,
      ),
      _ColorItem(
        'secondaryFixedDim',
        cs.secondaryFixedDim,
        onColor: cs.onSecondaryFixed,
      ),
      _ColorItem(
        'onSecondaryFixed',
        cs.onSecondaryFixed,
        onColor: cs.secondaryFixed,
      ),
      _ColorItem(
        'onSecondaryFixedVariant',
        cs.onSecondaryFixedVariant,
        onColor: cs.secondaryFixed,
      ),

      // Tertiary
      _ColorItem('tertiary', cs.tertiary, onColor: cs.onTertiary),
      _ColorItem('onTertiary', cs.onTertiary, onColor: cs.tertiary),
      _ColorItem(
        'tertiaryContainer',
        cs.tertiaryContainer,
        onColor: cs.onTertiaryContainer,
      ),
      _ColorItem(
        'onTertiaryContainer',
        cs.onTertiaryContainer,
        onColor: cs.tertiaryContainer,
      ),
      _ColorItem(
        'tertiaryFixed',
        cs.tertiaryFixed,
        onColor: cs.onTertiaryFixed,
      ),
      _ColorItem(
        'tertiaryFixedDim',
        cs.tertiaryFixedDim,
        onColor: cs.onTertiaryFixed,
      ),
      _ColorItem(
        'onTertiaryFixed',
        cs.onTertiaryFixed,
        onColor: cs.tertiaryFixed,
      ),
      _ColorItem(
        'onTertiaryFixedVariant',
        cs.onTertiaryFixedVariant,
        onColor: cs.tertiaryFixed,
      ),

      // Error
      _ColorItem('error', cs.error, onColor: cs.onError),
      _ColorItem('onError', cs.onError, onColor: cs.error),
      _ColorItem(
        'errorContainer',
        cs.errorContainer,
        onColor: cs.onErrorContainer,
      ),
      _ColorItem(
        'onErrorContainer',
        cs.onErrorContainer,
        onColor: cs.errorContainer,
      ),

      // Surface & Containers (Material 3)
      _ColorItem('surface', cs.surface, onColor: cs.onSurface),
      _ColorItem('onSurface', cs.onSurface, onColor: cs.surface),
      _ColorItem('surfaceDim', cs.surfaceDim, onColor: cs.onSurface),
      _ColorItem('surfaceBright', cs.surfaceBright, onColor: cs.onSurface),
      _ColorItem(
        'surfaceContainerLowest',
        cs.surfaceContainerLowest,
        onColor: cs.onSurface,
      ),
      _ColorItem(
        'surfaceContainerLow',
        cs.surfaceContainerLow,
        onColor: cs.onSurface,
      ),
      _ColorItem(
        'surfaceContainer',
        cs.surfaceContainer,
        onColor: cs.onSurface,
      ),
      _ColorItem(
        'surfaceContainerHigh',
        cs.surfaceContainerHigh,
        onColor: cs.onSurface,
      ),
      _ColorItem(
        'surfaceContainerHighest',
        cs.surfaceContainerHighest,
        onColor: cs.onSurface,
      ),
      _ColorItem('onSurfaceVariant', cs.onSurfaceVariant, onColor: cs.surface),

      // Inverse & Outline
      _ColorItem(
        'inverseSurface',
        cs.inverseSurface,
        onColor: cs.onInverseSurface,
      ),
      _ColorItem(
        'onInverseSurface',
        cs.onInverseSurface,
        onColor: cs.inverseSurface,
      ),
      _ColorItem('inversePrimary', cs.inversePrimary, onColor: cs.primary),
      _ColorItem('outline', cs.outline),
      _ColorItem('outlineVariant', cs.outlineVariant),
      _ColorItem('shadow', cs.shadow),
      _ColorItem('scrim', cs.scrim),
      _ColorItem('surfaceTint', cs.surfaceTint),
    ];

    final themeDataItems = <_ColorItem>[
      _ColorItem('scaffoldBackgroundColor', theme.scaffoldBackgroundColor),
      _ColorItem('canvasColor', theme.canvasColor),
      _ColorItem('cardColor', theme.cardColor),
      _ColorItem('dividerColor', theme.dividerColor),
      _ColorItem('disabledColor', theme.disabledColor),
      _ColorItem('focusColor', theme.focusColor),
      _ColorItem('hoverColor', theme.hoverColor),
      _ColorItem('highlightColor', theme.highlightColor),
      _ColorItem('splashColor', theme.splashColor),
      _ColorItem('hintColor', theme.hintColor),
      _ColorItem('shadowColor', theme.shadowColor),
      _ColorItem('primaryColor', theme.primaryColor),
      _ColorItem('primaryColorLight', theme.primaryColorLight),
      _ColorItem('primaryColorDark', theme.primaryColorDark),
      _ColorItem('secondaryHeaderColor', theme.secondaryHeaderColor),
      _ColorItem('unselectedWidgetColor', theme.unselectedWidgetColor),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Theme Colors (${theme.brightness.name.toUpperCase()})'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader(title: 'ColorScheme (${colorSchemeItems.length})'),
          const SizedBox(height: 8),
          ...colorSchemeItems.map((item) => _ColorTile(item: item)),
          const SizedBox(height: 24),
          _SectionHeader(
            title: 'ThemeData Direct Colors (${themeDataItems.length})',
          ),
          const SizedBox(height: 8),
          ...themeDataItems.map((item) => _ColorTile(item: item)),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

class _ColorTile extends StatelessWidget {
  final _ColorItem item;
  const _ColorTile({required this.item});

  String _toHex(Color color) {
    final argb = color
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .toUpperCase();
    return '#$argb';
  }

  @override
  Widget build(BuildContext context) {
    final effectiveTextColor =
        item.onColor ??
        (ThemeData.estimateBrightnessForColor(item.color) == Brightness.dark
            ? Colors.white
            : Colors.black);
    final hex = _toHex(item.color);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: item.color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Clipboard.setData(ClipboardData(text: hex));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Copied ${item.name}: $hex'),
              duration: const Duration(seconds: 1),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: TextStyle(
                    color: effectiveTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
              Text(
                hex,
                style: TextStyle(
                  color: effectiveTextColor.withValues(alpha: 0.85),
                  fontFamily: 'monospace',
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ColorItem {
  final String name;
  final Color color;
  final Color? onColor;

  const _ColorItem(this.name, this.color, {this.onColor});
}
