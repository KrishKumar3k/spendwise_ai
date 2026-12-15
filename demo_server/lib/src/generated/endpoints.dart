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
import 'package:demo_server/src/generated/finance/models/bill_frequency.dart'
    as _i78twslj;
import 'package:demo_server/src/generated/finance/models/category_kind.dart'
    as _ipritw60;
import 'package:demo_server/src/generated/finance/models/debt_direction.dart'
    as _i2ed4fes;
import 'package:demo_server/src/generated/finance/models/goal_status.dart'
    as _ixn0x0cp;
import 'package:demo_server/src/generated/finance/models/subscription_status.dart'
    as _itkl4915;
import 'package:demo_server/src/generated/finance/models/transaction_type.dart'
    as _iybg2bb3;
import 'package:demo_server/src/generated/finance/models/wallet_type.dart'
    as _ipi032vr;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../finance/endpoints/ai_endpoint.dart' as _iq3v45d3;
import '../finance/endpoints/bill_endpoint.dart' as _ik9pxcna;
import '../finance/endpoints/budget_endpoint.dart' as _ixzxhj9s;
import '../finance/endpoints/category_endpoint.dart' as _imm81rz4;
import '../finance/endpoints/debt_endpoint.dart' as _ide3iqpa;
import '../finance/endpoints/goal_endpoint.dart' as _imwaf24t;
import '../finance/endpoints/group_endpoint.dart' as _iziz78ys;
import '../finance/endpoints/notification_endpoint.dart' as _ihwew5do;
import '../finance/endpoints/profile_endpoint.dart' as _i3noubmo;
import '../finance/endpoints/subscription_endpoint.dart' as _ilw7t5p9;
import '../finance/endpoints/transaction_endpoint.dart' as _ik5escxm;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'ai': _iq3v45d3.AiEndpoint()
        ..initialize(
          server,
          'ai',
          null,
        ),
      'bill': _ik9pxcna.BillEndpoint()
        ..initialize(
          server,
          'bill',
          null,
        ),
      'budget': _ixzxhj9s.BudgetEndpoint()
        ..initialize(
          server,
          'budget',
          null,
        ),
      'category': _imm81rz4.CategoryEndpoint()
        ..initialize(
          server,
          'category',
          null,
        ),
      'debt': _ide3iqpa.DebtEndpoint()
        ..initialize(
          server,
          'debt',
          null,
        ),
      'goal': _imwaf24t.GoalEndpoint()
        ..initialize(
          server,
          'goal',
          null,
        ),
      'group': _iziz78ys.GroupEndpoint()
        ..initialize(
          server,
          'group',
          null,
        ),
      'notification': _ihwew5do.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'profile': _i3noubmo.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'subscription': _ilw7t5p9.SubscriptionEndpoint()
        ..initialize(
          server,
          'subscription',
          null,
        ),
      'transaction': _ik5escxm.TransactionEndpoint()
        ..initialize(
          server,
          'transaction',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['ai'] = _is.EndpointConnector(
      name: 'ai',
      endpoint: endpoints['ai']!,
      methodConnectors: {
        'history': _is.MethodConnector(
          name: 'history',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ai'] as _iq3v45d3.AiEndpoint).history(
                session,
                limit: params['limit'],
              ),
        ),
        'clearHistory': _is.MethodConnector(
          name: 'clearHistory',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ai'] as _iq3v45d3.AiEndpoint).clearHistory(
                session,
              ),
        ),
        'chat': _is.MethodConnector(
          name: 'chat',
          params: {
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ai'] as _iq3v45d3.AiEndpoint).chat(
                session,
                params['message'],
              ),
        ),
        'insights': _is.MethodConnector(
          name: 'insights',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _iq3v45d3.AiEndpoint).insights(session),
        ),
        'dismissInsight': _is.MethodConnector(
          name: 'dismissInsight',
          params: {
            'insightId': _is.ParameterDescription(
              name: 'insightId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _iq3v45d3.AiEndpoint).dismissInsight(
                    session,
                    params['insightId'],
                  ),
        ),
        'categorize': _is.MethodConnector(
          name: 'categorize',
          params: {
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ai'] as _iq3v45d3.AiEndpoint).categorize(
                session,
                description: params['description'],
                amountMinor: params['amountMinor'],
              ),
        ),
        'scanReceipt': _is.MethodConnector(
          name: 'scanReceipt',
          params: {
            'base64Image': _is.ParameterDescription(
              name: 'base64Image',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ai'] as _iq3v45d3.AiEndpoint).scanReceipt(
                session,
                base64Image: params['base64Image'],
                mimeType: params['mimeType'],
              ),
        ),
      },
    );
    connectors['bill'] = _is.EndpointConnector(
      name: 'bill',
      endpoint: endpoints['bill']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['bill'] as _ik9pxcna.BillEndpoint).list(session),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'dueDate': _is.ParameterDescription(
              name: 'dueDate',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'frequency': _is.ParameterDescription(
              name: 'frequency',
              type: _is.getType<_i78twslj.BillFrequency>(),
              nullable: false,
            ),
            'reminderDaysBefore': _is.ParameterDescription(
              name: 'reminderDaysBefore',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bill'] as _ik9pxcna.BillEndpoint).create(
                session,
                name: params['name'],
                amountMinor: params['amountMinor'],
                dueDate: params['dueDate'],
                frequency: params['frequency'],
                reminderDaysBefore: params['reminderDaysBefore'],
              ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'billId': _is.ParameterDescription(
              name: 'billId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'dueDate': _is.ParameterDescription(
              name: 'dueDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'frequency': _is.ParameterDescription(
              name: 'frequency',
              type: _is.getType<_i78twslj.BillFrequency?>(),
              nullable: true,
            ),
            'reminderDaysBefore': _is.ParameterDescription(
              name: 'reminderDaysBefore',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bill'] as _ik9pxcna.BillEndpoint).update(
                session,
                billId: params['billId'],
                name: params['name'],
                amountMinor: params['amountMinor'],
                dueDate: params['dueDate'],
                frequency: params['frequency'],
                reminderDaysBefore: params['reminderDaysBefore'],
              ),
        ),
        'markPaid': _is.MethodConnector(
          name: 'markPaid',
          params: {
            'billId': _is.ParameterDescription(
              name: 'billId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'createExpense': _is.ParameterDescription(
              name: 'createExpense',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bill'] as _ik9pxcna.BillEndpoint).markPaid(
                session,
                billId: params['billId'],
                createExpense: params['createExpense'],
              ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'billId': _is.ParameterDescription(
              name: 'billId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bill'] as _ik9pxcna.BillEndpoint).delete(
                session,
                params['billId'],
              ),
        ),
        'upcoming': _is.MethodConnector(
          name: 'upcoming',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bill'] as _ik9pxcna.BillEndpoint).upcoming(
                session,
              ),
        ),
        'syncReminders': _is.MethodConnector(
          name: 'syncReminders',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['bill'] as _ik9pxcna.BillEndpoint)
                  .syncReminders(session),
        ),
      },
    );
    connectors['budget'] = _is.EndpointConnector(
      name: 'budget',
      endpoint: endpoints['budget']!,
      methodConnectors: {
        'listForMonth': _is.MethodConnector(
          name: 'listForMonth',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint)
                  .listForMonth(
                    session,
                    params['monthKey'],
                  ),
        ),
        'setBudget': _is.MethodConnector(
          name: 'setBudget',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limitMinor': _is.ParameterDescription(
              name: 'limitMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint).setBudget(
                    session,
                    monthKey: params['monthKey'],
                    limitMinor: params['limitMinor'],
                    categoryId: params['categoryId'],
                  ),
        ),
        'remove': _is.MethodConnector(
          name: 'remove',
          params: {
            'budgetId': _is.ParameterDescription(
              name: 'budgetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint).remove(
                    session,
                    params['budgetId'],
                  ),
        ),
        'status': _is.MethodConnector(
          name: 'status',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint).status(
                    session,
                    params['monthKey'],
                  ),
        ),
        'safeToSpend': _is.MethodConnector(
          name: 'safeToSpend',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint).safeToSpend(
                    session,
                    monthKey: params['monthKey'],
                  ),
        ),
        'forecast': _is.MethodConnector(
          name: 'forecast',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint).forecast(
                    session,
                    monthKey: params['monthKey'],
                  ),
        ),
        'analytics': _is.MethodConnector(
          name: 'analytics',
          params: {
            'monthKey': _is.ParameterDescription(
              name: 'monthKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['budget'] as _ixzxhj9s.BudgetEndpoint).analytics(
                    session,
                    params['monthKey'],
                  ),
        ),
      },
    );
    connectors['category'] = _is.EndpointConnector(
      name: 'category',
      endpoint: endpoints['category']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _imm81rz4.CategoryEndpoint)
                  .list(session),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'icon': _is.ParameterDescription(
              name: 'icon',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'monthlyLimitMinor': _is.ParameterDescription(
              name: 'monthlyLimitMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_ipritw60.CategoryKind>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['category'] as _imm81rz4.CategoryEndpoint).create(
                    session,
                    name: params['name'],
                    icon: params['icon'],
                    colorHex: params['colorHex'],
                    monthlyLimitMinor: params['monthlyLimitMinor'],
                    kind: params['kind'],
                  ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'icon': _is.ParameterDescription(
              name: 'icon',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'monthlyLimitMinor': _is.ParameterDescription(
              name: 'monthlyLimitMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_ipritw60.CategoryKind?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['category'] as _imm81rz4.CategoryEndpoint).update(
                    session,
                    categoryId: params['categoryId'],
                    name: params['name'],
                    icon: params['icon'],
                    colorHex: params['colorHex'],
                    monthlyLimitMinor: params['monthlyLimitMinor'],
                    kind: params['kind'],
                  ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['category'] as _imm81rz4.CategoryEndpoint).delete(
                    session,
                    params['categoryId'],
                  ),
        ),
      },
    );
    connectors['debt'] = _is.EndpointConnector(
      name: 'debt',
      endpoint: endpoints['debt']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'direction': _is.ParameterDescription(
              name: 'direction',
              type: _is.getType<_i2ed4fes.DebtDirection?>(),
              nullable: true,
            ),
            'personName': _is.ParameterDescription(
              name: 'personName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['debt'] as _ide3iqpa.DebtEndpoint).list(
                session,
                direction: params['direction'],
                personName: params['personName'],
              ),
        ),
        'summary': _is.MethodConnector(
          name: 'summary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['debt'] as _ide3iqpa.DebtEndpoint).summary(
                session,
              ),
        ),
        'people': _is.MethodConnector(
          name: 'people',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['debt'] as _ide3iqpa.DebtEndpoint).people(session),
        ),
        'repayments': _is.MethodConnector(
          name: 'repayments',
          params: {
            'debtId': _is.ParameterDescription(
              name: 'debtId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['debt'] as _ide3iqpa.DebtEndpoint).repayments(
                    session,
                    params['debtId'],
                  ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'personName': _is.ParameterDescription(
              name: 'personName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'personPhone': _is.ParameterDescription(
              name: 'personPhone',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'direction': _is.ParameterDescription(
              name: 'direction',
              type: _is.getType<_i2ed4fes.DebtDirection>(),
              nullable: false,
            ),
            'principalMinor': _is.ParameterDescription(
              name: 'principalMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'dueDate': _is.ParameterDescription(
              name: 'dueDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['debt'] as _ide3iqpa.DebtEndpoint).create(
                session,
                personName: params['personName'],
                personPhone: params['personPhone'],
                direction: params['direction'],
                principalMinor: params['principalMinor'],
                reason: params['reason'],
                note: params['note'],
                occurredAt: params['occurredAt'],
                dueDate: params['dueDate'],
              ),
        ),
        'recordRepayment': _is.MethodConnector(
          name: 'recordRepayment',
          params: {
            'debtId': _is.ParameterDescription(
              name: 'debtId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'paidAt': _is.ParameterDescription(
              name: 'paidAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['debt'] as _ide3iqpa.DebtEndpoint).recordRepayment(
                    session,
                    debtId: params['debtId'],
                    amountMinor: params['amountMinor'],
                    note: params['note'],
                    paidAt: params['paidAt'],
                  ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'debtId': _is.ParameterDescription(
              name: 'debtId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['debt'] as _ide3iqpa.DebtEndpoint).delete(
                session,
                params['debtId'],
              ),
        ),
      },
    );
    connectors['goal'] = _is.EndpointConnector(
      name: 'goal',
      endpoint: endpoints['goal']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['goal'] as _imwaf24t.GoalEndpoint).list(session),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetMinor': _is.ParameterDescription(
              name: 'targetMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetDate': _is.ParameterDescription(
              name: 'targetDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'emoji': _is.ParameterDescription(
              name: 'emoji',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['goal'] as _imwaf24t.GoalEndpoint).create(
                session,
                name: params['name'],
                targetMinor: params['targetMinor'],
                targetDate: params['targetDate'],
                emoji: params['emoji'],
              ),
        ),
        'contribute': _is.MethodConnector(
          name: 'contribute',
          params: {
            'goalId': _is.ParameterDescription(
              name: 'goalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['goal'] as _imwaf24t.GoalEndpoint).contribute(
                    session,
                    goalId: params['goalId'],
                    amountMinor: params['amountMinor'],
                  ),
        ),
        'withdraw': _is.MethodConnector(
          name: 'withdraw',
          params: {
            'goalId': _is.ParameterDescription(
              name: 'goalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['goal'] as _imwaf24t.GoalEndpoint).withdraw(
                session,
                goalId: params['goalId'],
                amountMinor: params['amountMinor'],
              ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'goalId': _is.ParameterDescription(
              name: 'goalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'targetMinor': _is.ParameterDescription(
              name: 'targetMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'targetDate': _is.ParameterDescription(
              name: 'targetDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ixn0x0cp.GoalStatus?>(),
              nullable: true,
            ),
            'emoji': _is.ParameterDescription(
              name: 'emoji',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['goal'] as _imwaf24t.GoalEndpoint).update(
                session,
                goalId: params['goalId'],
                name: params['name'],
                targetMinor: params['targetMinor'],
                targetDate: params['targetDate'],
                status: params['status'],
                emoji: params['emoji'],
              ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'goalId': _is.ParameterDescription(
              name: 'goalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['goal'] as _imwaf24t.GoalEndpoint).delete(
                session,
                params['goalId'],
              ),
        ),
      },
    );
    connectors['group'] = _is.EndpointConnector(
      name: 'group',
      endpoint: endpoints['group']!,
      methodConnectors: {
        'listGroups': _is.MethodConnector(
          name: 'listGroups',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _iziz78ys.GroupEndpoint)
                  .listGroups(session),
        ),
        'createGroup': _is.MethodConnector(
          name: 'createGroup',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _iziz78ys.GroupEndpoint).createGroup(
                    session,
                    name: params['name'],
                  ),
        ),
        'joinGroup': _is.MethodConnector(
          name: 'joinGroup',
          params: {
            'inviteCode': _is.ParameterDescription(
              name: 'inviteCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _iziz78ys.GroupEndpoint).joinGroup(
                    session,
                    inviteCode: params['inviteCode'],
                  ),
        ),
        'getGroup': _is.MethodConnector(
          name: 'getGroup',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _iziz78ys.GroupEndpoint).getGroup(
                    session,
                    params['groupId'],
                  ),
        ),
        'addMember': _is.MethodConnector(
          name: 'addMember',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _iziz78ys.GroupEndpoint).addMember(
                    session,
                    groupId: params['groupId'],
                    displayName: params['displayName'],
                    email: params['email'],
                  ),
        ),
        'addExpense': _is.MethodConnector(
          name: 'addExpense',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'paidByMemberId': _is.ParameterDescription(
              name: 'paidByMemberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'participantMemberIds': _is.ParameterDescription(
              name: 'participantMemberIds',
              type: _is.getType<List<int>?>(),
              nullable: true,
            ),
            'customShares': _is.ParameterDescription(
              name: 'customShares',
              type: _is.getType<Map<int, int>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _iziz78ys.GroupEndpoint).addExpense(
                    session,
                    groupId: params['groupId'],
                    paidByMemberId: params['paidByMemberId'],
                    description: params['description'],
                    amountMinor: params['amountMinor'],
                    participantMemberIds: params['participantMemberIds'],
                    customShares: params['customShares'],
                  ),
        ),
        'settle': _is.MethodConnector(
          name: 'settle',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fromMemberId': _is.ParameterDescription(
              name: 'fromMemberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'toMemberId': _is.ParameterDescription(
              name: 'toMemberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _iziz78ys.GroupEndpoint).settle(
                session,
                groupId: params['groupId'],
                fromMemberId: params['fromMemberId'],
                toMemberId: params['toMemberId'],
                amountMinor: params['amountMinor'],
                note: params['note'],
              ),
        ),
        'deleteGroup': _is.MethodConnector(
          name: 'deleteGroup',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['group'] as _iziz78ys.GroupEndpoint).deleteGroup(
                    session,
                    params['groupId'],
                  ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihwew5do.NotificationEndpoint)
                      .list(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'unreadCount': _is.MethodConnector(
          name: 'unreadCount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihwew5do.NotificationEndpoint)
                      .unreadCount(session),
        ),
        'markRead': _is.MethodConnector(
          name: 'markRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihwew5do.NotificationEndpoint)
                      .markRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllRead': _is.MethodConnector(
          name: 'markAllRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihwew5do.NotificationEndpoint)
                      .markAllRead(session),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihwew5do.NotificationEndpoint)
                      .delete(
                        session,
                        params['notificationId'],
                      ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getOrCreate': _is.MethodConnector(
          name: 'getOrCreate',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i3noubmo.ProfileEndpoint)
                  .getOrCreate(session),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'monthlyIncomeMinor': _is.ParameterDescription(
              name: 'monthlyIncomeMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'currencyCode': _is.ParameterDescription(
              name: 'currencyCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'financialGoal': _is.ParameterDescription(
              name: 'financialGoal',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'riskTolerance': _is.ParameterDescription(
              name: 'riskTolerance',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'onboardingComplete': _is.ParameterDescription(
              name: 'onboardingComplete',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['profile'] as _i3noubmo.ProfileEndpoint).update(
                    session,
                    displayName: params['displayName'],
                    college: params['college'],
                    monthlyIncomeMinor: params['monthlyIncomeMinor'],
                    currencyCode: params['currencyCode'],
                    financialGoal: params['financialGoal'],
                    riskTolerance: params['riskTolerance'],
                    onboardingComplete: params['onboardingComplete'],
                  ),
        ),
        'dashboard': _is.MethodConnector(
          name: 'dashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i3noubmo.ProfileEndpoint)
                  .dashboard(session),
        ),
        'wallets': _is.MethodConnector(
          name: 'wallets',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i3noubmo.ProfileEndpoint)
                  .wallets(session),
        ),
        'createWallet': _is.MethodConnector(
          name: 'createWallet',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_ipi032vr.WalletType>(),
              nullable: false,
            ),
            'balanceMinor': _is.ParameterDescription(
              name: 'balanceMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isDefault': _is.ParameterDescription(
              name: 'isDefault',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i3noubmo.ProfileEndpoint)
                  .createWallet(
                    session,
                    name: params['name'],
                    type: params['type'],
                    balanceMinor: params['balanceMinor'],
                    isDefault: params['isDefault'],
                  ),
        ),
        'updateWallet': _is.MethodConnector(
          name: 'updateWallet',
          params: {
            'walletId': _is.ParameterDescription(
              name: 'walletId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_ipi032vr.WalletType?>(),
              nullable: true,
            ),
            'balanceMinor': _is.ParameterDescription(
              name: 'balanceMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'isDefault': _is.ParameterDescription(
              name: 'isDefault',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i3noubmo.ProfileEndpoint)
                  .updateWallet(
                    session,
                    walletId: params['walletId'],
                    name: params['name'],
                    type: params['type'],
                    balanceMinor: params['balanceMinor'],
                    isDefault: params['isDefault'],
                  ),
        ),
        'deleteWallet': _is.MethodConnector(
          name: 'deleteWallet',
          params: {
            'walletId': _is.ParameterDescription(
              name: 'walletId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i3noubmo.ProfileEndpoint)
                  .deleteWallet(
                    session,
                    params['walletId'],
                  ),
        ),
      },
    );
    connectors['subscription'] = _is.EndpointConnector(
      name: 'subscription',
      endpoint: endpoints['subscription']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _ilw7t5p9.SubscriptionEndpoint)
                      .list(session),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'nextBillingDate': _is.ParameterDescription(
              name: 'nextBillingDate',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'frequency': _is.ParameterDescription(
              name: 'frequency',
              type: _is.getType<_i78twslj.BillFrequency>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _ilw7t5p9.SubscriptionEndpoint)
                      .create(
                        session,
                        name: params['name'],
                        amountMinor: params['amountMinor'],
                        nextBillingDate: params['nextBillingDate'],
                        frequency: params['frequency'],
                      ),
        ),
        'setStatus': _is.MethodConnector(
          name: 'setStatus',
          params: {
            'subscriptionId': _is.ParameterDescription(
              name: 'subscriptionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_itkl4915.SubscriptionStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _ilw7t5p9.SubscriptionEndpoint)
                      .setStatus(
                        session,
                        subscriptionId: params['subscriptionId'],
                        status: params['status'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'subscriptionId': _is.ParameterDescription(
              name: 'subscriptionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _ilw7t5p9.SubscriptionEndpoint)
                      .delete(
                        session,
                        params['subscriptionId'],
                      ),
        ),
      },
    );
    connectors['transaction'] = _is.EndpointConnector(
      name: 'transaction',
      endpoint: endpoints['transaction']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'walletId': _is.ParameterDescription(
              name: 'walletId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'from': _is.ParameterDescription(
              name: 'from',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'to': _is.ParameterDescription(
              name: 'to',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _ik5escxm.TransactionEndpoint)
                      .list(
                        session,
                        query: params['query'],
                        categoryId: params['categoryId'],
                        walletId: params['walletId'],
                        from: params['from'],
                        to: params['to'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iybg2bb3.TransactionType>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'walletId': _is.ParameterDescription(
              name: 'walletId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'toWalletId': _is.ParameterDescription(
              name: 'toWalletId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'merchant': _is.ParameterDescription(
              name: 'merchant',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _ik5escxm.TransactionEndpoint)
                      .create(
                        session,
                        amountMinor: params['amountMinor'],
                        description: params['description'],
                        type: params['type'],
                        categoryId: params['categoryId'],
                        walletId: params['walletId'],
                        toWalletId: params['toWalletId'],
                        merchant: params['merchant'],
                        occurredAt: params['occurredAt'],
                        note: params['note'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'transactionId': _is.ParameterDescription(
              name: 'transactionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'amountMinor': _is.ParameterDescription(
              name: 'amountMinor',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_iybg2bb3.TransactionType?>(),
              nullable: true,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'walletId': _is.ParameterDescription(
              name: 'walletId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'toWalletId': _is.ParameterDescription(
              name: 'toWalletId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'merchant': _is.ParameterDescription(
              name: 'merchant',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _ik5escxm.TransactionEndpoint)
                      .update(
                        session,
                        transactionId: params['transactionId'],
                        amountMinor: params['amountMinor'],
                        description: params['description'],
                        type: params['type'],
                        categoryId: params['categoryId'],
                        walletId: params['walletId'],
                        toWalletId: params['toWalletId'],
                        merchant: params['merchant'],
                        occurredAt: params['occurredAt'],
                        note: params['note'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'transactionId': _is.ParameterDescription(
              name: 'transactionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['transaction'] as _ik5escxm.TransactionEndpoint)
                      .delete(
                        session,
                        params['transactionId'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
