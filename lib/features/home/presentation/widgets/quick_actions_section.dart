import 'package:flutter/material.dart';

import 'package:flutter_template/core/toast/app_toast.dart';
import 'package:flutter_template/core/ui/app_spacing.dart';
import 'package:flutter_template/core/ui/responsive_builder.dart';
import 'package:flutter_template/core/widgets/app_animated_list_item.dart';
import 'package:flutter_template/core/widgets/app_state_switcher.dart';
import 'package:flutter_template/features/home/presentation/widgets/quick_action_card.dart';

/// Demonstrates the loading → content pattern (skeleton via [AppStateSwitcher])
/// and a capped staggered entrance for the grid items.
class QuickActionsSection extends StatefulWidget {
  const QuickActionsSection({super.key});

  @override
  State<QuickActionsSection> createState() => _QuickActionsSectionState();
}

class _QuickActionsSectionState extends State<QuickActionsSection> {
  LoadStatus _status = LoadStatus.loading;

  static const List<QuickAction> _actions = [
    QuickAction(
      icon: Icons.account_balance_wallet_rounded,
      label: 'Payments',
      color: Color(0xFF1A6BCC),
    ),
    QuickAction(
      icon: Icons.receipt_long_rounded,
      label: 'Orders',
      color: Color(0xFF1F8A4C),
    ),
    QuickAction(
      icon: Icons.notifications_active_rounded,
      label: 'Alerts',
      color: Color(0xFFB26A00),
    ),
    QuickAction(
      icon: Icons.support_agent_rounded,
      label: 'Support',
      color: Color(0xFF8E3DBA),
    ),
    QuickAction(
      icon: Icons.bar_chart_rounded,
      label: 'Insights',
      color: Color(0xFFC32F27),
    ),
    QuickAction(
      icon: Icons.settings_rounded,
      label: 'Settings',
      color: Color(0xFF455A64),
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Simulated first-load. Replace with a real fetch in a real feature.
    Future<void>.delayed(const Duration(milliseconds: 650), () {
      if (mounted) setState(() => _status = LoadStatus.content);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppStateSwitcher(
      status: _status,
      content: ResponsiveBuilder(
        builder: (context, breakpoint) {
          final columns = breakpoint.crossAxisCount;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _actions.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              return AppAnimatedListItem(
                index: index,
                child: QuickActionCard(
                  action: _actions[index],
                  onTap: () =>
                      AppToast.info('${_actions[index].label} coming soon'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
