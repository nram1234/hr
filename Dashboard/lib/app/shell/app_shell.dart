import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/theme.dart';
import '../../features/auth/data/auth_repository.dart';
import 'nav.dart';
import 'sidebar.dart';

/// Sidebar (start side, 264 px) + content (max 1440, padding 28/32).
/// ≥ 1200: full sidebar · 800–1199: icon rail · < 800: drawer.
/// Signs out after 30 minutes without interaction (session timeout).
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, required this.location, required this.child, this.superAdmin = false});
  final String location;
  final Widget child;
  final bool superAdmin;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  static const idleTimeout = Duration(minutes: 30);
  Timer? _idle;

  @override
  void initState() {
    super.initState();
    _resetIdle();
  }

  void _resetIdle() {
    _idle?.cancel();
    _idle = Timer(idleTimeout, () => ref.read(authRepositoryProvider).signOut());
  }

  @override
  void dispose() {
    _idle?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.superAdmin ? saNav : hrNav;
    final c = context.hr;
    return Listener(
      onPointerDown: (_) => _resetIdle(),
      child: LayoutBuilder(builder: (context, box) {
        final content = _Content(child: widget.child);
        if (box.maxWidth >= 1200) {
          return Scaffold(
            body: Row(children: [
              Sidebar(items: items, location: widget.location, superAdmin: widget.superAdmin),
              Expanded(child: content),
            ]),
          );
        }
        if (box.maxWidth >= 800) {
          return Scaffold(
            body: Row(children: [
              Sidebar(items: items, location: widget.location, compact: true, superAdmin: widget.superAdmin),
              Expanded(child: content),
            ]),
          );
        }
        return Scaffold(
          appBar: AppBar(
            backgroundColor: c.bgSurface,
            surfaceTintColor: Colors.transparent,
            title: Text(context.l10n.appName, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
          ),
          drawer: Drawer(child: Sidebar(items: items, location: widget.location, superAdmin: widget.superAdmin)),
          body: content,
        );
      }),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 800;
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: narrow ? HrSpace.s16 : HrSpace.s32,
          vertical: narrow ? HrSpace.s16 : HrSpace.s28,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: HrSize.webContentMax),
          child: child,
        ),
      ),
    );
  }
}
