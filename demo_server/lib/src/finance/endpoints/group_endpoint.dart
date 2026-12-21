import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';
import '../services/rate_limiter.dart';

class GroupEndpoint extends Endpoint {
  Future<List<SpendGroup>> listGroups(Session session) async {
    final userId = requireUserId(session);
    final owned = await SpendGroup.db.find(
      session,
      where: (t) => t.ownerUserId.equals(userId),
    );
    final memberships = await GroupMember.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final groupIds = memberships.map((m) => m.groupId).toSet();
    final groups = <int, SpendGroup>{
      for (final group in owned) group.id!: group,
    };
    for (final groupId in groupIds) {
      final group = await SpendGroup.db.findFirstRow(
        session,
        where: (t) => t.id.equals(groupId),
      );
      if (group != null) groups[group.id!] = group;
    }
    final result = groups.values.toList();
    result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result;
  }

  Future<GroupDetail> createGroup(
    Session session, {
    required String name,
  }) async {
    final userId = requireUserId(session);
    RateLimiter.check(userId, 'group.join', maxRequests: 10);
    final profile = await ensureProfile(session, userId);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Cannot be empty');
    }
    final group = await SpendGroup.db.insertRow(
      session,
      SpendGroup(
        ownerUserId: userId,
        name: trimmed,
        inviteCode: await _newInviteCode(session),
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await GroupMember.db.insertRow(
      session,
      GroupMember(
        groupId: group.id!,
        userId: userId,
        displayName: profile.displayName,
        email: profile.email,
        isOwner: true,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
    return _buildDetail(session, group);
  }

  Future<GroupDetail> joinGroup(
    Session session, {
    required String inviteCode,
  }) async {
    final userId = requireUserId(session);
    RateLimiter.check(userId, 'group.join', maxRequests: 10);
    final profile = await ensureProfile(session, userId);
    final code = inviteCode.trim().toUpperCase();
    final group = await SpendGroup.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(code),
    );
    if (group == null) {
      throw ArgumentError.value(
        inviteCode,
        'inviteCode',
        'Invalid invite code',
      );
    }
    final existing = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(group.id!) & t.userId.equals(userId),
    );
    if (existing == null) {
      await GroupMember.db.insertRow(
        session,
        GroupMember(
          groupId: group.id!,
          userId: userId,
          displayName: profile.displayName,
          email: profile.email,
          isOwner: group.ownerUserId == userId,
          joinedAt: DateTime.now().toUtc(),
        ),
      );
    }
    return _buildDetail(session, group);
  }

  Future<GroupDetail> getGroup(Session session, int groupId) async {
    final userId = requireUserId(session);
    final group = await _authorizedGroup(session, groupId, userId);
    return _buildDetail(session, group);
  }

  Future<GroupDetail> addMember(
    Session session, {
    required int groupId,
    required String displayName,
    String? email,
  }) async {
    final userId = requireUserId(session);
    final group = await _authorizedGroup(session, groupId, userId);
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(displayName, 'displayName', 'Cannot be empty');
    }
    await GroupMember.db.insertRow(
      session,
      GroupMember(
        groupId: group.id!,
        displayName: trimmed,
        email: email?.trim(),
        isOwner: false,
        joinedAt: DateTime.now().toUtc(),
      ),
    );
    return _buildDetail(session, group);
  }

  Future<GroupDetail> addExpense(
    Session session, {
    required int groupId,
    required int paidByMemberId,
    required String description,
    required int amountMinor,
    List<int>? participantMemberIds,
    Map<int, int>? customShares,
  }) async {
    final userId = requireUserId(session);
    final group = await _authorizedGroup(session, groupId, userId);
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    final trimmed = description.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(description, 'description', 'Cannot be empty');
    }
    final members = await _members(session, group.id!);
    final memberIds = members.map((m) => m.id!).toSet();
    if (!memberIds.contains(paidByMemberId)) {
      throw ArgumentError.value(
        paidByMemberId,
        'paidByMemberId',
        'Payer is not in this group',
      );
    }
    final participants = (participantMemberIds?.toSet() ?? memberIds);
    if (participants.isEmpty) {
      throw ArgumentError('At least one participant is required');
    }
    for (final id in participants) {
      if (!memberIds.contains(id)) {
        throw ArgumentError.value(id, 'participantMemberIds', 'Not in group');
      }
    }

    final shares = <int, int>{};
    if (customShares != null && customShares.isNotEmpty) {
      var total = 0;
      customShares.forEach((memberId, amount) {
        if (!participants.contains(memberId)) {
          throw ArgumentError.value(
            memberId,
            'customShares',
            'Not a participant',
          );
        }
        if (amount < 0) {
          throw ArgumentError.value(
            amount,
            'customShares',
            'Cannot be negative',
          );
        }
        shares[memberId] = amount;
        total += amount;
      });
      if (total != amountMinor) {
        throw ArgumentError.value(
          customShares,
          'customShares',
          'Shares must add up to the expense amount',
        );
      }
    } else {
      final base = amountMinor ~/ participants.length;
      var remainder = amountMinor % participants.length;
      for (final memberId in participants) {
        var amount = base;
        if (remainder > 0) {
          amount++;
          remainder--;
        }
        shares[memberId] = amount;
      }
    }

    await session.db.transaction((tx) async {
      final expense = await SharedExpense.db.insertRow(
        session,
        SharedExpense(
          groupId: group.id!,
          paidByMemberId: paidByMemberId,
          createdByUserId: userId,
          description: trimmed,
          amountMinor: amountMinor,
          splitType: customShares == null || customShares.isEmpty
              ? SplitType.equal
              : SplitType.custom,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      for (final entry in shares.entries) {
        await ExpenseShare.db.insertRow(
          session,
          ExpenseShare(
            expenseId: expense.id!,
            memberId: entry.key,
            amountMinor: entry.value,
            isSettled: false,
            createdAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
    });
    return _buildDetail(session, group);
  }

  Future<GroupDetail> settle(
    Session session, {
    required int groupId,
    required int fromMemberId,
    required int toMemberId,
    required int amountMinor,
    String? note,
  }) async {
    final userId = requireUserId(session);
    final group = await _authorizedGroup(session, groupId, userId);
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    if (fromMemberId == toMemberId) {
      throw ArgumentError('Payer and receiver must be different');
    }
    final members = await _members(session, group.id!);
    final memberIds = members.map((m) => m.id!).toSet();
    if (!memberIds.contains(fromMemberId) || !memberIds.contains(toMemberId)) {
      throw ArgumentError('Both members must belong to this group');
    }
    await GroupSettlement.db.insertRow(
      session,
      GroupSettlement(
        groupId: group.id!,
        fromMemberId: fromMemberId,
        toMemberId: toMemberId,
        amountMinor: amountMinor,
        note: note?.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return _buildDetail(session, group);
  }

  Future<void> deleteGroup(Session session, int groupId) async {
    final userId = requireUserId(session);
    final group = await SpendGroup.db.findFirstRow(
      session,
      where: (t) => t.id.equals(groupId) & t.ownerUserId.equals(userId),
    );
    if (group == null) {
      throw ArgumentError.value(
        groupId,
        'groupId',
        'Only the owner can delete',
      );
    }
    await session.db.transaction((tx) async {
      final expenses = await SharedExpense.db.find(
        session,
        where: (t) => t.groupId.equals(groupId),
        transaction: tx,
      );
      final expenseIds = expenses.map((e) => e.id!).toSet();
      if (expenseIds.isNotEmpty) {
        await ExpenseShare.db.deleteWhere(
          session,
          where: (t) => t.expenseId.inSet(expenseIds),
          transaction: tx,
        );
      }
      await SharedExpense.db.deleteWhere(
        session,
        where: (t) => t.groupId.equals(groupId),
        transaction: tx,
      );
      await GroupSettlement.db.deleteWhere(
        session,
        where: (t) => t.groupId.equals(groupId),
        transaction: tx,
      );
      await GroupMember.db.deleteWhere(
        session,
        where: (t) => t.groupId.equals(groupId),
        transaction: tx,
      );
      await SpendGroup.db.deleteRow(session, group, transaction: tx);
    });
  }

  Future<GroupDetail> _buildDetail(
    Session session,
    SpendGroup group,
  ) async {
    final members = await _members(session, group.id!);
    final expenses = await SharedExpense.db.find(
      session,
      where: (t) => t.groupId.equals(group.id!),
    );
    expenses.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final settlements = await GroupSettlement.db.find(
      session,
      where: (t) => t.groupId.equals(group.id!),
    );
    settlements.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final net = <int, int>{for (final member in members) member.id!: 0};
    final expenseIds = expenses.map((e) => e.id!).toSet();
    final allShares = expenseIds.isEmpty
        ? const <ExpenseShare>[]
        : await ExpenseShare.db.find(
            session,
            where: (t) => t.expenseId.inSet(expenseIds),
          );
    for (final expense in expenses) {
      net[expense.paidByMemberId] =
          (net[expense.paidByMemberId] ?? 0) + expense.amountMinor;
    }
    for (final share in allShares) {
      net[share.memberId] = (net[share.memberId] ?? 0) - share.amountMinor;
    }
    for (final settlement in settlements) {
      net[settlement.fromMemberId] =
          (net[settlement.fromMemberId] ?? 0) - settlement.amountMinor;
      net[settlement.toMemberId] =
          (net[settlement.toMemberId] ?? 0) + settlement.amountMinor;
    }
    final balances = members
        .map(
          (member) => MemberBalance(
            memberId: member.id!,
            displayName: member.displayName,
            netMinor: net[member.id!] ?? 0,
          ),
        )
        .toList();

    return GroupDetail(
      group: group,
      members: members,
      expenses: expenses,
      settlements: settlements,
      balances: balances,
      suggestedSettlements: computeMinimumSettlements(balances),
    );
  }

  Future<List<GroupMember>> _members(
    Session session,
    int groupId,
  ) async {
    final members = await GroupMember.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
    );
    final userIds = members.map((member) => member.userId).nonNulls.toSet();
    if (userIds.isEmpty) {
      members.sort((a, b) => a.joinedAt.compareTo(b.joinedAt));
      return members;
    }
    final profiles = await UserProfile.db.find(
      session,
      where: (t) => t.userId.inSet(userIds),
    );
    final displayNames = {
      for (final profile in profiles) profile.userId: profile.displayName,
    };
    final currentMembers = members.map((member) {
      final currentName = member.userId == null
          ? null
          : displayNames[member.userId];
      if (currentName == null || currentName.trim().isEmpty) return member;
      return member.copyWith(displayName: currentName);
    }).toList();
    currentMembers.sort((a, b) => a.joinedAt.compareTo(b.joinedAt));
    return currentMembers;
  }

  Future<SpendGroup> _authorizedGroup(
    Session session,
    int groupId,
    UuidValue userId,
  ) async {
    final group = await SpendGroup.db.findFirstRow(
      session,
      where: (t) => t.id.equals(groupId),
    );
    if (group == null) {
      throw ArgumentError.value(groupId, 'groupId', 'Group not found');
    }
    if (group.ownerUserId == userId) return group;
    final membership = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(groupId) & t.userId.equals(userId),
    );
    if (membership == null) {
      throw NotAuthorizedException(
        reason: AuthenticationFailureReason.insufficientAccess,
      );
    }
    return group;
  }

  Future<String> _newInviteCode(Session session) async {
    const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random.secure();
    for (var attempt = 0; attempt < 10; attempt++) {
      final buffer = StringBuffer();
      for (var i = 0; i < 8; i++) {
        buffer.write(alphabet[random.nextInt(alphabet.length)]);
      }
      final candidate = buffer.toString();
      final existing = await SpendGroup.db.findFirstRow(
        session,
        where: (t) => t.inviteCode.equals(candidate),
      );
      if (existing == null) return candidate;
    }
    return base64Url
        .encode(List.generate(6, (_) => random.nextInt(256)))
        .replaceAll('=', '')
        .toUpperCase();
  }
}
