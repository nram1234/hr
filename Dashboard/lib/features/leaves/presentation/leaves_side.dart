import 'package:flutter/material.dart';

import '../../../core/widgets/widgets.dart';

// D-19: calendar heatmap, holidays, balances.
class LeaveCalendarCard extends StatelessWidget {
  const LeaveCalendarCard({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class UpcomingHolidaysCard extends StatelessWidget {
  const UpcomingHolidaysCard({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class BalancesTab extends StatelessWidget {
  const BalancesTab({super.key});
  @override
  Widget build(BuildContext context) => const HrCard(child: HrEmpty());
}

class HolidaysTab extends StatelessWidget {
  const HolidaysTab({super.key});
  @override
  Widget build(BuildContext context) => const HrCard(child: HrEmpty());
}
