import 'package:demo_server/src/finance/services/finance_service.dart';
import 'package:demo_server/src/finance/services/rate_limiter.dart';
import 'package:demo_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  group('Given computeMinimumSettlements', () {
    test(
      'when 4 people split 2000 equally with unequal payers then produces exact minimal transfers',
      () {
        final balances = [
          MemberBalance(memberId: 1, displayName: 'A', netMinor: 50000),
          MemberBalance(memberId: 2, displayName: 'B', netMinor: 0),
          MemberBalance(memberId: 3, displayName: 'C', netMinor: -20000),
          MemberBalance(memberId: 4, displayName: 'D', netMinor: -30000),
        ];

        final sum = balances.fold<int>(0, (s, b) => s + b.netMinor);
        expect(sum, 0);

        final settlements = computeMinimumSettlements(balances);
        expect(settlements, hasLength(2));
        expect(settlements[0].fromMemberId, 4);
        expect(settlements[0].toMemberId, 1);
        expect(settlements[0].amountMinor, 30000);
        expect(settlements[1].fromMemberId, 3);
        expect(settlements[1].toMemberId, 1);
        expect(settlements[1].amountMinor, 20000);
      },
    );
  });

  group('Given RateLimiter', () {
    test(
      'when requests exceed maxRequests within window then throws ArgumentError',
      () {
        final user = UuidValue.fromString(
          '33333333-3333-4333-8333-333333333333',
        );
        for (var i = 0; i < 3; i++) {
          RateLimiter.check(user, 'test.action', maxRequests: 3);
        }
        expect(
          () => RateLimiter.check(user, 'test.action', maxRequests: 3),
          throwsArgumentError,
        );
      },
    );
  });

  withServerpod(
    'Given authenticated SpendWise endpoints',
    (sessionBuilder, endpoints) {
      final userA = '11111111-1111-4111-8111-111111111111';
      final userB = '22222222-2222-4222-8222-222222222222';
      final userC = '33333333-3333-4333-8333-333333333333';

      final authA = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          userA,
          {},
        ),
      );
      final authB = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          userB,
          {},
        ),
      );
      final authC = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          userC,
          {},
        ),
      );
      final unauthed = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.unauthenticated(),
      );

      test('when unauthenticated then protected endpoints throw', () async {
        await expectLater(
          endpoints.profile.dashboard(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.debt.summary(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });

      test(
        'when logging income, expense, transfer, and update then wallet balances and id are accurate',
        () async {
          final wallets = await endpoints.profile.wallets(authA);
          final mainWallet = wallets.first;
          final cashWallet = await endpoints.profile.createWallet(
            authA,
            name: 'Cash',
            type: WalletType.cash,
            balanceMinor: 0,
            isDefault: false,
          );

          await endpoints.transaction.create(
            authA,
            amountMinor: 500000,
            description: 'Monthly allowance',
            type: TransactionType.income,
            walletId: mainWallet.id,
          );

          final expense = await endpoints.transaction.create(
            authA,
            amountMinor: 120000,
            description: 'Hostel mess',
            type: TransactionType.expense,
            walletId: mainWallet.id,
          );

          await endpoints.transaction.create(
            authA,
            amountMinor: 100000,
            description: 'ATM withdrawal',
            type: TransactionType.transfer,
            walletId: mainWallet.id,
            toWalletId: cashWallet.id,
          );

          final updated = await endpoints.transaction.update(
            authA,
            transactionId: expense.id!,
            amountMinor: 150000,
            description: 'Hostel mess + snacks',
          );

          expect(updated.id, expense.id);
          expect(updated.createdAt, expense.createdAt);

          final updatedWallets = await endpoints.profile.wallets(authA);
          final mainAfter = updatedWallets.firstWhere(
            (w) => w.id == mainWallet.id,
          );
          final cashAfter = updatedWallets.firstWhere(
            (w) => w.id == cashWallet.id,
          );

          // 500000 income - 150000 updated expense - 100000 transfer = 250000
          expect(mainAfter.balanceMinor, 250000);
          expect(cashAfter.balanceMinor, 100000);

          final dash = await endpoints.profile.dashboard(authA);
          // Transfer must not inflate income or expense
          expect(dash.monthIncomeMinor, 500000);
          expect(dash.monthExpenseMinor, 150000);
          expect(dash.totalBalanceMinor, 350000);
        },
      );

      test(
        'when recording Udhar lent, borrowed, and partial repayments then balances and overpayment guard work',
        () async {
          final lent = await endpoints.debt.create(
            authA,
            personName: 'Rahul',
            direction: DebtDirection.lent,
            principalMinor: 100000,
            reason: 'Canteen split',
          );
          final afterRepay = await endpoints.debt.recordRepayment(
            authA,
            debtId: lent.id!,
            amountMinor: 30000,
            note: 'UPI partial',
          );
          expect(afterRepay.repaidMinor, 30000);
          expect(afterRepay.status, DebtStatus.partial);

          // Overpayment must fail
          await expectLater(
            endpoints.debt.recordRepayment(
              authA,
              debtId: lent.id!,
              amountMinor: 80000,
            ),
            throwsArgumentError,
          );

          // Separate borrowed record for same person must not be silently netted
          final borrowed = await endpoints.debt.create(
            authA,
            personName: 'Rahul',
            direction: DebtDirection.borrowed,
            principalMinor: 50000,
            reason: 'Bus ticket',
          );
          await endpoints.debt.recordRepayment(
            authA,
            debtId: borrowed.id!,
            amountMinor: 20000,
          );

          final summary = await endpoints.debt.summary(authA);
          expect(summary.receivableMinor, 70000);
          expect(summary.payableMinor, 30000);

          // User B cannot see User A's debts
          final summaryB = await endpoints.debt.summary(authB);
          expect(summaryB.receivableMinor, 0);
          expect(summaryB.payableMinor, 0);
        },
      );

      test(
        'when a group member updates their profile name then group balances use the current name',
        () async {
          final initialProfile = await endpoints.profile.getOrCreate(authC);
          expect(initialProfile.displayName, 'Student');

          var detail = await endpoints.group.createGroup(
            authC,
            name: 'Profile name sync',
          );
          detail = await endpoints.group.addMember(
            authC,
            groupId: detail.group.id!,
            displayName: 'Guest',
          );
          final ownerId = detail.members.first.id!;
          final guestId = detail.members.last.id!;

          await endpoints.profile.update(
            authC,
            displayName: 'Mina Patel',
          );
          detail = await endpoints.group.getGroup(authC, detail.group.id!);

          expect(
            detail.members
                .firstWhere((member) => member.id == ownerId)
                .displayName,
            'Mina Patel',
          );
          expect(
            detail.members
                .firstWhere((member) => member.id == guestId)
                .displayName,
            'Guest',
          );
          expect(
            detail.balances
                .firstWhere((balance) => balance.memberId == ownerId)
                .displayName,
            'Mina Patel',
          );
        },
      );

      test(
        'when splitting group expense among 4 members then balances sum to zero and settlements match',
        () async {
          var detail = await endpoints.group.createGroup(
            authA,
            name: 'Hostel Room 204',
          );
          detail = await endpoints.group.addMember(
            authA,
            groupId: detail.group.id!,
            displayName: 'B',
          );
          detail = await endpoints.group.addMember(
            authA,
            groupId: detail.group.id!,
            displayName: 'C',
          );
          detail = await endpoints.group.addMember(
            authA,
            groupId: detail.group.id!,
            displayName: 'D',
          );

          final mA = detail.members[0].id!;
          final mB = detail.members[1].id!;
          final mC = detail.members[2].id!;
          final mD = detail.members[3].id!;

          await endpoints.group.addExpense(
            authA,
            groupId: detail.group.id!,
            paidByMemberId: mA,
            description: 'Dinner',
            amountMinor: 100000,
          );
          await endpoints.group.addExpense(
            authA,
            groupId: detail.group.id!,
            paidByMemberId: mB,
            description: 'Snacks',
            amountMinor: 50000,
          );
          await endpoints.group.addExpense(
            authA,
            groupId: detail.group.id!,
            paidByMemberId: mC,
            description: 'Cab',
            amountMinor: 30000,
          );
          detail = await endpoints.group.addExpense(
            authA,
            groupId: detail.group.id!,
            paidByMemberId: mD,
            description: 'Water',
            amountMinor: 20000,
          );

          final netSum = detail.balances.fold<int>(0, (s, b) => s + b.netMinor);
          expect(netSum, 0);
          expect(
            detail.balances.firstWhere((b) => b.memberId == mA).netMinor,
            50000,
          );
          expect(
            detail.balances.firstWhere((b) => b.memberId == mB).netMinor,
            0,
          );
          expect(
            detail.balances.firstWhere((b) => b.memberId == mC).netMinor,
            -20000,
          );
          expect(
            detail.balances.firstWhere((b) => b.memberId == mD).netMinor,
            -30000,
          );
          expect(detail.suggestedSettlements, hasLength(2));
        },
      );

      test(
        'when adding custom shares for selected members then balances reflect those shares',
        () async {
          var detail = await endpoints.group.createGroup(
            authA,
            name: 'Custom split test',
          );
          detail = await endpoints.group.addMember(
            authA,
            groupId: detail.group.id!,
            displayName: 'B',
          );
          detail = await endpoints.group.addMember(
            authA,
            groupId: detail.group.id!,
            displayName: 'C',
          );

          final memberA = detail.members[0].id!;
          final memberB = detail.members[1].id!;
          final memberC = detail.members[2].id!;
          detail = await endpoints.group.addExpense(
            authA,
            groupId: detail.group.id!,
            paidByMemberId: memberA,
            description: 'Custom shared bill',
            amountMinor: 1001,
            participantMemberIds: [memberA, memberB],
            customShares: {memberA: 251, memberB: 750},
          );

          expect(
            detail.balances.firstWhere((b) => b.memberId == memberA).netMinor,
            750,
          );
          expect(
            detail.balances.firstWhere((b) => b.memberId == memberB).netMinor,
            -750,
          );
          expect(
            detail.balances.firstWhere((b) => b.memberId == memberC).netMinor,
            0,
          );
          expect(detail.suggestedSettlements, hasLength(1));
          expect(detail.suggestedSettlements.single.amountMinor, 750);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
