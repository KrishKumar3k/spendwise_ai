import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';

class AssistantScreen extends ConsumerStatefulWidget {
  const AssistantScreen({super.key});

  @override
  ConsumerState<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends ConsumerState<AssistantScreen> {
  final _message = TextEditingController();
  final _scroll = ScrollController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _message.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send([String? suggestion]) async {
    final text = (suggestion ?? _message.text).trim();
    if (text.isEmpty || _sending) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    _message.clear();
    try {
      await client.ai.chat(text);
      ref.invalidate(chatHistoryProvider);
      ref.invalidate(insightsProvider);
      ref.invalidate(dashboardProvider);
      await Future<void>.delayed(const Duration(milliseconds: 250));
      _scrollToEnd();
    } catch (error) {
      if (mounted) setState(() => _error = '$error');
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  void _scrollToEnd() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(
      _scroll.position.maxScrollExtent,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 980;
    final insights = ref.watch(insightsProvider);
    final history = ref.watch(chatHistoryProvider);

    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 30 : 20, 12, wide ? 30 : 20, 34),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EditorialHeader(
                  eyebrow: 'Your money coach',
                  title: 'Ask better questions.',
                  subtitle:
                      'The coach reads your latest ledger, budgets and goals before answering. It will never invent numbers.',
                ),
                const SizedBox(height: 22),
                if (!wide) ...[
                  _InsightsColumn(insights: insights),
                  const SizedBox(height: 16),
                ],
                if (wide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 4,
                        child: _InsightsColumn(insights: insights),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        flex: 7,
                        child: _ChatPanel(
                          history: history,
                          sending: _sending,
                          error: _error,
                          scroll: _scroll,
                          messageController: _message,
                          onSend: _send,
                        ),
                      ),
                    ],
                  )
                else
                  _ChatPanel(
                    history: history,
                    sending: _sending,
                    error: _error,
                    scroll: _scroll,
                    messageController: _message,
                    onSend: _send,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InsightsColumn extends ConsumerWidget {
  const _InsightsColumn({required this.insights});

  final AsyncValue<List<FinancialInsight>> insights;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        SurfaceCard(
          color: AppColors.ink,
          borderColor: AppColors.ink,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.auto_awesome_rounded,
                    color: AppColors.acid,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'LIVE READ',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.acid,
                      letterSpacing: 1.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                'Your coach sees the whole picture, not just this chat.',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.paper,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Ask about a spending pattern, a bill, a goal, or what is genuinely safe to spend next weekend.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.paper.withValues(alpha: 0.62),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SurfaceCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                title: 'Coach notes',
                subtitle: 'Fresh reads from your ledger',
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 14),
              insights.when(
                data: (items) {
                  if (items.isEmpty) {
                    return Text(
                      'Log a few entries and the coach will start spotting patterns.',
                      style: Theme.of(context).textTheme.bodySmall,
                    );
                  }
                  return Column(
                    children: [
                      for (final item in items.take(4)) _InsightRow(item: item),
                    ],
                  );
                },
                loading: () => const LinearProgressIndicator(minHeight: 2),
                error: (error, _) => AppErrorCard(
                  error: error,
                  onRetry: () => ref.invalidate(insightsProvider),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InsightRow extends ConsumerWidget {
  const _InsightRow({required this.item});

  final FinancialInsight item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = switch (item.severity) {
      InsightSeverity.positive => AppColors.mint,
      InsightSeverity.warning => AppColors.coral,
      InsightSeverity.info => AppColors.sun,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 9,
            height: 9,
            margin: const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.ink.withValues(alpha: 0.25)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(item.body, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Dismiss',
            onPressed: item.id == null
                ? null
                : () async {
                    await client.ai.dismissInsight(item.id!);
                    ref.invalidate(insightsProvider);
                  },
            icon: const Icon(Icons.close_rounded, size: 15),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}

class _ChatPanel extends ConsumerWidget {
  const _ChatPanel({
    required this.history,
    required this.sending,
    required this.error,
    required this.scroll,
    required this.messageController,
    required this.onSend,
  });

  final AsyncValue<List<ChatMessage>> history;
  final bool sending;
  final String? error;
  final ScrollController scroll;
  final TextEditingController messageController;
  final ValueChanged<String?> onSend;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SurfaceCard(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 14, 14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.acid,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.ink, width: 1.1),
                  ),
                  child: const Icon(Icons.auto_awesome_rounded, size: 19),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SpendWise Coach',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Grounded in this month\'s numbers',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Clear chat',
                  onPressed: () async {
                    await client.ai.clearHistory();
                    ref.invalidate(chatHistoryProvider);
                  },
                  icon: const Icon(Icons.delete_sweep_outlined, size: 20),
                ),
              ],
            ),
          ),
          const Divider(),
          SizedBox(
            height: 430,
            child: history.when(
              data: (messages) {
                if (messages.isEmpty) {
                  return _ChatEmpty(onSuggestion: onSend);
                }
                return ListView.builder(
                  controller: scroll,
                  padding: const EdgeInsets.all(18),
                  itemCount: messages.length + (sending ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= messages.length) {
                      return const _TypingBubble();
                    }
                    final message = messages[index];
                    return _ChatBubble(message: message);
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: AppColors.ink,
                ),
              ),
              error: (error, _) => Padding(
                padding: const EdgeInsets.all(18),
                child: AppErrorCard(error: error),
              ),
            ),
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
              child: AppErrorCard(error: error!),
            ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    minLines: 1,
                    maxLines: 4,
                    textCapitalization: TextCapitalization.sentences,
                    onSubmitted: sending ? null : onSend,
                    decoration: const InputDecoration(
                      hintText: 'Ask about your spending, bills or goals...',
                    ),
                  ),
                ),
                const SizedBox(width: 9),
                SizedBox(
                  width: 50,
                  height: 50,
                  child: FilledButton(
                    onPressed: sending ? null : () => onSend(null),
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: sending
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.white,
                            ),
                          )
                        : const Icon(Icons.arrow_upward_rounded, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatEmpty extends StatelessWidget {
  const _ChatEmpty({required this.onSuggestion});

  final ValueChanged<String?> onSuggestion;

  static const _prompts = [
    'Where did most of my money go this month?',
    'Can I afford a weekend trip?',
    'Which budget is closest to its limit?',
    'How is my savings rate looking?',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.acid,
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: AppColors.ink, width: 1.2),
              ),
              child: const Icon(Icons.auto_awesome_rounded, size: 28),
            ),
            const SizedBox(height: 14),
            Text(
              'Start with a real question.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 6),
            Text(
              'The answer is built from your ledger, not generic advice.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 18),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final prompt in _prompts)
                  ActionChip(
                    label: Text(prompt),
                    onPressed: () => onSuggestion(prompt),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final user = message.role == ChatRole.user;
    return Align(
      alignment: user ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: user ? AppColors.ink : AppColors.paperDeep,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(user ? 16 : 4),
            bottomRight: Radius.circular(user ? 4 : 16),
          ),
          border: Border.all(
            color: user ? AppColors.ink : AppColors.line,
            width: 1.1,
          ),
        ),
        child: Text(
          message.content,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: user ? AppColors.paper : AppColors.ink,
            height: 1.45,
          ),
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.paperDeep,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 13,
              height: 13,
              child: CircularProgressIndicator(
                strokeWidth: 1.7,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Reading your ledger...',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
