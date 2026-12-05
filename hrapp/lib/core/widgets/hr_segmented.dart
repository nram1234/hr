import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Pill segmented control (Leaves tabs): sunken track, 4 padding, 36-high segments,
/// selected = surface + primary text. Exposed to screen readers as selectable tabs.
class HrSegmented<T> extends StatelessWidget {
  const HrSegmented({super.key, required this.segments, required this.selected, required this.onChanged});

  final List<(T, String)> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Container(
      padding: const EdgeInsets.all(HrSpace.s4),
      decoration: BoxDecoration(color: c.bgSunken, borderRadius: BorderRadius.circular(HrRadius.full)),
      child: Row(
        children: [
          for (final (i, (value, label)) in segments.indexed) ...[
            if (i > 0) const SizedBox(width: HrSpace.s4),
            Expanded(
              child: Semantics(
                selected: value == selected,
                button: true,
                inMutuallyExclusiveGroup: true,
                child: Material(
                  color: value == selected ? c.bgSurface : Colors.transparent,
                  shape: const StadiumBorder(),
                  child: InkWell(
                    customBorder: const StadiumBorder(),
                    onTap: () => onChanged(value),
                    child: SizedBox(
                      // 36 visual + 4 track padding each side ≥ 44 touch target
                      height: 36,
                      child: Center(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: HrType.label.copyWith(
                            color: value == selected ? c.textPrimary : c.textSecondary,
                            fontWeight: value == selected ? FontWeight.w500 : FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
