/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:demo_server/src/generated/finance/models/app_notification.dart'
    as _i0vvytd1;
import 'package:demo_server/src/generated/finance/models/budget.dart'
    as _i0rpgwf0;
import 'package:demo_server/src/generated/finance/models/budget_status.dart'
    as _idfbct6m;
import 'package:demo_server/src/generated/finance/models/chat_message.dart'
    as _ijkld7py;
import 'package:demo_server/src/generated/finance/models/debt_record.dart'
    as _ipsswgtw;
import 'package:demo_server/src/generated/finance/models/debt_repayment.dart'
    as _isa6exmg;
import 'package:demo_server/src/generated/finance/models/expense_category.dart'
    as _i85ydip5;
import 'package:demo_server/src/generated/finance/models/financial_insight.dart'
    as _i2sz0mi8;
import 'package:demo_server/src/generated/finance/models/person_debt_profile.dart'
    as _iwi5syd0;
import 'package:demo_server/src/generated/finance/models/recurring_bill.dart'
    as _iz434y8k;
import 'package:demo_server/src/generated/finance/models/savings_goal.dart'
    as _i8m3kf5k;
import 'package:demo_server/src/generated/finance/models/spend_group.dart'
    as _iroc9q8x;
import 'package:demo_server/src/generated/finance/models/spend_transaction.dart'
    as _iv1jzxep;
import 'package:demo_server/src/generated/finance/models/subscription.dart'
    as _iipvtvfz;
import 'package:demo_server/src/generated/finance/models/upcoming_bill.dart'
    as _ip9hcggf;
import 'package:demo_server/src/generated/finance/models/wallet.dart'
    as _ickfga60;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'finance/models/ai_chat_reply.dart' as _ilk9zpm7;
import 'finance/models/app_notification.dart' as _ipbuhpfy;
import 'finance/models/bill_frequency.dart' as _iqmvhxnw;
import 'finance/models/budget.dart' as _ic3lps5y;
import 'finance/models/budget_status.dart' as _inrc2rgc;
import 'finance/models/cash_flow_forecast.dart' as _i8ul079z;
import 'finance/models/category_kind.dart' as _i1jwbpr8;
import 'finance/models/category_spend.dart' as _ihn49cad;
import 'finance/models/chat_message.dart' as _ihvx3h1q;
import 'finance/models/chat_role.dart' as _ifnqnot5;
import 'finance/models/daily_spend.dart' as _i8v6vebl;
import 'finance/models/dashboard_summary.dart' as _ixcjod4i;
import 'finance/models/debt_direction.dart' as _iqvyg39x;
import 'finance/models/debt_record.dart' as _i5sw6ehe;
import 'finance/models/debt_repayment.dart' as _i7o2sd5s;
import 'finance/models/debt_status.dart' as _i82dil2b;
import 'finance/models/debt_summary.dart' as _inr86n81;
import 'finance/models/expense_category.dart' as _iual0qo5;
import 'finance/models/expense_share.dart' as _ifyheq0x;
import 'finance/models/financial_insight.dart' as _itkmsc6o;
import 'finance/models/goal_status.dart' as _i3dv145q;
import 'finance/models/group_detail.dart' as _i8ju8uxq;
import 'finance/models/group_member.dart' as _ikmvnfwu;
import 'finance/models/group_settlement.dart' as _il21dl0g;
import 'finance/models/insight_severity.dart' as _i402ebgi;
import 'finance/models/member_balance.dart' as _i537of8r;
import 'finance/models/monthly_analytics.dart' as _i0eagm1a;
import 'finance/models/notification_type.dart' as _iru8tzx4;
import 'finance/models/person_debt_profile.dart' as _i0fczour;
import 'finance/models/receipt_scan_result.dart' as _i24ksg05;
import 'finance/models/recurring_bill.dart' as _ii9oekll;
import 'finance/models/safe_to_spend.dart' as _irvwkrr4;
import 'finance/models/savings_goal.dart' as _i3fll8d9;
import 'finance/models/shared_expense.dart' as _iv3npc14;
import 'finance/models/spend_group.dart' as _iabc21jg;
import 'finance/models/spend_transaction.dart' as _ipcvnrh9;
import 'finance/models/split_type.dart' as _imkqfs8m;
import 'finance/models/subscription.dart' as _iv3yzu9s;
import 'finance/models/subscription_status.dart' as _iafltfyw;
import 'finance/models/suggested_settlement.dart' as _i8uqozfo;
import 'finance/models/transaction_type.dart' as _ihu5pyd8;
import 'finance/models/upcoming_bill.dart' as _i6y3yzhq;
import 'finance/models/user_profile.dart' as _ijgur7x1;
import 'finance/models/wallet.dart' as _iwv2s1wg;
import 'finance/models/wallet_type.dart' as _iueee57s;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'finance/models/ai_chat_reply.dart';
export 'finance/models/app_notification.dart';
export 'finance/models/bill_frequency.dart';
export 'finance/models/budget.dart';
export 'finance/models/budget_status.dart';
export 'finance/models/cash_flow_forecast.dart';
export 'finance/models/category_kind.dart';
export 'finance/models/category_spend.dart';
export 'finance/models/chat_message.dart';
export 'finance/models/chat_role.dart';
export 'finance/models/daily_spend.dart';
export 'finance/models/dashboard_summary.dart';
export 'finance/models/debt_direction.dart';
export 'finance/models/debt_record.dart';
export 'finance/models/debt_repayment.dart';
export 'finance/models/debt_status.dart';
export 'finance/models/debt_summary.dart';
export 'finance/models/expense_category.dart';
export 'finance/models/expense_share.dart';
export 'finance/models/financial_insight.dart';
export 'finance/models/goal_status.dart';
export 'finance/models/group_detail.dart';
export 'finance/models/group_member.dart';
export 'finance/models/group_settlement.dart';
export 'finance/models/insight_severity.dart';
export 'finance/models/member_balance.dart';
export 'finance/models/monthly_analytics.dart';
export 'finance/models/notification_type.dart';
export 'finance/models/person_debt_profile.dart';
export 'finance/models/receipt_scan_result.dart';
export 'finance/models/recurring_bill.dart';
export 'finance/models/safe_to_spend.dart';
export 'finance/models/savings_goal.dart';
export 'finance/models/shared_expense.dart';
export 'finance/models/spend_group.dart';
export 'finance/models/spend_transaction.dart';
export 'finance/models/split_type.dart';
export 'finance/models/subscription.dart';
export 'finance/models/subscription_status.dart';
export 'finance/models/suggested_settlement.dart';
export 'finance/models/transaction_type.dart';
export 'finance/models/upcoming_bill.dart';
export 'finance/models/user_profile.dart';
export 'finance/models/wallet.dart';
export 'finance/models/wallet_type.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ilk9zpm7.AiChatReply>,
          _is.getType<_ipbuhpfy.AppNotification>,
          _is.getType<_iqmvhxnw.BillFrequency>,
          _is.getType<_ic3lps5y.Budget>,
          _is.getType<_inrc2rgc.BudgetStatus>,
          _is.getType<_i8ul079z.CashFlowForecast>,
          _is.getType<_i1jwbpr8.CategoryKind>,
          _is.getType<_ihn49cad.CategorySpend>,
          _is.getType<_ihvx3h1q.ChatMessage>,
          _is.getType<_ifnqnot5.ChatRole>,
          _is.getType<_i8v6vebl.DailySpend>,
          _is.getType<_ixcjod4i.DashboardSummary>,
          _is.getType<_iqvyg39x.DebtDirection>,
          _is.getType<_i5sw6ehe.DebtRecord>,
          _is.getType<_i7o2sd5s.DebtRepayment>,
          _is.getType<_i82dil2b.DebtStatus>,
          _is.getType<_inr86n81.DebtSummary>,
          _is.getType<_iual0qo5.ExpenseCategory>,
          _is.getType<_ifyheq0x.ExpenseShare>,
          _is.getType<_itkmsc6o.FinancialInsight>,
          _is.getType<_i3dv145q.GoalStatus>,
          _is.getType<_i8ju8uxq.GroupDetail>,
          _is.getType<_ikmvnfwu.GroupMember>,
          _is.getType<_il21dl0g.GroupSettlement>,
          _is.getType<_i402ebgi.InsightSeverity>,
          _is.getType<_i537of8r.MemberBalance>,
          _is.getType<_i0eagm1a.MonthlyAnalytics>,
          _is.getType<_iru8tzx4.NotificationType>,
          _is.getType<_i0fczour.PersonDebtProfile>,
          _is.getType<_i24ksg05.ReceiptScanResult>,
          _is.getType<_ii9oekll.RecurringBill>,
          _is.getType<_irvwkrr4.SafeToSpend>,
          _is.getType<_i3fll8d9.SavingsGoal>,
          _is.getType<_iv3npc14.SharedExpense>,
          _is.getType<_iabc21jg.SpendGroup>,
          _is.getType<_ipcvnrh9.SpendTransaction>,
          _is.getType<_imkqfs8m.SplitType>,
          _is.getType<_iv3yzu9s.Subscription>,
          _is.getType<_iafltfyw.SubscriptionStatus>,
          _is.getType<_i8uqozfo.SuggestedSettlement>,
          _is.getType<_ihu5pyd8.TransactionType>,
          _is.getType<_i6y3yzhq.UpcomingBill>,
          _is.getType<_ijgur7x1.UserProfile>,
          _is.getType<_iwv2s1wg.Wallet>,
          _is.getType<_iueee57s.WalletType>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ilk9zpm7.AiChatReply?>,
          _is.getType<_ipbuhpfy.AppNotification?>,
          _is.getType<_iqmvhxnw.BillFrequency?>,
          _is.getType<_ic3lps5y.Budget?>,
          _is.getType<_inrc2rgc.BudgetStatus?>,
          _is.getType<_i8ul079z.CashFlowForecast?>,
          _is.getType<_i1jwbpr8.CategoryKind?>,
          _is.getType<_ihn49cad.CategorySpend?>,
          _is.getType<_ihvx3h1q.ChatMessage?>,
          _is.getType<_ifnqnot5.ChatRole?>,
          _is.getType<_i8v6vebl.DailySpend?>,
          _is.getType<_ixcjod4i.DashboardSummary?>,
          _is.getType<_iqvyg39x.DebtDirection?>,
          _is.getType<_i5sw6ehe.DebtRecord?>,
          _is.getType<_i7o2sd5s.DebtRepayment?>,
          _is.getType<_i82dil2b.DebtStatus?>,
          _is.getType<_inr86n81.DebtSummary?>,
          _is.getType<_iual0qo5.ExpenseCategory?>,
          _is.getType<_ifyheq0x.ExpenseShare?>,
          _is.getType<_itkmsc6o.FinancialInsight?>,
          _is.getType<_i3dv145q.GoalStatus?>,
          _is.getType<_i8ju8uxq.GroupDetail?>,
          _is.getType<_ikmvnfwu.GroupMember?>,
          _is.getType<_il21dl0g.GroupSettlement?>,
          _is.getType<_i402ebgi.InsightSeverity?>,
          _is.getType<_i537of8r.MemberBalance?>,
          _is.getType<_i0eagm1a.MonthlyAnalytics?>,
          _is.getType<_iru8tzx4.NotificationType?>,
          _is.getType<_i0fczour.PersonDebtProfile?>,
          _is.getType<_i24ksg05.ReceiptScanResult?>,
          _is.getType<_ii9oekll.RecurringBill?>,
          _is.getType<_irvwkrr4.SafeToSpend?>,
          _is.getType<_i3fll8d9.SavingsGoal?>,
          _is.getType<_iv3npc14.SharedExpense?>,
          _is.getType<_iabc21jg.SpendGroup?>,
          _is.getType<_ipcvnrh9.SpendTransaction?>,
          _is.getType<_imkqfs8m.SplitType?>,
          _is.getType<_iv3yzu9s.Subscription?>,
          _is.getType<_iafltfyw.SubscriptionStatus?>,
          _is.getType<_i8uqozfo.SuggestedSettlement?>,
          _is.getType<_ihu5pyd8.TransactionType?>,
          _is.getType<_i6y3yzhq.UpcomingBill?>,
          _is.getType<_ijgur7x1.UserProfile?>,
          _is.getType<_iwv2s1wg.Wallet?>,
          _is.getType<_iueee57s.WalletType?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<String>>,
          _is.getType<List<_ihn49cad.CategorySpend>>,
          _is.getType<List<_ikmvnfwu.GroupMember>>,
          _is.getType<List<_iv3npc14.SharedExpense>>,
          _is.getType<List<_il21dl0g.GroupSettlement>>,
          _is.getType<List<_i537of8r.MemberBalance>>,
          _is.getType<List<_i8uqozfo.SuggestedSettlement>>,
          _is.getType<List<_i8v6vebl.DailySpend>>,
          _is.getType<List<_i5sw6ehe.DebtRecord>>,
          _is.getType<List<_ijkld7py.ChatMessage>>,
          _is.getType<List<_i2sz0mi8.FinancialInsight>>,
          _is.getType<List<_iz434y8k.RecurringBill>>,
          _is.getType<List<_ip9hcggf.UpcomingBill>>,
          _is.getType<List<_i0rpgwf0.Budget>>,
          _is.getType<List<_idfbct6m.BudgetStatus>>,
          _is.getType<List<_i85ydip5.ExpenseCategory>>,
          _is.getType<List<_ipsswgtw.DebtRecord>>,
          _is.getType<List<_iwi5syd0.PersonDebtProfile>>,
          _is.getType<List<_isa6exmg.DebtRepayment>>,
          _is.getType<List<_i8m3kf5k.SavingsGoal>>,
          _is.getType<List<_iroc9q8x.SpendGroup>>,
          _is.getType<List<int>>,
          _is.getType<List<int>?>,
          _is.getType<Map<int, int>>,
          _is.getType<Map<int, int>?>,
          _is.getType<List<_i0vvytd1.AppNotification>>,
          _is.getType<List<_ickfga60.Wallet>>,
          _is.getType<List<_iipvtvfz.Subscription>>,
          _is.getType<List<_iv1jzxep.SpendTransaction>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AiChatReply',
          'AppNotification',
          'BillFrequency',
          'Budget',
          'BudgetStatus',
          'CashFlowForecast',
          'CategoryKind',
          'CategorySpend',
          'ChatMessage',
          'ChatRole',
          'DailySpend',
          'DashboardSummary',
          'DebtDirection',
          'DebtRecord',
          'DebtRepayment',
          'DebtStatus',
          'DebtSummary',
          'ExpenseCategory',
          'ExpenseShare',
          'FinancialInsight',
          'GoalStatus',
          'GroupDetail',
          'GroupMember',
          'GroupSettlement',
          'InsightSeverity',
          'MemberBalance',
          'MonthlyAnalytics',
          'NotificationType',
          'PersonDebtProfile',
          'ReceiptScanResult',
          'RecurringBill',
          'SafeToSpend',
          'SavingsGoal',
          'SharedExpense',
          'SpendGroup',
          'SpendTransaction',
          'SplitType',
          'Subscription',
          'SubscriptionStatus',
          'SuggestedSettlement',
          'TransactionType',
          'UpcomingBill',
          'UserProfile',
          'Wallet',
          'WalletType',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_notification',
      dartName: 'AppNotification',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationType',
          columnDefault: '\'system\'',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'notification_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'budget',
      dartName: 'Budget',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'categoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'monthKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'limitMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'budget_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'monthKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'categoryId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          nullsDistinct: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'chat_message',
      dartName: 'ChatMessage',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ChatRole',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'chat_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'debt_record',
      dartName: 'DebtRecord',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'personName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'personPhone',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'direction',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DebtDirection',
        ),
        _isp.ColumnDefinition(
          name: 'principalMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'repaidMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'dueDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DebtStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'debt_record_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'debt_repayment',
      dartName: 'DebtRepayment',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'debtId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'paidAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'debt_repayment_user_debt_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'debtId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expense_category',
      dartName: 'ExpenseCategory',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'icon',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'category\'',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'#146B4A\'',
        ),
        _isp.ColumnDefinition(
          name: 'monthlyLimitMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CategoryKind',
          columnDefault: '\'expense\'',
        ),
        _isp.ColumnDefinition(
          name: 'isDefault',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'category_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expense_share',
      dartName: 'ExpenseShare',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'expenseId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'memberId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isSettled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'share_expense_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expenseId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'financial_insight',
      dartName: 'FinancialInsight',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InsightSeverity',
          columnDefault: '\'info\'',
        ),
        _isp.ColumnDefinition(
          name: 'isDismissed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'insight_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'group_member',
      dartName: 'GroupMember',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isOwner',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'member_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'group_settlement',
      dartName: 'GroupSettlement',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromMemberId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'toMemberId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'settlement_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recurring_bill',
      dartName: 'RecurringBill',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'dueDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'frequency',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BillFrequency',
          columnDefault: '\'monthly\'',
        ),
        _isp.ColumnDefinition(
          name: 'reminderDaysBefore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '3',
        ),
        _isp.ColumnDefinition(
          name: 'isPaid',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'lastPaidAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'bill_user_due_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'dueDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'savings_goal',
      dartName: 'SavingsGoal',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'savedMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'targetDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:GoalStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'emoji',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'target\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'goal_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'shared_expense',
      dartName: 'SharedExpense',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'paidByMemberId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'splitType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SplitType',
          columnDefault: '\'equal\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'shared_expense_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'spend_group',
      dartName: 'SpendGroup',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inviteCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'spend_group__inviteCode__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inviteCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'spend_transaction',
      dartName: 'SpendTransaction',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'walletId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'toWalletId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'categoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionType',
          columnDefault: '\'expense\'',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'merchant',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'receiptUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'transaction_user_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'occurredAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'transaction_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'categoryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'subscription',
      dartName: 'Subscription',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nextBillingDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'frequency',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BillFrequency',
          columnDefault: '\'monthly\'',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SubscriptionStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'subscription_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Student\'',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'college',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'monthlyIncomeMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'currencyCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'INR\'',
        ),
        _isp.ColumnDefinition(
          name: 'onboardingComplete',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'financialGoal',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'riskTolerance',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'balanced\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile__userId__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'wallet',
      dartName: 'Wallet',
      schema: 'public',
      module: 'demo',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:WalletType',
          columnDefault: '\'cash\'',
        ),
        _isp.ColumnDefinition(
          name: 'balanceMinor',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isDefault',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'wallet_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ilk9zpm7.AiChatReply) {
      return _ilk9zpm7.AiChatReply.fromJson(data) as T;
    }
    if (t == _ipbuhpfy.AppNotification) {
      return _ipbuhpfy.AppNotification.fromJson(data) as T;
    }
    if (t == _iqmvhxnw.BillFrequency) {
      return _iqmvhxnw.BillFrequency.fromJson(data) as T;
    }
    if (t == _ic3lps5y.Budget) {
      return _ic3lps5y.Budget.fromJson(data) as T;
    }
    if (t == _inrc2rgc.BudgetStatus) {
      return _inrc2rgc.BudgetStatus.fromJson(data) as T;
    }
    if (t == _i8ul079z.CashFlowForecast) {
      return _i8ul079z.CashFlowForecast.fromJson(data) as T;
    }
    if (t == _i1jwbpr8.CategoryKind) {
      return _i1jwbpr8.CategoryKind.fromJson(data) as T;
    }
    if (t == _ihn49cad.CategorySpend) {
      return _ihn49cad.CategorySpend.fromJson(data) as T;
    }
    if (t == _ihvx3h1q.ChatMessage) {
      return _ihvx3h1q.ChatMessage.fromJson(data) as T;
    }
    if (t == _ifnqnot5.ChatRole) {
      return _ifnqnot5.ChatRole.fromJson(data) as T;
    }
    if (t == _i8v6vebl.DailySpend) {
      return _i8v6vebl.DailySpend.fromJson(data) as T;
    }
    if (t == _ixcjod4i.DashboardSummary) {
      return _ixcjod4i.DashboardSummary.fromJson(data) as T;
    }
    if (t == _iqvyg39x.DebtDirection) {
      return _iqvyg39x.DebtDirection.fromJson(data) as T;
    }
    if (t == _i5sw6ehe.DebtRecord) {
      return _i5sw6ehe.DebtRecord.fromJson(data) as T;
    }
    if (t == _i7o2sd5s.DebtRepayment) {
      return _i7o2sd5s.DebtRepayment.fromJson(data) as T;
    }
    if (t == _i82dil2b.DebtStatus) {
      return _i82dil2b.DebtStatus.fromJson(data) as T;
    }
    if (t == _inr86n81.DebtSummary) {
      return _inr86n81.DebtSummary.fromJson(data) as T;
    }
    if (t == _iual0qo5.ExpenseCategory) {
      return _iual0qo5.ExpenseCategory.fromJson(data) as T;
    }
    if (t == _ifyheq0x.ExpenseShare) {
      return _ifyheq0x.ExpenseShare.fromJson(data) as T;
    }
    if (t == _itkmsc6o.FinancialInsight) {
      return _itkmsc6o.FinancialInsight.fromJson(data) as T;
    }
    if (t == _i3dv145q.GoalStatus) {
      return _i3dv145q.GoalStatus.fromJson(data) as T;
    }
    if (t == _i8ju8uxq.GroupDetail) {
      return _i8ju8uxq.GroupDetail.fromJson(data) as T;
    }
    if (t == _ikmvnfwu.GroupMember) {
      return _ikmvnfwu.GroupMember.fromJson(data) as T;
    }
    if (t == _il21dl0g.GroupSettlement) {
      return _il21dl0g.GroupSettlement.fromJson(data) as T;
    }
    if (t == _i402ebgi.InsightSeverity) {
      return _i402ebgi.InsightSeverity.fromJson(data) as T;
    }
    if (t == _i537of8r.MemberBalance) {
      return _i537of8r.MemberBalance.fromJson(data) as T;
    }
    if (t == _i0eagm1a.MonthlyAnalytics) {
      return _i0eagm1a.MonthlyAnalytics.fromJson(data) as T;
    }
    if (t == _iru8tzx4.NotificationType) {
      return _iru8tzx4.NotificationType.fromJson(data) as T;
    }
    if (t == _i0fczour.PersonDebtProfile) {
      return _i0fczour.PersonDebtProfile.fromJson(data) as T;
    }
    if (t == _i24ksg05.ReceiptScanResult) {
      return _i24ksg05.ReceiptScanResult.fromJson(data) as T;
    }
    if (t == _ii9oekll.RecurringBill) {
      return _ii9oekll.RecurringBill.fromJson(data) as T;
    }
    if (t == _irvwkrr4.SafeToSpend) {
      return _irvwkrr4.SafeToSpend.fromJson(data) as T;
    }
    if (t == _i3fll8d9.SavingsGoal) {
      return _i3fll8d9.SavingsGoal.fromJson(data) as T;
    }
    if (t == _iv3npc14.SharedExpense) {
      return _iv3npc14.SharedExpense.fromJson(data) as T;
    }
    if (t == _iabc21jg.SpendGroup) {
      return _iabc21jg.SpendGroup.fromJson(data) as T;
    }
    if (t == _ipcvnrh9.SpendTransaction) {
      return _ipcvnrh9.SpendTransaction.fromJson(data) as T;
    }
    if (t == _imkqfs8m.SplitType) {
      return _imkqfs8m.SplitType.fromJson(data) as T;
    }
    if (t == _iv3yzu9s.Subscription) {
      return _iv3yzu9s.Subscription.fromJson(data) as T;
    }
    if (t == _iafltfyw.SubscriptionStatus) {
      return _iafltfyw.SubscriptionStatus.fromJson(data) as T;
    }
    if (t == _i8uqozfo.SuggestedSettlement) {
      return _i8uqozfo.SuggestedSettlement.fromJson(data) as T;
    }
    if (t == _ihu5pyd8.TransactionType) {
      return _ihu5pyd8.TransactionType.fromJson(data) as T;
    }
    if (t == _i6y3yzhq.UpcomingBill) {
      return _i6y3yzhq.UpcomingBill.fromJson(data) as T;
    }
    if (t == _ijgur7x1.UserProfile) {
      return _ijgur7x1.UserProfile.fromJson(data) as T;
    }
    if (t == _iwv2s1wg.Wallet) {
      return _iwv2s1wg.Wallet.fromJson(data) as T;
    }
    if (t == _iueee57s.WalletType) {
      return _iueee57s.WalletType.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_ilk9zpm7.AiChatReply?>()) {
      return (data != null ? _ilk9zpm7.AiChatReply.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipbuhpfy.AppNotification?>()) {
      return (data != null ? _ipbuhpfy.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqmvhxnw.BillFrequency?>()) {
      return (data != null ? _iqmvhxnw.BillFrequency.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic3lps5y.Budget?>()) {
      return (data != null ? _ic3lps5y.Budget.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inrc2rgc.BudgetStatus?>()) {
      return (data != null ? _inrc2rgc.BudgetStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8ul079z.CashFlowForecast?>()) {
      return (data != null ? _i8ul079z.CashFlowForecast.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1jwbpr8.CategoryKind?>()) {
      return (data != null ? _i1jwbpr8.CategoryKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihn49cad.CategorySpend?>()) {
      return (data != null ? _ihn49cad.CategorySpend.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihvx3h1q.ChatMessage?>()) {
      return (data != null ? _ihvx3h1q.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifnqnot5.ChatRole?>()) {
      return (data != null ? _ifnqnot5.ChatRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8v6vebl.DailySpend?>()) {
      return (data != null ? _i8v6vebl.DailySpend.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixcjod4i.DashboardSummary?>()) {
      return (data != null ? _ixcjod4i.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqvyg39x.DebtDirection?>()) {
      return (data != null ? _iqvyg39x.DebtDirection.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5sw6ehe.DebtRecord?>()) {
      return (data != null ? _i5sw6ehe.DebtRecord.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7o2sd5s.DebtRepayment?>()) {
      return (data != null ? _i7o2sd5s.DebtRepayment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i82dil2b.DebtStatus?>()) {
      return (data != null ? _i82dil2b.DebtStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inr86n81.DebtSummary?>()) {
      return (data != null ? _inr86n81.DebtSummary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iual0qo5.ExpenseCategory?>()) {
      return (data != null ? _iual0qo5.ExpenseCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifyheq0x.ExpenseShare?>()) {
      return (data != null ? _ifyheq0x.ExpenseShare.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itkmsc6o.FinancialInsight?>()) {
      return (data != null ? _itkmsc6o.FinancialInsight.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3dv145q.GoalStatus?>()) {
      return (data != null ? _i3dv145q.GoalStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8ju8uxq.GroupDetail?>()) {
      return (data != null ? _i8ju8uxq.GroupDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikmvnfwu.GroupMember?>()) {
      return (data != null ? _ikmvnfwu.GroupMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_il21dl0g.GroupSettlement?>()) {
      return (data != null ? _il21dl0g.GroupSettlement.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i402ebgi.InsightSeverity?>()) {
      return (data != null ? _i402ebgi.InsightSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i537of8r.MemberBalance?>()) {
      return (data != null ? _i537of8r.MemberBalance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0eagm1a.MonthlyAnalytics?>()) {
      return (data != null ? _i0eagm1a.MonthlyAnalytics.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iru8tzx4.NotificationType?>()) {
      return (data != null ? _iru8tzx4.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0fczour.PersonDebtProfile?>()) {
      return (data != null ? _i0fczour.PersonDebtProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i24ksg05.ReceiptScanResult?>()) {
      return (data != null ? _i24ksg05.ReceiptScanResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ii9oekll.RecurringBill?>()) {
      return (data != null ? _ii9oekll.RecurringBill.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irvwkrr4.SafeToSpend?>()) {
      return (data != null ? _irvwkrr4.SafeToSpend.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3fll8d9.SavingsGoal?>()) {
      return (data != null ? _i3fll8d9.SavingsGoal.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv3npc14.SharedExpense?>()) {
      return (data != null ? _iv3npc14.SharedExpense.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iabc21jg.SpendGroup?>()) {
      return (data != null ? _iabc21jg.SpendGroup.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipcvnrh9.SpendTransaction?>()) {
      return (data != null ? _ipcvnrh9.SpendTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imkqfs8m.SplitType?>()) {
      return (data != null ? _imkqfs8m.SplitType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv3yzu9s.Subscription?>()) {
      return (data != null ? _iv3yzu9s.Subscription.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iafltfyw.SubscriptionStatus?>()) {
      return (data != null ? _iafltfyw.SubscriptionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8uqozfo.SuggestedSettlement?>()) {
      return (data != null
              ? _i8uqozfo.SuggestedSettlement.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihu5pyd8.TransactionType?>()) {
      return (data != null ? _ihu5pyd8.TransactionType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6y3yzhq.UpcomingBill?>()) {
      return (data != null ? _i6y3yzhq.UpcomingBill.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijgur7x1.UserProfile?>()) {
      return (data != null ? _ijgur7x1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwv2s1wg.Wallet?>()) {
      return (data != null ? _iwv2s1wg.Wallet.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iueee57s.WalletType?>()) {
      return (data != null ? _iueee57s.WalletType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ihn49cad.CategorySpend>) {
      return (data as List)
              .map((e) => deserialize<_ihn49cad.CategorySpend>(e))
              .toList()
          as T;
    }
    if (t == List<_ikmvnfwu.GroupMember>) {
      return (data as List)
              .map((e) => deserialize<_ikmvnfwu.GroupMember>(e))
              .toList()
          as T;
    }
    if (t == List<_iv3npc14.SharedExpense>) {
      return (data as List)
              .map((e) => deserialize<_iv3npc14.SharedExpense>(e))
              .toList()
          as T;
    }
    if (t == List<_il21dl0g.GroupSettlement>) {
      return (data as List)
              .map((e) => deserialize<_il21dl0g.GroupSettlement>(e))
              .toList()
          as T;
    }
    if (t == List<_i537of8r.MemberBalance>) {
      return (data as List)
              .map((e) => deserialize<_i537of8r.MemberBalance>(e))
              .toList()
          as T;
    }
    if (t == List<_i8uqozfo.SuggestedSettlement>) {
      return (data as List)
              .map((e) => deserialize<_i8uqozfo.SuggestedSettlement>(e))
              .toList()
          as T;
    }
    if (t == List<_i8v6vebl.DailySpend>) {
      return (data as List)
              .map((e) => deserialize<_i8v6vebl.DailySpend>(e))
              .toList()
          as T;
    }
    if (t == List<_i5sw6ehe.DebtRecord>) {
      return (data as List)
              .map((e) => deserialize<_i5sw6ehe.DebtRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ijkld7py.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ijkld7py.ChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_i2sz0mi8.FinancialInsight>) {
      return (data as List)
              .map((e) => deserialize<_i2sz0mi8.FinancialInsight>(e))
              .toList()
          as T;
    }
    if (t == List<_iz434y8k.RecurringBill>) {
      return (data as List)
              .map((e) => deserialize<_iz434y8k.RecurringBill>(e))
              .toList()
          as T;
    }
    if (t == List<_ip9hcggf.UpcomingBill>) {
      return (data as List)
              .map((e) => deserialize<_ip9hcggf.UpcomingBill>(e))
              .toList()
          as T;
    }
    if (t == List<_i0rpgwf0.Budget>) {
      return (data as List)
              .map((e) => deserialize<_i0rpgwf0.Budget>(e))
              .toList()
          as T;
    }
    if (t == List<_idfbct6m.BudgetStatus>) {
      return (data as List)
              .map((e) => deserialize<_idfbct6m.BudgetStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_i85ydip5.ExpenseCategory>) {
      return (data as List)
              .map((e) => deserialize<_i85ydip5.ExpenseCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_ipsswgtw.DebtRecord>) {
      return (data as List)
              .map((e) => deserialize<_ipsswgtw.DebtRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_iwi5syd0.PersonDebtProfile>) {
      return (data as List)
              .map((e) => deserialize<_iwi5syd0.PersonDebtProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_isa6exmg.DebtRepayment>) {
      return (data as List)
              .map((e) => deserialize<_isa6exmg.DebtRepayment>(e))
              .toList()
          as T;
    }
    if (t == List<_i8m3kf5k.SavingsGoal>) {
      return (data as List)
              .map((e) => deserialize<_i8m3kf5k.SavingsGoal>(e))
              .toList()
          as T;
    }
    if (t == List<_iroc9q8x.SpendGroup>) {
      return (data as List)
              .map((e) => deserialize<_iroc9q8x.SpendGroup>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _is.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == Map<int, int>) {
      return Map.fromEntries(
            (data as List).map(
              (e) =>
                  MapEntry(deserialize<int>(e['k']), deserialize<int>(e['v'])),
            ),
          )
          as T;
    }
    if (t == _is.getType<Map<int, int>?>()) {
      return (data != null
              ? Map.fromEntries(
                  (data as List).map(
                    (e) => MapEntry(
                      deserialize<int>(e['k']),
                      deserialize<int>(e['v']),
                    ),
                  ),
                )
              : null)
          as T;
    }
    if (t == List<_i0vvytd1.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_i0vvytd1.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_ickfga60.Wallet>) {
      return (data as List)
              .map((e) => deserialize<_ickfga60.Wallet>(e))
              .toList()
          as T;
    }
    if (t == List<_iipvtvfz.Subscription>) {
      return (data as List)
              .map((e) => deserialize<_iipvtvfz.Subscription>(e))
              .toList()
          as T;
    }
    if (t == List<_iv1jzxep.SpendTransaction>) {
      return (data as List)
              .map((e) => deserialize<_iv1jzxep.SpendTransaction>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ilk9zpm7.AiChatReply => 'AiChatReply',
      _ipbuhpfy.AppNotification => 'AppNotification',
      _iqmvhxnw.BillFrequency => 'BillFrequency',
      _ic3lps5y.Budget => 'Budget',
      _inrc2rgc.BudgetStatus => 'BudgetStatus',
      _i8ul079z.CashFlowForecast => 'CashFlowForecast',
      _i1jwbpr8.CategoryKind => 'CategoryKind',
      _ihn49cad.CategorySpend => 'CategorySpend',
      _ihvx3h1q.ChatMessage => 'ChatMessage',
      _ifnqnot5.ChatRole => 'ChatRole',
      _i8v6vebl.DailySpend => 'DailySpend',
      _ixcjod4i.DashboardSummary => 'DashboardSummary',
      _iqvyg39x.DebtDirection => 'DebtDirection',
      _i5sw6ehe.DebtRecord => 'DebtRecord',
      _i7o2sd5s.DebtRepayment => 'DebtRepayment',
      _i82dil2b.DebtStatus => 'DebtStatus',
      _inr86n81.DebtSummary => 'DebtSummary',
      _iual0qo5.ExpenseCategory => 'ExpenseCategory',
      _ifyheq0x.ExpenseShare => 'ExpenseShare',
      _itkmsc6o.FinancialInsight => 'FinancialInsight',
      _i3dv145q.GoalStatus => 'GoalStatus',
      _i8ju8uxq.GroupDetail => 'GroupDetail',
      _ikmvnfwu.GroupMember => 'GroupMember',
      _il21dl0g.GroupSettlement => 'GroupSettlement',
      _i402ebgi.InsightSeverity => 'InsightSeverity',
      _i537of8r.MemberBalance => 'MemberBalance',
      _i0eagm1a.MonthlyAnalytics => 'MonthlyAnalytics',
      _iru8tzx4.NotificationType => 'NotificationType',
      _i0fczour.PersonDebtProfile => 'PersonDebtProfile',
      _i24ksg05.ReceiptScanResult => 'ReceiptScanResult',
      _ii9oekll.RecurringBill => 'RecurringBill',
      _irvwkrr4.SafeToSpend => 'SafeToSpend',
      _i3fll8d9.SavingsGoal => 'SavingsGoal',
      _iv3npc14.SharedExpense => 'SharedExpense',
      _iabc21jg.SpendGroup => 'SpendGroup',
      _ipcvnrh9.SpendTransaction => 'SpendTransaction',
      _imkqfs8m.SplitType => 'SplitType',
      _iv3yzu9s.Subscription => 'Subscription',
      _iafltfyw.SubscriptionStatus => 'SubscriptionStatus',
      _i8uqozfo.SuggestedSettlement => 'SuggestedSettlement',
      _ihu5pyd8.TransactionType => 'TransactionType',
      _i6y3yzhq.UpcomingBill => 'UpcomingBill',
      _ijgur7x1.UserProfile => 'UserProfile',
      _iwv2s1wg.Wallet => 'Wallet',
      _iueee57s.WalletType => 'WalletType',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('demo.', '');
    }

    switch (data) {
      case _ilk9zpm7.AiChatReply():
        return 'AiChatReply';
      case _ipbuhpfy.AppNotification():
        return 'AppNotification';
      case _iqmvhxnw.BillFrequency():
        return 'BillFrequency';
      case _ic3lps5y.Budget():
        return 'Budget';
      case _inrc2rgc.BudgetStatus():
        return 'BudgetStatus';
      case _i8ul079z.CashFlowForecast():
        return 'CashFlowForecast';
      case _i1jwbpr8.CategoryKind():
        return 'CategoryKind';
      case _ihn49cad.CategorySpend():
        return 'CategorySpend';
      case _ihvx3h1q.ChatMessage():
        return 'ChatMessage';
      case _ifnqnot5.ChatRole():
        return 'ChatRole';
      case _i8v6vebl.DailySpend():
        return 'DailySpend';
      case _ixcjod4i.DashboardSummary():
        return 'DashboardSummary';
      case _iqvyg39x.DebtDirection():
        return 'DebtDirection';
      case _i5sw6ehe.DebtRecord():
        return 'DebtRecord';
      case _i7o2sd5s.DebtRepayment():
        return 'DebtRepayment';
      case _i82dil2b.DebtStatus():
        return 'DebtStatus';
      case _inr86n81.DebtSummary():
        return 'DebtSummary';
      case _iual0qo5.ExpenseCategory():
        return 'ExpenseCategory';
      case _ifyheq0x.ExpenseShare():
        return 'ExpenseShare';
      case _itkmsc6o.FinancialInsight():
        return 'FinancialInsight';
      case _i3dv145q.GoalStatus():
        return 'GoalStatus';
      case _i8ju8uxq.GroupDetail():
        return 'GroupDetail';
      case _ikmvnfwu.GroupMember():
        return 'GroupMember';
      case _il21dl0g.GroupSettlement():
        return 'GroupSettlement';
      case _i402ebgi.InsightSeverity():
        return 'InsightSeverity';
      case _i537of8r.MemberBalance():
        return 'MemberBalance';
      case _i0eagm1a.MonthlyAnalytics():
        return 'MonthlyAnalytics';
      case _iru8tzx4.NotificationType():
        return 'NotificationType';
      case _i0fczour.PersonDebtProfile():
        return 'PersonDebtProfile';
      case _i24ksg05.ReceiptScanResult():
        return 'ReceiptScanResult';
      case _ii9oekll.RecurringBill():
        return 'RecurringBill';
      case _irvwkrr4.SafeToSpend():
        return 'SafeToSpend';
      case _i3fll8d9.SavingsGoal():
        return 'SavingsGoal';
      case _iv3npc14.SharedExpense():
        return 'SharedExpense';
      case _iabc21jg.SpendGroup():
        return 'SpendGroup';
      case _ipcvnrh9.SpendTransaction():
        return 'SpendTransaction';
      case _imkqfs8m.SplitType():
        return 'SplitType';
      case _iv3yzu9s.Subscription():
        return 'Subscription';
      case _iafltfyw.SubscriptionStatus():
        return 'SubscriptionStatus';
      case _i8uqozfo.SuggestedSettlement():
        return 'SuggestedSettlement';
      case _ihu5pyd8.TransactionType():
        return 'TransactionType';
      case _i6y3yzhq.UpcomingBill():
        return 'UpcomingBill';
      case _ijgur7x1.UserProfile():
        return 'UserProfile';
      case _iwv2s1wg.Wallet():
        return 'Wallet';
      case _iueee57s.WalletType():
        return 'WalletType';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AiChatReply') {
      return deserialize<_ilk9zpm7.AiChatReply>(data['data']);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_ipbuhpfy.AppNotification>(data['data']);
    }
    if (dataClassName == 'BillFrequency') {
      return deserialize<_iqmvhxnw.BillFrequency>(data['data']);
    }
    if (dataClassName == 'Budget') {
      return deserialize<_ic3lps5y.Budget>(data['data']);
    }
    if (dataClassName == 'BudgetStatus') {
      return deserialize<_inrc2rgc.BudgetStatus>(data['data']);
    }
    if (dataClassName == 'CashFlowForecast') {
      return deserialize<_i8ul079z.CashFlowForecast>(data['data']);
    }
    if (dataClassName == 'CategoryKind') {
      return deserialize<_i1jwbpr8.CategoryKind>(data['data']);
    }
    if (dataClassName == 'CategorySpend') {
      return deserialize<_ihn49cad.CategorySpend>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_ihvx3h1q.ChatMessage>(data['data']);
    }
    if (dataClassName == 'ChatRole') {
      return deserialize<_ifnqnot5.ChatRole>(data['data']);
    }
    if (dataClassName == 'DailySpend') {
      return deserialize<_i8v6vebl.DailySpend>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ixcjod4i.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'DebtDirection') {
      return deserialize<_iqvyg39x.DebtDirection>(data['data']);
    }
    if (dataClassName == 'DebtRecord') {
      return deserialize<_i5sw6ehe.DebtRecord>(data['data']);
    }
    if (dataClassName == 'DebtRepayment') {
      return deserialize<_i7o2sd5s.DebtRepayment>(data['data']);
    }
    if (dataClassName == 'DebtStatus') {
      return deserialize<_i82dil2b.DebtStatus>(data['data']);
    }
    if (dataClassName == 'DebtSummary') {
      return deserialize<_inr86n81.DebtSummary>(data['data']);
    }
    if (dataClassName == 'ExpenseCategory') {
      return deserialize<_iual0qo5.ExpenseCategory>(data['data']);
    }
    if (dataClassName == 'ExpenseShare') {
      return deserialize<_ifyheq0x.ExpenseShare>(data['data']);
    }
    if (dataClassName == 'FinancialInsight') {
      return deserialize<_itkmsc6o.FinancialInsight>(data['data']);
    }
    if (dataClassName == 'GoalStatus') {
      return deserialize<_i3dv145q.GoalStatus>(data['data']);
    }
    if (dataClassName == 'GroupDetail') {
      return deserialize<_i8ju8uxq.GroupDetail>(data['data']);
    }
    if (dataClassName == 'GroupMember') {
      return deserialize<_ikmvnfwu.GroupMember>(data['data']);
    }
    if (dataClassName == 'GroupSettlement') {
      return deserialize<_il21dl0g.GroupSettlement>(data['data']);
    }
    if (dataClassName == 'InsightSeverity') {
      return deserialize<_i402ebgi.InsightSeverity>(data['data']);
    }
    if (dataClassName == 'MemberBalance') {
      return deserialize<_i537of8r.MemberBalance>(data['data']);
    }
    if (dataClassName == 'MonthlyAnalytics') {
      return deserialize<_i0eagm1a.MonthlyAnalytics>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_iru8tzx4.NotificationType>(data['data']);
    }
    if (dataClassName == 'PersonDebtProfile') {
      return deserialize<_i0fczour.PersonDebtProfile>(data['data']);
    }
    if (dataClassName == 'ReceiptScanResult') {
      return deserialize<_i24ksg05.ReceiptScanResult>(data['data']);
    }
    if (dataClassName == 'RecurringBill') {
      return deserialize<_ii9oekll.RecurringBill>(data['data']);
    }
    if (dataClassName == 'SafeToSpend') {
      return deserialize<_irvwkrr4.SafeToSpend>(data['data']);
    }
    if (dataClassName == 'SavingsGoal') {
      return deserialize<_i3fll8d9.SavingsGoal>(data['data']);
    }
    if (dataClassName == 'SharedExpense') {
      return deserialize<_iv3npc14.SharedExpense>(data['data']);
    }
    if (dataClassName == 'SpendGroup') {
      return deserialize<_iabc21jg.SpendGroup>(data['data']);
    }
    if (dataClassName == 'SpendTransaction') {
      return deserialize<_ipcvnrh9.SpendTransaction>(data['data']);
    }
    if (dataClassName == 'SplitType') {
      return deserialize<_imkqfs8m.SplitType>(data['data']);
    }
    if (dataClassName == 'Subscription') {
      return deserialize<_iv3yzu9s.Subscription>(data['data']);
    }
    if (dataClassName == 'SubscriptionStatus') {
      return deserialize<_iafltfyw.SubscriptionStatus>(data['data']);
    }
    if (dataClassName == 'SuggestedSettlement') {
      return deserialize<_i8uqozfo.SuggestedSettlement>(data['data']);
    }
    if (dataClassName == 'TransactionType') {
      return deserialize<_ihu5pyd8.TransactionType>(data['data']);
    }
    if (dataClassName == 'UpcomingBill') {
      return deserialize<_i6y3yzhq.UpcomingBill>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ijgur7x1.UserProfile>(data['data']);
    }
    if (dataClassName == 'Wallet') {
      return deserialize<_iwv2s1wg.Wallet>(data['data']);
    }
    if (dataClassName == 'WalletType') {
      return deserialize<_iueee57s.WalletType>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('demo', this);
    _iacs.Protocol().registerHostProtocol('demo', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ipbuhpfy.AppNotification:
        return _ipbuhpfy.AppNotification.t;
      case _ic3lps5y.Budget:
        return _ic3lps5y.Budget.t;
      case _ihvx3h1q.ChatMessage:
        return _ihvx3h1q.ChatMessage.t;
      case _i5sw6ehe.DebtRecord:
        return _i5sw6ehe.DebtRecord.t;
      case _i7o2sd5s.DebtRepayment:
        return _i7o2sd5s.DebtRepayment.t;
      case _iual0qo5.ExpenseCategory:
        return _iual0qo5.ExpenseCategory.t;
      case _ifyheq0x.ExpenseShare:
        return _ifyheq0x.ExpenseShare.t;
      case _itkmsc6o.FinancialInsight:
        return _itkmsc6o.FinancialInsight.t;
      case _ikmvnfwu.GroupMember:
        return _ikmvnfwu.GroupMember.t;
      case _il21dl0g.GroupSettlement:
        return _il21dl0g.GroupSettlement.t;
      case _ii9oekll.RecurringBill:
        return _ii9oekll.RecurringBill.t;
      case _i3fll8d9.SavingsGoal:
        return _i3fll8d9.SavingsGoal.t;
      case _iv3npc14.SharedExpense:
        return _iv3npc14.SharedExpense.t;
      case _iabc21jg.SpendGroup:
        return _iabc21jg.SpendGroup.t;
      case _ipcvnrh9.SpendTransaction:
        return _ipcvnrh9.SpendTransaction.t;
      case _iv3yzu9s.Subscription:
        return _iv3yzu9s.Subscription.t;
      case _ijgur7x1.UserProfile:
        return _ijgur7x1.UserProfile.t;
      case _iwv2s1wg.Wallet:
        return _iwv2s1wg.Wallet.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'demo';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }

  /// Maps container types (like [List], [Map], [Set]) containing
  /// [Record]s or non-String-keyed [Map]s to their JSON representation.
  ///
  /// It should not be called for [SerializableModel] types. These
  /// handle the "[Record] in container" mapping internally already.
  ///
  /// It is only supposed to be called from generated protocol code.
  ///
  /// Returns either a `List<dynamic>` (for List, Sets, and Maps with
  /// non-String keys) or a `Map<String, dynamic>` in case the input was
  /// a `Map<String, …>`.
  Object? mapContainerToJson(Object obj) {
    if (obj is! Iterable && obj is! Map) {
      throw ArgumentError.value(
        obj,
        'obj',
        'The object to serialize should be of type List, Map, or Set',
      );
    }

    dynamic mapIfNeeded(Object? obj) {
      return switch (obj) {
        Record record => mapRecordToJson(record),
        Iterable iterable => mapContainerToJson(iterable),
        Map map => mapContainerToJson(map),
        Object? value => value,
      };
    }

    switch (obj) {
      case Map<String, dynamic>():
        return {
          for (var entry in obj.entries) entry.key: mapIfNeeded(entry.value),
        };
      case Map():
        return [
          for (var entry in obj.entries)
            {
              'k': mapIfNeeded(entry.key),
              'v': mapIfNeeded(entry.value),
            },
        ];

      case Iterable():
        return [
          for (var e in obj) mapIfNeeded(e),
        ];
    }

    return obj;
  }
}
