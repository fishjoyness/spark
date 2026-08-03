import 'dart:async';

import 'package:flutter/material.dart';

import '../../widgets/common/spark_ui.dart';

class ActivitySession {
  final DateTime startedAt;
  final DateTime endedAt;
  final Duration duration;
  final String detail;

  const ActivitySession({
    required this.startedAt,
    required this.endedAt,
    required this.duration,
    this.detail = '',
  });

  ActivitySession copyWith({String? detail}) => ActivitySession(
    startedAt: startedAt,
    endedAt: endedAt,
    duration: duration,
    detail: detail ?? this.detail,
  );
}

class ActivityTimerResult {
  final int seconds;
  final bool running;
  final List<ActivitySession> sessions;
  final DateTime? activeStartedAt;

  const ActivityTimerResult({
    required this.seconds,
    required this.running,
    required this.sessions,
    required this.activeStartedAt,
  });
}

class ActivityDetailPage extends StatefulWidget {
  final String title;
  final String hint;
  final IconData icon;
  final Color color;
  final int initialSeconds;
  final bool initialRunning;
  final List<ActivitySession> initialSessions;
  final DateTime? initialActiveStartedAt;

  const ActivityDetailPage({
    super.key,
    required this.title,
    required this.hint,
    required this.icon,
    required this.color,
    required this.initialSeconds,
    required this.initialRunning,
    required this.initialSessions,
    required this.initialActiveStartedAt,
  });

  @override
  State<ActivityDetailPage> createState() => _ActivityDetailPageState();
}

class _ActivityDetailPageState extends State<ActivityDetailPage> {
  Timer? _timer;
  late int _seconds = widget.initialSeconds;
  late bool _running = widget.initialRunning;
  late final List<ActivitySession> _sessions = [...widget.initialSessions];
  late int _sessionStartedAt = widget.initialSeconds;
  late DateTime? _activeStartedAt = widget.initialActiveStartedAt;
  final _detailController = TextEditingController();
  String _pendingDetail = '';

  @override
  void initState() {
    super.initState();
    if (_running) _startTicker();
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => _seconds++),
    );
  }

  void _toggle() {
    if (_running) {
      _timer?.cancel();
      final elapsed = _seconds - _sessionStartedAt;
      final endedAt = DateTime.now();
      final startedAt =
          _activeStartedAt ??
          endedAt.subtract(Duration(seconds: elapsed > 0 ? elapsed : 1));
      _sessions.insert(
        0,
        ActivitySession(
          startedAt: startedAt,
          endedAt: endedAt,
          duration: endedAt.difference(startedAt),
          detail: _pendingDetail.isNotEmpty
              ? _pendingDetail
              : _detailController.text.trim(),
        ),
      );
      _activeStartedAt = null;
      _pendingDetail = '';
      _detailController.clear();
    } else {
      _sessionStartedAt = _seconds;
      _activeStartedAt = DateTime.now();
      _startTicker();
    }
    setState(() => _running = !_running);
  }

  void _close() {
    Navigator.pop(
      context,
      ActivityTimerResult(
        seconds: _seconds,
        running: _running,
        sessions: _sessions,
        activeStartedAt: _activeStartedAt,
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _detailController.dispose();
    super.dispose();
  }

  void _saveDetail() {
    final value = _detailController.text.trim();
    if (value.isEmpty) return;
    setState(() {
      if (_sessions.isNotEmpty) {
        _sessions[0] = _sessions[0].copyWith(detail: value);
      } else {
        _pendingDetail = value;
      }
      _detailController.clear();
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final timerText = _format(Duration(seconds: _seconds));
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          leading: IconButton(
            tooltip: '返回',
            onPressed: _close,
            icon: const Icon(Icons.arrow_back_rounded),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 24),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: widget.color.withValues(alpha: .08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Icon(widget.icon, color: widget.color, size: 25),
                  const SizedBox(height: 8),
                  Text(
                    timerText,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      letterSpacing: .8,
                    ),
                  ),
                  Text(
                    _running ? '正在进行' : '今日累计',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 13),
                  SizedBox(
                    width: 142,
                    height: 38,
                    child: FilledButton.icon(
                      onPressed: _toggle,
                      style: FilledButton.styleFrom(
                        backgroundColor: _running ? sparkRose : widget.color,
                      ),
                      icon: Icon(
                        _running
                            ? Icons.stop_rounded
                            : Icons.play_arrow_rounded,
                        size: 18,
                      ),
                      label: Text(_running ? '结束本次' : '开始'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('本次内容', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _detailController,
                    contextMenuBuilder: sparkTextContextMenu,
                    minLines: 2,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: widget.hint,
                      filled: true,
                      fillColor: Colors.white,
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                SizedBox(
                  width: 36,
                  height: 36,
                  child: IconButton(
                    tooltip: '保存本次内容',
                    padding: EdgeInsets.zero,
                    onPressed: _saveDetail,
                    icon: const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: sparkGreen,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('今日记录', style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                Text(
                  '${_sessions.length} 次',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (_sessions.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '完成一次计时后会显示在这里',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              )
            else
              SparkCard(
                child: Column(
                  children: [
                    for (var index = 0; index < _sessions.length; index++) ...[
                      _SessionRow(
                        index: _sessions.length - index,
                        session: _sessions[index],
                        color: widget.color,
                        onEdit: () => _editSession(index),
                      ),
                      if (index != _sessions.length - 1)
                        Divider(
                          height: 13,
                          color: Theme.of(context).dividerColor,
                        ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _format(Duration duration) =>
      '${duration.inHours.toString().padLeft(2, '0')}:'
      '${(duration.inMinutes % 60).toString().padLeft(2, '0')}:'
      '${(duration.inSeconds % 60).toString().padLeft(2, '0')}';

  Future<void> _editSession(int index) async {
    FocusManager.instance.primaryFocus?.unfocus();
    var draft = _sessions[index].detail;
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          18,
          14,
          18,
          MediaQuery.viewInsetsOf(sheetContext).bottom + 18,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Expanded(child: Text('编辑记录')),
                TextButton(
                  onPressed: () => Navigator.pop(sheetContext, draft.trim()),
                  child: const Text('保存'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: draft,
              autofocus: true,
              minLines: 2,
              maxLines: 4,
              contextMenuBuilder: sparkTextContextMenu,
              onChanged: (value) => draft = value,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(
      () => _sessions[index] = _sessions[index].copyWith(detail: result),
    );
  }
}

class _SessionRow extends StatelessWidget {
  final int index;
  final ActivitySession session;
  final Color color;
  final VoidCallback onEdit;

  const _SessionRow({
    required this.index,
    required this.session,
    required this.color,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onEdit,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '第 $index 次  ${_time(session.startedAt)}–${_time(session.endedAt)}',
                style: const TextStyle(fontSize: 12.5),
              ),
              if (session.detail.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(
                  session.detail,
                  style: const TextStyle(fontSize: 11, color: sparkMuted),
                ),
              ],
            ],
          ),
        ),
        Text(
          _duration(session.duration),
          style: TextStyle(color: color, fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );

  String _time(DateTime value) =>
      '${value.hour.toString().padLeft(2, '0')}:'
      '${value.minute.toString().padLeft(2, '0')}';

  String _duration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;
    if (hours > 0) {
      return '${hours}h${minutes.toString().padLeft(2, '0')}m';
    }
    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }
}
