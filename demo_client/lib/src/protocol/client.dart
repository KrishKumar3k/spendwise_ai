/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:demo_client/src/protocol/finance/models/ai_chat_reply.dart'
    as _iw1dtal0;
import 'package:demo_client/src/protocol/finance/models/app_notification.dart'
    as _iqzc3z44;
import 'package:demo_client/src/protocol/finance/models/bill_frequency.dart'
    as _ihbhz03v;
import 'package:demo_client/src/protocol/finance/models/budget.dart'
    as _im7gwi2e;
import 'package:demo_client/src/protocol/finance/models/budget_status.dart'
    as _igt1ue3q;
import 'package:demo_client/src/protocol/finance/models/cash_flow_forecast.dart'
    as _ike3y3o0;
import 'package:demo_client/src/protocol/finance/models/category_kind.dart'
    as _iqlp5fhk;
import 'package:demo_client/src/protocol/finance/models/chat_message.dart'
    as _i3q4exvy;
import 'package:demo_client/src/protocol/finance/models/dashboard_summary.dart'
    as _iet9su7p;
import 'package:demo_client/src/protocol/finance/models/debt_direction.dart'
    as _ilt0mmk3;
import 'package:demo_client/src/protocol/finance/models/debt_record.dart'
    as _iqdyqrth;
import 'package:demo_client/src/protocol/finance/models/debt_repayment.dart'
    as _ibkz2wh8;
import 'package:demo_client/src/protocol/finance/models/debt_summary.dart'
    as _ic07xzg8;
import 'package:demo_client/src/protocol/finance/models/expense_category.dart'
    as _ilcv0h78;
import 'package:demo_client/src/protocol/finance/models/financial_insight.dart'
    as _ij1awdvb;
import 'package:demo_client/src/protocol/finance/models/goal_status.dart'
    as _i90x7s8n;
import 'package:demo_client/src/protocol/finance/models/group_detail.dart'
    as _ietlixnc;
import 'package:demo_client/src/protocol/finance/models/monthly_analytics.dart'
    as _is6ov1lu;
import 'package:demo_client/src/protocol/finance/models/person_debt_profile.dart'
    as _ijq3kqf3;
import 'package:demo_client/src/protocol/finance/models/receipt_scan_result.dart'
    as _ilb466fy;
import 'package:demo_client/src/protocol/finance/models/recurring_bill.dart'
    as _ir6g432n;
import 'package:demo_client/src/protocol/finance/models/safe_to_spend.dart'
    as _ipy2oqic;
import 'package:demo_client/src/protocol/finance/models/savings_goal.dart'
    as _ijfopu4p;
import 'package:demo_client/src/protocol/finance/models/spend_group.dart'
    as _i9ballkh;
import 'package:demo_client/src/protocol/finance/models/spend_transaction.dart'
    as _ic6fe8k3;
import 'package:demo_client/src/protocol/finance/models/subscription.dart'
    as _isuet48x;
import 'package:demo_client/src/protocol/finance/models/subscription_status.dart'
    as _ik5kn31u;
import 'package:demo_client/src/protocol/finance/models/transaction_type.dart'
    as _igndsynt;
import 'package:demo_client/src/protocol/finance/models/upcoming_bill.dart'
    as _ijn8r31s;
import 'package:demo_client/src/protocol/finance/models/user_profile.dart'
    as _ibtja9es;
import 'package:demo_client/src/protocol/finance/models/wallet.dart'
    as _ibhzxz9s;
import 'package:demo_client/src/protocol/finance/models/wallet_type.dart'
    as _i2g40p9y;
import 'package:demo_client/src/protocol/greetings/greeting.dart' as _imx8d1q1;
import 'package:demo_client/src/protocol/protocol.dart' as _icwc2jo9;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// {@category Endpoint}
class EndpointAi extends _isc.EndpointRef {
  EndpointAi(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ai';

  _ida.Future<List<_i3q4exvy.ChatMessage>> history({required int limit}) =>
      caller.callServerEndpoint<List<_i3q4exvy.ChatMessage>>(
        'ai',
        'history',
        {'limit': limit},
      );

  _ida.Future<void> clearHistory() => caller.callServerEndpoint<void>(
    'ai',
    'clearHistory',
    {},
  );

  _ida.Future<_iw1dtal0.AiChatReply> chat(String message) =>
      caller.callServerEndpoint<_iw1dtal0.AiChatReply>(
        'ai',
        'chat',
        {'message': message},
      );

  _ida.Future<List<_ij1awdvb.FinancialInsight>> insights() =>
      caller.callServerEndpoint<List<_ij1awdvb.FinancialInsight>>(
        'ai',
        'insights',
        {},
      );

  _ida.Future<void> dismissInsight(int insightId) =>
      caller.callServerEndpoint<void>(
        'ai',
        'dismissInsight',
        {'insightId': insightId},
      );

  _ida.Future<int?> categorize({
    required String description,
    required int amountMinor,
  }) => caller.callServerEndpoint<int?>(
    'ai',
    'categorize',
    {
      'description': description,
      'amountMinor': amountMinor,
    },
  );

  _ida.Future<_ilb466fy.ReceiptScanResult> scanReceipt({
    required String base64Image,
    required String mimeType,
  }) => caller.callServerEndpoint<_ilb466fy.ReceiptScanResult>(
    'ai',
    'scanReceipt',
    {
      'base64Image': base64Image,
      'mimeType': mimeType,
    },
  );
}

/// {@category Endpoint}
class EndpointBill extends _isc.EndpointRef {
  EndpointBill(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'bill';

  _ida.Future<List<_ir6g432n.RecurringBill>> list() =>
      caller.callServerEndpoint<List<_ir6g432n.RecurringBill>>(
        'bill',
        'list',
        {},
      );

  _ida.Future<_ir6g432n.RecurringBill> create({
    required String name,
    required int amountMinor,
    required DateTime dueDate,
    required _ihbhz03v.BillFrequency frequency,
    required int reminderDaysBefore,
  }) => caller.callServerEndpoint<_ir6g432n.RecurringBill>(
    'bill',
    'create',
    {
      'name': name,
      'amountMinor': amountMinor,
      'dueDate': dueDate,
      'frequency': frequency,
      'reminderDaysBefore': reminderDaysBefore,
    },
  );

  _ida.Future<_ir6g432n.RecurringBill> update({
    required int billId,
    String? name,
    int? amountMinor,
    DateTime? dueDate,
    _ihbhz03v.BillFrequency? frequency,
    int? reminderDaysBefore,
  }) => caller.callServerEndpoint<_ir6g432n.RecurringBill>(
    'bill',
    'update',
    {
      'billId': billId,
      'name': name,
      'amountMinor': amountMinor,
      'dueDate': dueDate,
      'frequency': frequency,
      'reminderDaysBefore': reminderDaysBefore,
    },
  );

  _ida.Future<_ir6g432n.RecurringBill> markPaid({
    required int billId,
    required bool createExpense,
  }) => caller.callServerEndpoint<_ir6g432n.RecurringBill>(
    'bill',
    'markPaid',
    {
      'billId': billId,
      'createExpense': createExpense,
    },
  );

  _ida.Future<void> delete(int billId) => caller.callServerEndpoint<void>(
    'bill',
    'delete',
    {'billId': billId},
  );

  _ida.Future<List<_ijn8r31s.UpcomingBill>> upcoming() =>
      caller.callServerEndpoint<List<_ijn8r31s.UpcomingBill>>(
        'bill',
        'upcoming',
        {},
      );

  _ida.Future<int> syncReminders() => caller.callServerEndpoint<int>(
    'bill',
    'syncReminders',
    {},
  );
}

/// {@category Endpoint}
class EndpointBudget extends _isc.EndpointRef {
  EndpointBudget(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'budget';

  _ida.Future<List<_im7gwi2e.Budget>> listForMonth(String monthKey) =>
      caller.callServerEndpoint<List<_im7gwi2e.Budget>>(
        'budget',
        'listForMonth',
        {'monthKey': monthKey},
      );

  _ida.Future<_im7gwi2e.Budget> setBudget({
    required String monthKey,
    required int limitMinor,
    int? categoryId,
  }) => caller.callServerEndpoint<_im7gwi2e.Budget>(
    'budget',
    'setBudget',
    {
      'monthKey': monthKey,
      'limitMinor': limitMinor,
      'categoryId': categoryId,
    },
  );

  _ida.Future<void> remove(int budgetId) => caller.callServerEndpoint<void>(
    'budget',
    'remove',
    {'budgetId': budgetId},
  );

  _ida.Future<List<_igt1ue3q.BudgetStatus>> status(String monthKey) =>
      caller.callServerEndpoint<List<_igt1ue3q.BudgetStatus>>(
        'budget',
        'status',
        {'monthKey': monthKey},
      );

  _ida.Future<_ipy2oqic.SafeToSpend> safeToSpend({String? monthKey}) =>
      caller.callServerEndpoint<_ipy2oqic.SafeToSpend>(
        'budget',
        'safeToSpend',
        {'monthKey': monthKey},
      );

  _ida.Future<_ike3y3o0.CashFlowForecast> forecast({String? monthKey}) =>
      caller.callServerEndpoint<_ike3y3o0.CashFlowForecast>(
        'budget',
        'forecast',
        {'monthKey': monthKey},
      );

  _ida.Future<_is6ov1lu.MonthlyAnalytics> analytics(String monthKey) =>
      caller.callServerEndpoint<_is6ov1lu.MonthlyAnalytics>(
        'budget',
        'analytics',
        {'monthKey': monthKey},
      );
}

/// {@category Endpoint}
class EndpointCategory extends _isc.EndpointRef {
  EndpointCategory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'category';

  _ida.Future<List<_ilcv0h78.ExpenseCategory>> list() =>
      caller.callServerEndpoint<List<_ilcv0h78.ExpenseCategory>>(
        'category',
        'list',
        {},
      );

  _ida.Future<_ilcv0h78.ExpenseCategory> create({
    required String name,
    required String icon,
    required String colorHex,
    int? monthlyLimitMinor,
    required _iqlp5fhk.CategoryKind kind,
  }) => caller.callServerEndpoint<_ilcv0h78.ExpenseCategory>(
    'category',
    'create',
    {
      'name': name,
      'icon': icon,
      'colorHex': colorHex,
      'monthlyLimitMinor': monthlyLimitMinor,
      'kind': kind,
    },
  );

  _ida.Future<_ilcv0h78.ExpenseCategory> update({
    required int categoryId,
    String? name,
    String? icon,
    String? colorHex,
    int? monthlyLimitMinor,
    _iqlp5fhk.CategoryKind? kind,
  }) => caller.callServerEndpoint<_ilcv0h78.ExpenseCategory>(
    'category',
    'update',
    {
      'categoryId': categoryId,
      'name': name,
      'icon': icon,
      'colorHex': colorHex,
      'monthlyLimitMinor': monthlyLimitMinor,
      'kind': kind,
    },
  );

  _ida.Future<void> delete(int categoryId) => caller.callServerEndpoint<void>(
    'category',
    'delete',
    {'categoryId': categoryId},
  );
}

/// {@category Endpoint}
class EndpointDebt extends _isc.EndpointRef {
  EndpointDebt(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'debt';

  _ida.Future<List<_iqdyqrth.DebtRecord>> list({
    _ilt0mmk3.DebtDirection? direction,
    String? personName,
  }) => caller.callServerEndpoint<List<_iqdyqrth.DebtRecord>>(
    'debt',
    'list',
    {
      'direction': direction,
      'personName': personName,
    },
  );

  _ida.Future<_ic07xzg8.DebtSummary> summary() =>
      caller.callServerEndpoint<_ic07xzg8.DebtSummary>(
        'debt',
        'summary',
        {},
      );

  _ida.Future<List<_ijq3kqf3.PersonDebtProfile>> people() =>
      caller.callServerEndpoint<List<_ijq3kqf3.PersonDebtProfile>>(
        'debt',
        'people',
        {},
      );

  _ida.Future<List<_ibkz2wh8.DebtRepayment>> repayments(int debtId) =>
      caller.callServerEndpoint<List<_ibkz2wh8.DebtRepayment>>(
        'debt',
        'repayments',
        {'debtId': debtId},
      );

  _ida.Future<_iqdyqrth.DebtRecord> create({
    required String personName,
    String? personPhone,
    required _ilt0mmk3.DebtDirection direction,
    required int principalMinor,
    required String reason,
    String? note,
    DateTime? occurredAt,
    DateTime? dueDate,
  }) => caller.callServerEndpoint<_iqdyqrth.DebtRecord>(
    'debt',
    'create',
    {
      'personName': personName,
      'personPhone': personPhone,
      'direction': direction,
      'principalMinor': principalMinor,
      'reason': reason,
      'note': note,
      'occurredAt': occurredAt,
      'dueDate': dueDate,
    },
  );

  _ida.Future<_iqdyqrth.DebtRecord> recordRepayment({
    required int debtId,
    required int amountMinor,
    String? note,
    DateTime? paidAt,
  }) => caller.callServerEndpoint<_iqdyqrth.DebtRecord>(
    'debt',
    'recordRepayment',
    {
      'debtId': debtId,
      'amountMinor': amountMinor,
      'note': note,
      'paidAt': paidAt,
    },
  );

  _ida.Future<void> delete(int debtId) => caller.callServerEndpoint<void>(
    'debt',
    'delete',
    {'debtId': debtId},
  );
}

/// {@category Endpoint}
class EndpointGoal extends _isc.EndpointRef {
  EndpointGoal(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'goal';

  _ida.Future<List<_ijfopu4p.SavingsGoal>> list() =>
      caller.callServerEndpoint<List<_ijfopu4p.SavingsGoal>>(
        'goal',
        'list',
        {},
      );

  _ida.Future<_ijfopu4p.SavingsGoal> create({
    required String name,
    required int targetMinor,
    DateTime? targetDate,
    required String emoji,
  }) => caller.callServerEndpoint<_ijfopu4p.SavingsGoal>(
    'goal',
    'create',
    {
      'name': name,
      'targetMinor': targetMinor,
      'targetDate': targetDate,
      'emoji': emoji,
    },
  );

  _ida.Future<_ijfopu4p.SavingsGoal> contribute({
    required int goalId,
    required int amountMinor,
  }) => caller.callServerEndpoint<_ijfopu4p.SavingsGoal>(
    'goal',
    'contribute',
    {
      'goalId': goalId,
      'amountMinor': amountMinor,
    },
  );

  _ida.Future<_ijfopu4p.SavingsGoal> withdraw({
    required int goalId,
    required int amountMinor,
  }) => caller.callServerEndpoint<_ijfopu4p.SavingsGoal>(
    'goal',
    'withdraw',
    {
      'goalId': goalId,
      'amountMinor': amountMinor,
    },
  );

  _ida.Future<_ijfopu4p.SavingsGoal> update({
    required int goalId,
    String? name,
    int? targetMinor,
    DateTime? targetDate,
    _i90x7s8n.GoalStatus? status,
    String? emoji,
  }) => caller.callServerEndpoint<_ijfopu4p.SavingsGoal>(
    'goal',
    'update',
    {
      'goalId': goalId,
      'name': name,
      'targetMinor': targetMinor,
      'targetDate': targetDate,
      'status': status,
      'emoji': emoji,
    },
  );

  _ida.Future<void> delete(int goalId) => caller.callServerEndpoint<void>(
    'goal',
    'delete',
    {'goalId': goalId},
  );
}

/// {@category Endpoint}
class EndpointGroup extends _isc.EndpointRef {
  EndpointGroup(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'group';

  _ida.Future<List<_i9ballkh.SpendGroup>> listGroups() =>
      caller.callServerEndpoint<List<_i9ballkh.SpendGroup>>(
        'group',
        'listGroups',
        {},
      );

  _ida.Future<_ietlixnc.GroupDetail> createGroup({required String name}) =>
      caller.callServerEndpoint<_ietlixnc.GroupDetail>(
        'group',
        'createGroup',
        {'name': name},
      );

  _ida.Future<_ietlixnc.GroupDetail> joinGroup({required String inviteCode}) =>
      caller.callServerEndpoint<_ietlixnc.GroupDetail>(
        'group',
        'joinGroup',
        {'inviteCode': inviteCode},
      );

  _ida.Future<_ietlixnc.GroupDetail> getGroup(int groupId) =>
      caller.callServerEndpoint<_ietlixnc.GroupDetail>(
        'group',
        'getGroup',
        {'groupId': groupId},
      );

  _ida.Future<_ietlixnc.GroupDetail> addMember({
    required int groupId,
    required String displayName,
    String? email,
  }) => caller.callServerEndpoint<_ietlixnc.GroupDetail>(
    'group',
    'addMember',
    {
      'groupId': groupId,
      'displayName': displayName,
      'email': email,
    },
  );

  _ida.Future<_ietlixnc.GroupDetail> addExpense({
    required int groupId,
    required int paidByMemberId,
    required String description,
    required int amountMinor,
    List<int>? participantMemberIds,
    Map<int, int>? customShares,
  }) => caller.callServerEndpoint<_ietlixnc.GroupDetail>(
    'group',
    'addExpense',
    {
      'groupId': groupId,
      'paidByMemberId': paidByMemberId,
      'description': description,
      'amountMinor': amountMinor,
      'participantMemberIds': participantMemberIds,
      'customShares': customShares == null
          ? null
          : _icwc2jo9.Protocol().mapContainerToJson(customShares),
    },
  );

  _ida.Future<_ietlixnc.GroupDetail> settle({
    required int groupId,
    required int fromMemberId,
    required int toMemberId,
    required int amountMinor,
    String? note,
  }) => caller.callServerEndpoint<_ietlixnc.GroupDetail>(
    'group',
    'settle',
    {
      'groupId': groupId,
      'fromMemberId': fromMemberId,
      'toMemberId': toMemberId,
      'amountMinor': amountMinor,
      'note': note,
    },
  );

  _ida.Future<void> deleteGroup(int groupId) => caller.callServerEndpoint<void>(
    'group',
    'deleteGroup',
    {'groupId': groupId},
  );
}

/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _ida.Future<List<_iqzc3z44.AppNotification>> list({required int limit}) =>
      caller.callServerEndpoint<List<_iqzc3z44.AppNotification>>(
        'notification',
        'list',
        {'limit': limit},
      );

  _ida.Future<int> unreadCount() => caller.callServerEndpoint<int>(
    'notification',
    'unreadCount',
    {},
  );

  _ida.Future<_iqzc3z44.AppNotification> markRead(int notificationId) =>
      caller.callServerEndpoint<_iqzc3z44.AppNotification>(
        'notification',
        'markRead',
        {'notificationId': notificationId},
      );

  _ida.Future<void> markAllRead() => caller.callServerEndpoint<void>(
    'notification',
    'markAllRead',
    {},
  );

  _ida.Future<void> delete(int notificationId) =>
      caller.callServerEndpoint<void>(
        'notification',
        'delete',
        {'notificationId': notificationId},
      );
}

/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _ida.Future<_ibtja9es.UserProfile> getOrCreate() =>
      caller.callServerEndpoint<_ibtja9es.UserProfile>(
        'profile',
        'getOrCreate',
        {},
      );

  _ida.Future<_ibtja9es.UserProfile> update({
    String? displayName,
    String? college,
    int? monthlyIncomeMinor,
    String? currencyCode,
    String? financialGoal,
    String? riskTolerance,
    bool? onboardingComplete,
  }) => caller.callServerEndpoint<_ibtja9es.UserProfile>(
    'profile',
    'update',
    {
      'displayName': displayName,
      'college': college,
      'monthlyIncomeMinor': monthlyIncomeMinor,
      'currencyCode': currencyCode,
      'financialGoal': financialGoal,
      'riskTolerance': riskTolerance,
      'onboardingComplete': onboardingComplete,
    },
  );

  _ida.Future<_iet9su7p.DashboardSummary> dashboard() =>
      caller.callServerEndpoint<_iet9su7p.DashboardSummary>(
        'profile',
        'dashboard',
        {},
      );

  _ida.Future<List<_ibhzxz9s.Wallet>> wallets() =>
      caller.callServerEndpoint<List<_ibhzxz9s.Wallet>>(
        'profile',
        'wallets',
        {},
      );

  _ida.Future<_ibhzxz9s.Wallet> createWallet({
    required String name,
    required _i2g40p9y.WalletType type,
    required int balanceMinor,
    required bool isDefault,
  }) => caller.callServerEndpoint<_ibhzxz9s.Wallet>(
    'profile',
    'createWallet',
    {
      'name': name,
      'type': type,
      'balanceMinor': balanceMinor,
      'isDefault': isDefault,
    },
  );

  _ida.Future<_ibhzxz9s.Wallet> updateWallet({
    required int walletId,
    String? name,
    _i2g40p9y.WalletType? type,
    int? balanceMinor,
    bool? isDefault,
  }) => caller.callServerEndpoint<_ibhzxz9s.Wallet>(
    'profile',
    'updateWallet',
    {
      'walletId': walletId,
      'name': name,
      'type': type,
      'balanceMinor': balanceMinor,
      'isDefault': isDefault,
    },
  );

  _ida.Future<void> deleteWallet(int walletId) =>
      caller.callServerEndpoint<void>(
        'profile',
        'deleteWallet',
        {'walletId': walletId},
      );
}

/// {@category Endpoint}
class EndpointSubscription extends _isc.EndpointRef {
  EndpointSubscription(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'subscription';

  _ida.Future<List<_isuet48x.Subscription>> list() =>
      caller.callServerEndpoint<List<_isuet48x.Subscription>>(
        'subscription',
        'list',
        {},
      );

  _ida.Future<_isuet48x.Subscription> create({
    required String name,
    required int amountMinor,
    required DateTime nextBillingDate,
    required _ihbhz03v.BillFrequency frequency,
  }) => caller.callServerEndpoint<_isuet48x.Subscription>(
    'subscription',
    'create',
    {
      'name': name,
      'amountMinor': amountMinor,
      'nextBillingDate': nextBillingDate,
      'frequency': frequency,
    },
  );

  _ida.Future<_isuet48x.Subscription> setStatus({
    required int subscriptionId,
    required _ik5kn31u.SubscriptionStatus status,
  }) => caller.callServerEndpoint<_isuet48x.Subscription>(
    'subscription',
    'setStatus',
    {
      'subscriptionId': subscriptionId,
      'status': status,
    },
  );

  _ida.Future<void> delete(int subscriptionId) =>
      caller.callServerEndpoint<void>(
        'subscription',
        'delete',
        {'subscriptionId': subscriptionId},
      );
}

/// {@category Endpoint}
class EndpointTransaction extends _isc.EndpointRef {
  EndpointTransaction(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'transaction';

  _ida.Future<List<_ic6fe8k3.SpendTransaction>> list({
    String? query,
    int? categoryId,
    int? walletId,
    DateTime? from,
    DateTime? to,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ic6fe8k3.SpendTransaction>>(
    'transaction',
    'list',
    {
      'query': query,
      'categoryId': categoryId,
      'walletId': walletId,
      'from': from,
      'to': to,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_ic6fe8k3.SpendTransaction> create({
    required int amountMinor,
    required String description,
    required _igndsynt.TransactionType type,
    int? categoryId,
    int? walletId,
    int? toWalletId,
    String? merchant,
    DateTime? occurredAt,
    String? note,
  }) => caller.callServerEndpoint<_ic6fe8k3.SpendTransaction>(
    'transaction',
    'create',
    {
      'amountMinor': amountMinor,
      'description': description,
      'type': type,
      'categoryId': categoryId,
      'walletId': walletId,
      'toWalletId': toWalletId,
      'merchant': merchant,
      'occurredAt': occurredAt,
      'note': note,
    },
  );

  _ida.Future<_ic6fe8k3.SpendTransaction> update({
    required int transactionId,
    int? amountMinor,
    String? description,
    _igndsynt.TransactionType? type,
    int? categoryId,
    int? walletId,
    int? toWalletId,
    String? merchant,
    DateTime? occurredAt,
    String? note,
  }) => caller.callServerEndpoint<_ic6fe8k3.SpendTransaction>(
    'transaction',
    'update',
    {
      'transactionId': transactionId,
      'amountMinor': amountMinor,
      'description': description,
      'type': type,
      'categoryId': categoryId,
      'walletId': walletId,
      'toWalletId': toWalletId,
      'merchant': merchant,
      'occurredAt': occurredAt,
      'note': note,
    },
  );

  _ida.Future<void> delete(int transactionId) =>
      caller.callServerEndpoint<void>(
        'transaction',
        'delete',
        {'transactionId': transactionId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_imx8d1q1.Greeting> hello(String name) =>
      caller.callServerEndpoint<_imx8d1q1.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAi ai = EndpointAi(this);

  late final EndpointBill bill = EndpointBill(this);

  late final EndpointBudget budget = EndpointBudget(this);

  late final EndpointCategory category = EndpointCategory(this);

  late final EndpointDebt debt = EndpointDebt(this);

  late final EndpointGoal goal = EndpointGoal(this);

  late final EndpointGroup group = EndpointGroup(this);

  late final EndpointNotification notification = EndpointNotification(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointSubscription subscription = EndpointSubscription(this);

  late final EndpointTransaction transaction = EndpointTransaction(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'ai': ai,
    'bill': bill,
    'budget': budget,
    'category': category,
    'debt': debt,
    'goal': goal,
    'group': group,
    'notification': notification,
    'profile': profile,
    'subscription': subscription,
    'transaction': transaction,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
