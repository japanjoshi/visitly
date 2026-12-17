import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../data/app_database.dart';
import '../data/providers.dart';
import '../data/sync_controller.dart';
import 'visit_form_screen.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(syncControllerProvider.notifier).initialize());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(ref.read(syncControllerProvider.notifier).syncPending());
    }
  }

  @override
  Widget build(BuildContext context) {
    final visits = ref.watch(todayVisitsProvider);
    final syncState = ref.watch(syncControllerProvider);
    final controller = ref.read(syncControllerProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 108),
              sliver: SliverList.list(
                children: [
                  _TopBar(
                    isSyncing: syncState.isSyncing,
                    onSync: controller.syncPending,
                    onDemoSettings: () => _showSyncSettings(context),
                  ),
                  const SizedBox(height: 36),
                  Text(
                    DateFormat('EEEE, d MMMM').format(DateTime.now()),
                    style: const TextStyle(
                      color: Color(0xFF6E7772),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Today',
                    style: TextStyle(
                      color: Color(0xFF1D2B26),
                      fontSize: 38,
                      height: 1.05,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.4,
                    ),
                  ),
                  const SizedBox(height: 21),
                  _LocalFirstNote(simulateFailures: syncState.simulateFailures),
                  const SizedBox(height: 30),
                  visits.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.only(top: 42),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (error, stack) => _StorageError(
                      onRetry: () => ref.invalidate(todayVisitsProvider),
                    ),
                    data: (rows) => _VisitList(visits: rows),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: SafeArea(
        minimum: const EdgeInsets.fromLTRB(22, 12, 22, 16),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton.icon(
            onPressed: () => _openForm(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Log a visit'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF183B34),
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openForm(BuildContext context) async {
    final saved = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const VisitFormScreen()));
    if (saved == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Visit saved on this device.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _showSyncSettings(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: const Color(0xFFF9F9F6),
      builder: (sheetContext) => Consumer(
        builder: (context, ref, child) {
          final state = ref.watch(syncControllerProvider);
          final controller = ref.read(syncControllerProvider.notifier);
          return Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sync settings',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Visitly saves each visit locally first. The in-app service simulates sending it later.',
                  style: TextStyle(color: Color(0xFF6E7772), height: 1.45),
                ),
                const SizedBox(height: 16),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  value: state.simulateFailures,
                  onChanged: controller.setSimulateFailures,
                  title: const Text('Simulate server outage'),
                  subtitle: const Text(
                    'New sync attempts will fail but stay retryable.',
                  ),
                  activeThumbColor: const Color(0xFF183B34),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: state.isSyncing
                        ? null
                        : () {
                            controller.syncPending();
                            Navigator.pop(sheetContext);
                          },
                    icon: const Icon(Icons.sync_rounded),
                    label: const Text('Retry pending visits'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.isSyncing,
    required this.onSync,
    required this.onDemoSettings,
  });

  final bool isSyncing;
  final Future<void> Function() onSync;
  final VoidCallback onDemoSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF183B34),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.near_me_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'visitly',
          style: TextStyle(
            color: Color(0xFF1D2B26),
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.7,
          ),
        ),
        const Spacer(),
        IconButton(
          tooltip: 'Sync settings',
          onPressed: onDemoSettings,
          icon: const Icon(Icons.tune_rounded),
          style: IconButton.styleFrom(backgroundColor: Colors.white),
        ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Sync now',
          onPressed: isSyncing ? null : onSync,
          icon: isSyncing
              ? const SizedBox.square(
                  dimension: 19,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.sync_rounded),
          style: IconButton.styleFrom(backgroundColor: Colors.white),
        ),
      ],
    );
  }
}

class _LocalFirstNote extends StatelessWidget {
  const _LocalFirstNote({required this.simulateFailures});

  final bool simulateFailures;

  @override
  Widget build(BuildContext context) {
    final color = simulateFailures
        ? const Color(0xFF8B4D21)
        : const Color(0xFF3C6558);
    final background = simulateFailures
        ? const Color(0xFFFFF1E4)
        : const Color(0xFFE9F0EB);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(
            simulateFailures ? Icons.cloud_off_outlined : Icons.shield_outlined,
            size: 19,
            color: color,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              simulateFailures
                  ? 'Server unavailable · your visits are safe here'
                  : 'Saved on your phone first · sync runs separately',
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VisitList extends StatelessWidget {
  const _VisitList({required this.visits});

  final List<FieldVisit> visits;

  @override
  Widget build(BuildContext context) {
    final synced = visits.where((visit) => visit.syncStatus == 'synced').length;
    final waiting = visits.length - synced;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Expanded(
              child: Text(
                "Today's visits",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                ),
              ),
            ),
            Text(
              '${visits.length} total',
              style: const TextStyle(color: Color(0xFF77807B), fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          visits.isEmpty
              ? 'Your day starts with one visit.'
              : '$synced synced  ·  $waiting waiting',
          style: const TextStyle(color: Color(0xFF77807B), fontSize: 13),
        ),
        const SizedBox(height: 15),
        if (visits.isEmpty)
          const _EmptyState()
        else
          ...visits.map(
            (visit) => Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: _VisitCard(visit: visit),
            ),
          ),
      ],
    );
  }
}

class _VisitCard extends ConsumerWidget {
  const _VisitCard({required this.visit});

  final FieldVisit visit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failed = visit.syncStatus == 'failed';
    final synced = visit.syncStatus == 'synced';
    final statusColor = failed
        ? const Color(0xFF9B4F2E)
        : synced
        ? const Color(0xFF3B6A51)
        : const Color(0xFF777D78);
    final statusText = switch (visit.syncStatus) {
      'synced' => 'Synced',
      'syncing' => 'Syncing',
      'failed' => 'Needs retry',
      _ => 'Waiting to sync',
    };
    final time = DateFormat('h:mm a').format(
      DateTime.fromMillisecondsSinceEpoch(
        visit.createdAtMs,
        isUtc: true,
      ).toLocal(),
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9EAE6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F3EF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.storefront_outlined,
                  color: Color(0xFF31594D),
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      visit.shopName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      visit.outcome,
                      style: const TextStyle(
                        color: Color(0xFF6E7772),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                time,
                style: const TextStyle(color: Color(0xFF78817C), fontSize: 12),
              ),
            ],
          ),
          if ((visit.note ?? '').isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              visit.note!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF59635E),
                height: 1.4,
                fontSize: 13,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(
                synced
                    ? Icons.check_circle_rounded
                    : failed
                    ? Icons.error_rounded
                    : Icons.schedule_rounded,
                size: 15,
                color: statusColor,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (failed)
                TextButton.icon(
                  onPressed: () =>
                      ref.read(syncControllerProvider.notifier).syncPending(),
                  icon: const Icon(Icons.refresh_rounded, size: 16),
                  label: const Text('Retry'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF8B4D21),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
            ],
          ),
          if (failed && (visit.syncError ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 21),
              child: Text(
                visit.syncError!,
                style: const TextStyle(color: Color(0xFF8B4D21), fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 30, 22, 30),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEFEA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.storefront_outlined,
              color: Color(0xFF557267),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'No visits yet',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
          const SizedBox(height: 5),
          const Text(
            'Log your first shop visit to get started.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF77807B), fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _StorageError extends StatelessWidget {
  const _StorageError({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.storage_rounded, color: Color(0xFF8B4D21), size: 28),
          const SizedBox(height: 8),
          const Text('Your visits could not be loaded.'),
          TextButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    );
  }
}
