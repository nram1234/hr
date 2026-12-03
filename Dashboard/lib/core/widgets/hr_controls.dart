import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/theme.dart';

ButtonStyle hrControlStyle(BuildContext context) {
  final c = context.hr;
  return OutlinedButton.styleFrom(
    minimumSize: const Size(0, HrSize.webControl),
    padding: const EdgeInsets.symmetric(horizontal: HrSpace.s16),
    side: BorderSide(color: c.border),
    foregroundColor: c.textPrimary,
    backgroundColor: c.bgSurface,
    textStyle: HrType.bodySmall,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HrRadius.webControl)),
  );
}

ButtonStyle hrPrimaryStyle(BuildContext context) => FilledButton.styleFrom(
      minimumSize: const Size(0, HrSize.webControl),
      padding: const EdgeInsets.symmetric(horizontal: HrSpace.s16),
      textStyle: HrType.label,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HrRadius.webControl)),
    );

/// Primary action button (brand filled, 42 high).
class HrPrimaryButton extends StatelessWidget {
  const HrPrimaryButton({super.key, required this.label, this.onPressed, this.icon, this.busy = false});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool busy;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
        style: hrPrimaryStyle(context),
        onPressed: busy ? null : onPressed,
        icon: busy
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : (icon == null ? const SizedBox.shrink() : Icon(icon, size: 18)),
        label: Text(label),
      );
}

/// Secondary outlined control (filters, exports).
class HrControlButton extends StatelessWidget {
  const HrControlButton({super.key, required this.label, this.onPressed, this.icon});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
        style: hrControlStyle(context),
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
      );
}

/// Search field with debounce (300 ms).
class HrSearchField extends StatefulWidget {
  const HrSearchField({super.key, required this.hint, required this.onChanged, this.initial = '', this.width = 260});
  final String hint;
  final ValueChanged<String> onChanged;
  final String initial;
  final double width;

  @override
  State<HrSearchField> createState() => _HrSearchFieldState();
}

class _HrSearchFieldState extends State<HrSearchField> {
  late final _controller = TextEditingController(text: widget.initial);
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return SizedBox(
      width: widget.width,
      height: HrSize.webControl,
      child: TextField(
        controller: _controller,
        style: HrType.bodySmall.copyWith(color: c.textPrimary),
        decoration: InputDecoration(
          hintText: widget.hint,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: HrSpace.s12),
          prefixIcon: Icon(Icons.search, size: 18, color: c.textSecondary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(HrRadius.webControl), borderSide: BorderSide(color: c.border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(HrRadius.webControl), borderSide: BorderSide(color: c.border)),
        ),
        onChanged: (v) {
          _debounce?.cancel();
          _debounce = Timer(const Duration(milliseconds: 300), () => widget.onChanged(v.trim()));
        },
      ),
    );
  }
}

/// Dropdown filter rendered as an outlined control ("كل الفروع ▾").
class HrFilterDropdown<T> extends StatelessWidget {
  const HrFilterDropdown({
    super.key,
    required this.allLabel,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  final String allLabel;
  final List<(T, String)> items;
  final T? value;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    final current = items.where((e) => e.$1 == value).map((e) => e.$2).firstOrNull ?? allLabel;
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(onPressed: () => onChanged(null), child: Text(allLabel)),
        for (final (v, label) in items) MenuItemButton(onPressed: () => onChanged(v), child: Text(label)),
      ],
      builder: (context, controller, _) => OutlinedButton(
        style: hrControlStyle(context),
        onPressed: () => controller.isOpen ? controller.close() : controller.open(),
        child: Row(mainAxisSize: MainAxisSize.min, children: [Text(current), const SizedBox(width: 6), const Icon(Icons.expand_more, size: 18)]),
      ),
    );
  }
}

/// Segmented filter (type tabs: الكل · مكتبي · …).
class HrSegmented<T> extends StatelessWidget {
  const HrSegmented({super.key, required this.items, required this.value, required this.onChanged});
  final List<(T, String)> items;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Container(
      height: HrSize.webControl,
      padding: const EdgeInsets.all(HrSpace.s4),
      decoration: BoxDecoration(color: c.bgSunken, borderRadius: BorderRadius.circular(HrRadius.webControl)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (v, label) in items)
            Semantics(
              selected: v == value,
              button: true,
              child: InkWell(
                borderRadius: BorderRadius.circular(HrRadius.sm),
                onTap: () => onChanged(v),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: HrSpace.s12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: v == value ? c.bgSurface : Colors.transparent,
                    borderRadius: BorderRadius.circular(HrRadius.sm),
                  ),
                  child: Text(
                    label,
                    style: HrType.bodySmall.copyWith(
                      color: v == value ? c.textPrimary : c.textSecondary,
                      fontWeight: v == value ? FontWeight.w500 : FontWeight.w400,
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

/// Underlined tabs used on page level (Attendance, Leaves, Settings, Profile).
class HrTabs extends StatelessWidget {
  const HrTabs({super.key, required this.labels, required this.index, required this.onChanged});
  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Container(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.border))),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Semantics(
                selected: i == index,
                button: true,
                child: InkWell(
                  onTap: () => onChanged(i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: HrSpace.s16, vertical: HrSpace.s12),
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: i == index ? c.primary : Colors.transparent, width: 2)),
                    ),
                    child: Text(
                      labels[i],
                      style: HrType.bodySmall.copyWith(
                        color: i == index ? c.primary : c.textSecondary,
                        fontWeight: i == index ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
