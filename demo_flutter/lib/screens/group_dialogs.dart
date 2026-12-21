import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';

Future<GroupDetail?> showCreateGroupDialog(BuildContext context) =>
    showDialog<GroupDetail>(
      context: context,
      builder: (context) => const _CreateGroupDialog(),
    );

Future<GroupDetail?> showJoinGroupDialog(BuildContext context) =>
    showDialog<GroupDetail>(
      context: context,
      builder: (context) => const _JoinGroupDialog(),
    );

class _CreateGroupDialog extends StatefulWidget {
  const _CreateGroupDialog();

  @override
  State<_CreateGroupDialog> createState() => _CreateGroupDialogState();
}

class _CreateGroupDialogState extends State<_CreateGroupDialog> {
  final _name = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create a group'),
      content: TextField(
        controller: _name,
        autofocus: true,
        maxLength: 60,
        decoration: InputDecoration(
          labelText: 'Group name',
          errorText: _error,
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: _saving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Create'),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Enter a group name.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final detail = await client.group.createGroup(name: name);
      if (mounted) Navigator.pop(context, detail);
    } catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = 'Could not create group: $error';
        });
      }
    }
  }
}

class _JoinGroupDialog extends StatefulWidget {
  const _JoinGroupDialog();

  @override
  State<_JoinGroupDialog> createState() => _JoinGroupDialogState();
}

class _JoinGroupDialogState extends State<_JoinGroupDialog> {
  final _code = TextEditingController();
  bool _joining = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Join a group'),
      content: TextField(
        controller: _code,
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        maxLength: 8,
        decoration: InputDecoration(
          labelText: 'Invite code',
          errorText: _error,
        ),
      ),
      actions: [
        TextButton(
          onPressed: _joining ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _joining ? null : _submit,
          child: _joining
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Join'),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    final code = _code.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Enter the group invite code.');
      return;
    }
    setState(() {
      _joining = true;
      _error = null;
    });
    try {
      final detail = await client.group.joinGroup(inviteCode: code);
      if (mounted) Navigator.pop(context, detail);
    } catch (error) {
      if (mounted) {
        setState(() {
          _joining = false;
          _error = 'Could not join group: $error';
        });
      }
    }
  }
}
